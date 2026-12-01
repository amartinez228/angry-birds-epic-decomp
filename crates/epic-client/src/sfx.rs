//! Initial original button cues. Native combat routing and Apple backends remain pending.
struct Definition {
    id: &'static str,
    gain: f32,
    wave: &'static [u8],
}
include!("sfx_generated.rs");

pub(super) struct Pcm {
    rate: u32,
    channels: u16,
    samples: Vec<i16>,
}

fn pcm(wave: &[u8], gain: f32) -> Option<Pcm> {
    let u32_at = |at| Some(u32::from_le_bytes(wave.get(at..at + 4)?.try_into().ok()?));
    if wave.get(..4)? != b"RIFF"
        || wave.get(8..12)? != b"WAVE"
        || (u32_at(4)? as usize).checked_add(8)? != wave.len()
        || !gain.is_finite()
    {
        return None;
    }
    let mut at = 12;
    let mut format = None;
    let mut data = None;
    while at < wave.len() {
        let id = wave.get(at..at + 4)?;
        let length = u32_at(at + 4)? as usize;
        at = at.checked_add(8)?;
        let chunk = wave.get(at..at.checked_add(length)?)?;
        if id == b"fmt " {
            if format.is_some() || chunk.len() < 16 {
                return None;
            }
            let word = |n| u16::from_le_bytes([chunk[n], chunk[n + 1]]);
            let channels = word(2);
            let rate = u32::from_le_bytes(chunk[4..8].try_into().ok()?);
            let bytes_per_second = u32::from_le_bytes(chunk[8..12].try_into().ok()?);
            if word(0) != 1
                || !matches!(channels, 1 | 2)
                || word(14) != 16
                || word(12) != channels * 2
                || !(8000..=192000).contains(&rate)
                || bytes_per_second != rate.checked_mul(channels as u32 * 2)?
            {
                return None;
            }
            format = Some((rate, channels));
        } else if id == b"data" {
            if data.is_some() {
                return None;
            }
            data = Some(chunk);
        }
        at = at.checked_add(length)?.checked_add(length & 1)?;
        if at > wave.len() {
            return None;
        }
    }
    let (rate, channels) = format?;
    let data = data?;
    if data.is_empty() || data.len() % (channels as usize * 2) != 0 {
        return None;
    }
    let gain = gain.clamp(0., 1.);
    let samples = data
        .as_chunks::<2>()
        .0
        .iter()
        .map(|s| (i16::from_le_bytes([s[0], s[1]]) as f32 * gain).round_ties_even() as i16)
        .collect();
    Some(Pcm {
        rate,
        channels,
        samples,
    })
}

#[cfg(target_os = "windows")]
#[path = "sfx_windows.rs"]
mod backend;
#[cfg(not(target_os = "windows"))]
mod backend {
    pub struct Voice;
    impl Voice {
        pub fn play(pcm: super::Pcm) -> Option<Self> {
            let _ = (pcm.rate, pcm.channels, pcm.samples);
            None
        }
        pub fn finished(&mut self) -> bool {
            true
        }
    }
}

pub struct SfxPlayer {
    enabled: bool,
    muted: bool,
    pending_release: bool,
    voices: Vec<backend::Voice>,
}
impl SfxPlayer {
    pub fn new(silent: bool, muted: bool) -> Self {
        Self {
            enabled: !silent,
            muted,
            pending_release: false,
            voices: Vec::new(),
        }
    }
    pub fn muted(&self) -> bool {
        self.muted
    }
    pub fn toggle(&mut self) {
        self.muted = !self.muted;
        self.pending_release = false;
        self.voices.clear();
    }
    pub fn press(&mut self) {
        if self.enabled && !self.muted {
            self.pending_release = true;
            self.play(0);
        }
    }
    pub fn release(&mut self) {
        if std::mem::take(&mut self.pending_release) {
            self.play(1);
        }
    }
    pub fn update(&mut self) {
        self.voices.retain_mut(|voice| !voice.finished());
    }
    fn play(&mut self, index: usize) {
        if !self.enabled || self.muted {
            return;
        }
        self.update();
        if self.voices.len() >= 8 {
            self.voices.remove(0);
        }
        let sound = &SOUNDS[index];
        debug_assert!(!sound.id.is_empty());
        if let Some(voice) = pcm(sound.wave, sound.gain).and_then(backend::Voice::play) {
            self.voices.push(voice);
        }
    }
}

