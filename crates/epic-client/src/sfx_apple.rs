//! Independent AVAudioPlayer voices for macOS/iOS, with copied in-memory WAVs.
//! Apple SDK linking, device playback and iOS interruption/session policy still
//! need platform validation. This backend does not configure a global session.

use super::Pcm;

/// Wrap the caller's already gain-scaled samples in a little-endian PCM WAVE.
/// NSData copies this temporary buffer before it is released by the caller.
fn wave(pcm: &Pcm) -> Option<Vec<u8>> {
    if !matches!(pcm.channels, 1 | 2)
        || pcm.rate == 0
        || pcm.samples.is_empty()
        || !pcm.samples.len().is_multiple_of(pcm.channels as usize)
    {
        return None;
    }
    let data_length = u32::try_from(pcm.samples.len().checked_mul(2)?).ok()?;
    let riff_length = data_length.checked_add(36)?;
    let byte_rate = pcm.rate.checked_mul(pcm.channels as u32)?.checked_mul(2)?;
    let capacity = usize::try_from(data_length).ok()?.checked_add(44)?;
    let mut bytes = Vec::new();
    bytes.try_reserve_exact(capacity).ok()?;
    bytes.extend_from_slice(b"RIFF");
    bytes.extend_from_slice(&riff_length.to_le_bytes());
    bytes.extend_from_slice(b"WAVEfmt ");
    bytes.extend_from_slice(&16u32.to_le_bytes());
    bytes.extend_from_slice(&1u16.to_le_bytes());
    bytes.extend_from_slice(&pcm.channels.to_le_bytes());
    bytes.extend_from_slice(&pcm.rate.to_le_bytes());
    bytes.extend_from_slice(&byte_rate.to_le_bytes());
    bytes.extend_from_slice(&(pcm.channels * 2).to_le_bytes());
    bytes.extend_from_slice(&16u16.to_le_bytes());
    bytes.extend_from_slice(b"data");
    bytes.extend_from_slice(&data_length.to_le_bytes());
    for sample in &pcm.samples {
        bytes.extend_from_slice(&sample.to_le_bytes());
    }
    Some(bytes)
}

#[cfg(any(target_os = "macos", target_os = "ios"))]
mod native {
    use super::{wave, Pcm};
    use objc_rs::{
        class, msg_send,
        rc::{autoreleasepool, StrongPtr},
        runtime::{Object, BOOL, NO},
        sel, sel_impl,
    };
    use std::{ffi::c_void, marker::PhantomData, ptr, rc::Rc};

    // AVFoundation re-exports the AVAudioPlayer API on both supported Apple OSes.
    #[link(name = "AVFoundation", kind = "framework")]
    extern "C" {}
    #[link(name = "Foundation", kind = "framework")]
    extern "C" {}

    struct Sound {
        // Field order releases the stopped player before its retained data.
        player: StrongPtr,
        _data: StrongPtr,
    }

    /// One independently owned player. The client uses, polls and drops voices
    /// on its native main thread; the marker prevents moving them across threads.
    pub struct Voice {
        sound: Option<Sound>,
        _main_thread: PhantomData<Rc<()>>,
    }

    impl Voice {
        pub fn play_with_loop(pcm: Pcm, looping: bool) -> Option<Self> {
            let bytes = wave(&pcm)?;
            autoreleasepool(|| {
                // SAFETY: NSData's initWithBytes:length: copies bytes, so the
                // Rust Vec may drop after this closure. Both init methods return
                // owned (+1), nullable objects. NSError is borrowed/autoreleased;
                // it is never retained or dereferenced outside this pool.
                // BOOL is objc-rs's architecture-specific Objective-C BOOL;
                // usize/isize match NSUInteger/NSInteger and f64 NSTimeInterval.
                unsafe {
                    let data: *mut Object = msg_send![class!(NSData), alloc];
                    let data: *mut Object = msg_send![data,
                        initWithBytes: bytes.as_ptr().cast::<c_void>()
                        length: bytes.len()
                    ];
                    if data.is_null() {
                        return None;
                    }
                    let data = StrongPtr::new(data);
                    let player: *mut Object = msg_send![class!(AVAudioPlayer), alloc];
                    let mut error: *mut Object = ptr::null_mut();
                    let player: *mut Object = msg_send![player,
                        initWithData: *data
                        error: &mut error
                    ];
                    if player.is_null() {
                        return None;
                    }
                    let voice = Self {
                        sound: Some(Sound {
                            player: StrongPtr::new(player),
                            _data: data,
                        }),
                        _main_thread: PhantomData,
                    };
                    let sound = voice.sound.as_ref()?;
                    // Source gain is already present in PCM; do not apply it a
                    // second time or change any system/global mixer volume.
                    let _: () = msg_send![*sound.player, setVolume: 1.0f32];
                    let loop_count: isize = if looping { -1 } else { 0 };
                    let _: () = msg_send![*sound.player, setNumberOfLoops: loop_count];
                    let duration: f64 = msg_send![*sound.player, duration];
                    if !duration.is_finite() || duration <= 0. {
                        return None; // Voice::drop stops and releases the objects.
                    }
                    let ready: BOOL = msg_send![*sound.player, prepareToPlay];
                    if ready == NO {
                        return None;
                    }
                    let started: BOOL = msg_send![*sound.player, play];
                    if started == NO {
                        return None;
                    }
                    Some(voice)
                }
            })
        }

