//! Independent WinMM voices retain their PCM/header/event until unprepared.
//! API ownership: https://learn.microsoft.com/windows/win32/api/mmeapi/nf-mmeapi-waveoutunprepareheader
use super::Pcm;
use std::{cell::UnsafeCell, ffi::c_void, mem::size_of, ptr};

#[repr(C, packed(1))]
struct Format {
    tag: u16,
    channels: u16,
    rate: u32,
    bytes_per_second: u32,
    alignment: u16,
    bits: u16,
    extra: u16,
}
#[repr(C)]
struct Header {
    data: *mut i8,
    length: u32,
    recorded: u32,
    user: usize,
    flags: u32,
    loops: u32,
    next: *mut Header,
    reserved: usize,
}
#[link(name = "winmm")]
extern "system" {
    fn waveOutOpen(
        out: *mut *mut c_void,
        device: u32,
        format: *const Format,
        callback: usize,
        instance: usize,
        flags: u32,
    ) -> u32;
    fn waveOutPrepareHeader(out: *mut c_void, header: *mut Header, size: u32) -> u32;
    fn waveOutWrite(out: *mut c_void, header: *mut Header, size: u32) -> u32;
    fn waveOutUnprepareHeader(out: *mut c_void, header: *mut Header, size: u32) -> u32;
    fn waveOutReset(out: *mut c_void) -> u32;
    fn waveOutClose(out: *mut c_void) -> u32;
}
#[link(name = "kernel32")]
extern "system" {
    fn CreateEventW(
        attributes: *const c_void,
        manual: i32,
        initial: i32,
        name: *const u16,
    ) -> *mut c_void;
    fn ResetEvent(event: *mut c_void) -> i32;
    fn WaitForSingleObject(event: *mut c_void, milliseconds: u32) -> u32;
    fn CloseHandle(handle: *mut c_void) -> i32;
}
struct Buffers {
    // The device updates this header asynchronously. Rust accesses only its raw
    // UnsafeCell pointer through WinMM, never a live reference to the fields.
    header: Box<UnsafeCell<Header>>,
    _samples: Vec<i16>,
}
pub struct Voice {
    out: *mut c_void,
    event: *mut c_void,
    buffers: Option<Buffers>,
    prepared: bool,
}
impl Voice {
    pub fn play_with_loop(mut pcm: Pcm, looping: bool) -> Option<Self> {
        let length = u32::try_from(pcm.samples.len().checked_mul(2)?).ok()?;
        let format = Format {
            tag: 1,
            channels: pcm.channels,
            rate: pcm.rate,
            bytes_per_second: pcm.rate * pcm.channels as u32 * 2,
            alignment: pcm.channels * 2,
            bits: 16,
            extra: 0,
        };
        // WHDR_BEGINLOOP (0x4) | WHDR_ENDLOOP (0x8) loops this single buffer via dwLoops.
        let (flags, loops) = if looping { (0x0c, u32::MAX) } else { (0, 0) };
        let header = Box::new(UnsafeCell::new(Header {
            data: pcm.samples.as_mut_ptr().cast(),
            length,
            recorded: 0,
            user: 0,
            flags,
            loops,
            next: ptr::null_mut(),
            reserved: 0,
        }));
        // SAFETY: null optional arguments and Win32 BOOL/DWORD/handle ABI match
        // the SDK. The manual-reset event and stable buffers are owned by Voice.
        let event = unsafe { CreateEventW(ptr::null(), 1, 0, ptr::null()) };
        if event.is_null() {
            return None;
        }
        let mut voice = Self {
            out: ptr::null_mut(),
            event,
            buffers: Some(Buffers {
                header,
                _samples: pcm.samples,
            }),
            prepared: false,
        };
        unsafe {
            // WAVE_MAPPER, CALLBACK_EVENT. Music uses its separate PlaySound path.
            if waveOutOpen(
                &mut voice.out,
                u32::MAX,
                &format,
                event as usize,
                0,
                0x50000,
            ) != 0
            {
                return None;
            }
            let header = voice.buffers.as_ref()?.header.get();
            if waveOutPrepareHeader(voice.out, header, size_of::<Header>() as u32) != 0 {
                return None;
            }
            voice.prepared = true;
            ResetEvent(event);
            if waveOutWrite(voice.out, header, size_of::<Header>() as u32) != 0 {
                return None;
            }
        }
        Some(voice)
    }
    pub fn finished(&mut self) -> bool {
        if !self.prepared {
            return true;
        }
        // SAFETY: the event is retained until after waveOutClose. Reset before
        // unprepare avoids losing a concurrent completion signal. STILLPLAYING
        // leaves ownership intact and a later completion will signal the event.
        unsafe {
            if WaitForSingleObject(self.event, 0) == 0 {
                ResetEvent(self.event);
                if waveOutUnprepareHeader(
                    self.out,
                    self.buffers.as_ref().unwrap().header.get(),
                    size_of::<Header>() as u32,
                ) == 0
                {
                    self.prepared = false;
                }
            }
        }
        !self.prepared
    }
    pub fn close(&mut self) -> bool {
        unsafe {
            if !self.out.is_null() {
                waveOutReset(self.out);
                if self.prepared
                    && waveOutUnprepareHeader(
                        self.out,
                        self.buffers.as_ref().unwrap().header.get(),
                        size_of::<Header>() as u32,
                    ) != 0
                {
                    // Retain native-visible storage/handles on exceptional driver
                    // failure rather than freeing a buffer still owned by WinMM.
                    std::mem::forget(self.buffers.take());
                    self.out = ptr::null_mut();
                    self.event = ptr::null_mut();
                    return false;
                }
                self.prepared = false;
                if waveOutClose(self.out) != 0 {
                    self.out = ptr::null_mut();
                    self.event = ptr::null_mut();
                    return false;
                }
                self.out = ptr::null_mut();
            }
            if !self.event.is_null() {
                CloseHandle(self.event);
                self.event = ptr::null_mut();
            }
        }
        true
    }
}
impl Drop for Voice {
    fn drop(&mut self) {
        self.close();
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    #[test]
    fn winmm_struct_layout_matches_the_target_sdk() {
        assert_eq!(size_of::<Format>(), 18);
        assert_eq!(
            std::mem::offset_of!(Header, flags),
            if cfg!(target_pointer_width = "64") {
                24
            } else {
                16
            }
        );
        assert_eq!(
            size_of::<Header>(),
            if cfg!(target_pointer_width = "64") {
                48
            } else {
                32
            }
        );
    }
}