pub fn check_backend() -> bool {
    #[cfg(target_os = "windows")]
    {
        let mut music = crate::music::MusicPlayer::new(false, false, 7);
        music.request("music_camp");
        if music.label() != "Music: on" {
            return false;
        }
        let mut voices = Vec::new();
        for sound in SOUNDS {
            // Exercise real native buffers silently; this checks API acceptance,
            // ownership and completion, not physical speaker audibility.
            let Some(voice) = pcm(sound.wave, 0.).and_then(backend::Voice::play) else {
                return false;
            };
            println!("{}: accepted", sound.id);
            voices.push(voice);
        }
        let deadline = std::time::Instant::now() + std::time::Duration::from_secs(3);
        while !voices.iter_mut().all(backend::Voice::finished) {
            if std::time::Instant::now() >= deadline {
                return false;
            }
            std::thread::sleep(std::time::Duration::from_millis(2));
        }
        let okay = voices.iter_mut().all(backend::Voice::close);
        println!("Music and independent SFX buffers: accepted");
        println!(
            "SFX concurrent completion and cleanup: {}",
            if okay { "passed" } else { "failed" }
        );
        okay
    }
    #[cfg(not(target_os = "windows"))]
    {
        eprintln!("Sound-effect backend check is currently available on Windows.");
        false
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    #[test]
    fn original_cues_decode_and_keep_distinct_native_gains() {
        assert_eq!(SOUNDS.len(), 2);
        assert_eq!(SOUNDS[0].id, "UI_Gen_Button_Pressed");
        assert_eq!(SOUNDS[1].gain, 0.5);
        assert!((SOUNDS[0].gain - 0.67).abs() < 0.00001);
        for s in SOUNDS {
            let original = pcm(s.wave, 1.).unwrap();
            let scaled = pcm(s.wave, s.gain).unwrap();
            assert!(!original.samples.is_empty());
            assert_eq!(original.samples.len(), scaled.samples.len());
            assert!(original
                .samples
                .iter()
                .zip(&scaled.samples)
                .all(|(&a, &b)| b == (a as f32 * s.gain).round_ties_even() as i16));
        }
    }
    #[test]
    fn malformed_truncated_or_compressed_wave_is_rejected() {
        let source = SOUNDS[0].wave;
        for end in [0, 3, 11, 16, source.len() - 1] {
            assert!(pcm(&source[..end], 1.).is_none());
        }
        let mut corrupt = source.to_vec();
        corrupt[20] = 3;
        assert!(pcm(&corrupt, 1.).is_none());
        assert!(pcm(source, f32::NAN).is_none());
    }
    #[test]
    fn gain_clamps_without_changing_audio_frame_shape() {
        let original = pcm(SOUNDS[0].wave, 1.).unwrap();
        let loud = pcm(SOUNDS[0].wave, 2.).unwrap();
        let silent = pcm(SOUNDS[0].wave, -1.).unwrap();
        assert_eq!(original.samples, loud.samples);
        assert_eq!(silent.samples.len(), original.samples.len());
        assert!(silent.samples.iter().all(|&s| s == 0));
    }
    #[test]
    fn silent_capture_and_mute_do_not_arm_or_play_button_sounds() {
        let mut capture = SfxPlayer::new(true, false);
        capture.press();
        capture.release();
        assert!(!capture.pending_release && capture.voices.is_empty());
        let mut muted = SfxPlayer::new(false, true);
        muted.press();
        assert!(!muted.pending_release && muted.voices.is_empty());
        muted.toggle();
        assert!(!muted.muted());
        muted.pending_release = true;
        muted.toggle();
        muted.release();
        assert!(!muted.pending_release && muted.voices.is_empty());
    }
}