        pub fn finished(&mut self) -> bool {
            let Some(sound) = self.sound.as_ref() else {
                return true;
            };
            autoreleasepool(|| {
                // SAFETY: the player is retained throughout the getter call.
                // A completed or interrupted one-shot is reclaimable by the pool.
                unsafe {
                    let playing: BOOL = msg_send![*sound.player, isPlaying];
                    playing == NO
                }
            })
        }

        pub fn close(&mut self) -> bool {
            let sound = self.sound.take();
            autoreleasepool(|| {
                if let Some(sound) = sound {
                    // SAFETY: AVAudioPlayer.stop returns void (unlike NSSound's
                    // BOOL stop). Stop/release only this voice; keep other voices,
                    // music and the shared iOS audio session intact.
                    unsafe {
                        let _: () = msg_send![*sound.player, stop];
                    }
                    drop(sound);
                }
            });
            // stop has no native success/error return. This means ownership was
            // released, not that physical output or session state was verified.
            true
        }
    }

    impl Drop for Voice {
        fn drop(&mut self) {
            self.close();
        }
    }
}

#[cfg(any(target_os = "macos", target_os = "ios"))]
pub use native::Voice;

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn mono_wave_preserves_signed_samples_and_exact_pcm_header() {
        let pcm = Pcm {
            rate: 44100,
            channels: 1,
            samples: vec![i16::MIN, -1, 0, 1, i16::MAX],
        };
        let bytes = wave(&pcm).unwrap();
        assert_eq!(bytes.len(), 54);
        assert_eq!(&bytes[..4], b"RIFF");
        assert_eq!(u32::from_le_bytes(bytes[4..8].try_into().unwrap()), 46);
        assert_eq!(&bytes[8..16], b"WAVEfmt ");
        assert_eq!(&bytes[16..24], &[16, 0, 0, 0, 1, 0, 1, 0]);
        assert_eq!(u32::from_le_bytes(bytes[24..28].try_into().unwrap()), 44100);
        assert_eq!(u32::from_le_bytes(bytes[28..32].try_into().unwrap()), 88200);
        assert_eq!(
            &bytes[32..44],
            &[2, 0, 16, 0, b'd', b'a', b't', b'a', 10, 0, 0, 0]
        );
        assert_eq!(&bytes[44..], &[0, 128, 255, 255, 0, 0, 1, 0, 255, 127]);
    }

    #[test]
    fn stereo_wave_counts_interleaved_frames_without_scaling_again() {
        let pcm = Pcm {
            rate: 48000,
            channels: 2,
            samples: vec![2, -3, 4, -5],
        };
        let bytes = wave(&pcm).unwrap();
        assert_eq!(bytes.len(), 52);
        assert_eq!(
            u32::from_le_bytes(bytes[28..32].try_into().unwrap()),
            192000
        );
        assert_eq!(&bytes[32..36], &[4, 0, 16, 0]);
        assert_eq!(&bytes[44..], &[2, 0, 253, 255, 4, 0, 251, 255]);
    }

    #[test]
    fn malformed_pcm_shape_and_overflowing_rates_are_rejected() {
        for (rate, channels, samples) in [
            (44100, 0, vec![1]),
            (44100, 3, vec![1, 2, 3]),
            (0, 1, vec![1]),
            (44100, 1, vec![]),
            (44100, 2, vec![1, 2, 3]),
            (u32::MAX, 2, vec![1, 2]),
        ] {
            assert!(wave(&Pcm {
                rate,
                channels,
                samples
            })
            .is_none());
        }
    }
}
