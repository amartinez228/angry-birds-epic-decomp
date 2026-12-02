//! Original button and authored animation cues; platform fidelity remains provisional.
struct Definition {
    id: &'static str,
    gain: f32,
    looping: bool,
    waves: &'static [&'static [u8]],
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

#[cfg(any(target_os = "macos", target_os = "ios", test))]
#[path = "sfx_apple.rs"]
mod apple;
#[cfg(target_os = "windows")]
#[path = "sfx_windows.rs"]
mod backend;
#[cfg(any(target_os = "macos", target_os = "ios"))]
use apple as backend;
#[cfg(not(any(target_os = "windows", target_os = "macos", target_os = "ios")))]
mod backend {
    pub struct Voice;
    impl Voice {
        pub fn play_with_loop(pcm: super::Pcm, _looping: bool) -> Option<Self> {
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
    loops: Vec<(&'static str, backend::Voice)>,
    random: u64,
}
impl SfxPlayer {
    pub fn new(silent: bool, muted: bool) -> Self {
        Self {
            enabled: !silent,
            muted,
            pending_release: false,
            voices: Vec::new(),
            loops: Vec::new(),
            random: 0x6a09e667f3bcc909,
        }
    }
    pub fn muted(&self) -> bool {
        self.muted
    }
    pub fn toggle(&mut self) {
        self.muted = !self.muted;
        self.pending_release = false;
        self.voices.clear();
        self.loops.clear();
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
        self.loops.retain_mut(|(_, voice)| !voice.finished());
    }
    pub fn cue(&mut self, id: &str) {
        if let Some(index) = SOUNDS
            .iter()
            .position(|sound| sound.id == id && !sound.looping)
        {
            self.play(index);
        }
    }
    pub fn sync_loop(&mut self, id: &str, active: bool) {
        self.update();
        if !active || !self.enabled || self.muted {
            self.loops.retain(|(name, _)| *name != id);
            return;
        }
        if self.loops.iter().any(|(name, _)| *name == id) {
            return;
        }
        let Some(index) = SOUNDS.iter().position(|sound| sound.id == id) else {
            return;
        };
        let sound = &SOUNDS[index];
        if let Some(voice) = self.spawn_voice(sound, sound.looping) {
            self.loops.push((sound.id, voice));
        }
    }
    fn spawn_voice(&mut self, sound: &Definition, looping: bool) -> Option<backend::Voice> {
        debug_assert!(!sound.id.is_empty());
        // Cosmetic selection stays separate from Battle's seeded RNG.
        self.random = self.random.wrapping_add(0x9e3779b97f4a7c15);
        let mut value = self.random;
        value = (value ^ (value >> 30)).wrapping_mul(0xbf58476d1ce4e5b9);
        value = (value ^ (value >> 27)).wrapping_mul(0x94d049bb133111eb);
        value ^= value >> 31;
        let variant = ((value as u128 * sound.waves.len() as u128) >> 64) as usize;
        pcm(sound.waves[variant], sound.gain)
            .and_then(|audio| backend::Voice::play_with_loop(audio, looping))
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
        if let Some(voice) = self.spawn_voice(sound, false) {
            self.voices.push(voice);
        }
    }
}

pub fn check_backend() -> bool {
    #[cfg(any(target_os = "windows", target_os = "macos", target_os = "ios"))]
    {
        #[cfg(any(target_os = "windows", target_os = "macos"))]
        let _music = {
            let mut music = crate::music::MusicPlayer::new(false, false, 7);
            music.request("music_camp");
            if music.label() != "Music: on" {
                return false;
            }
            music
        };
        let mut voices = Vec::new();
        for sound in SOUNDS.iter().filter(|s| {
            matches!(
                s.id,
                "UI_Gen_Button_Pressed"
                    | "UI_Gen_Button_Released"
                    | "Character_Red_Attack_1"
                    | "ui_combat_wheeloffortune_mainprize_01"
                    | "UI_Star_1"
                    | "UI_Star_2"
                    | "UI_Star_3"
                    | "ui_gen_spend_currency_01"
                    | "ui_camp_item_equip_01"
                    | "ui_camp_crafting_craft_item_01"
                    | "World_TreasureChest_Opened"
                    | "ui_gen_popup_enter_01"
                    | "ui_gen_popup_leave_01"
            )
        }) {
            // Exercise real native buffers silently; this checks API acceptance,
            // ownership and completion, not physical speaker audibility.
            let Some(voice) =
                pcm(sound.waves[0], 0.).and_then(|audio| backend::Voice::play_with_loop(audio, false))
            else {
                return false;
            };
            println!("{}: accepted", sound.id);
            voices.push(voice);
        }
        let Some(ticker) = SOUNDS
            .iter()
            .find(|s| s.id == "ui_combat_resultticker_01" && s.looping)
        else {
            return false;
        };
        let Some(mut ticker_voice) =
            pcm(ticker.waves[0], 0.).and_then(|audio| backend::Voice::play_with_loop(audio, true))
        else {
            return false;
        };
        println!("{}: accepted", ticker.id);
        let deadline = std::time::Instant::now() + std::time::Duration::from_secs(3);
        while !voices.iter_mut().all(backend::Voice::finished) {
            if std::time::Instant::now() >= deadline {
                return false;
            }
            std::thread::sleep(std::time::Duration::from_millis(2));
        }
        if ticker_voice.finished() {
            return false;
        }
        let okay = voices.iter_mut().all(backend::Voice::close) && ticker_voice.close();
        if cfg!(target_os = "ios") {
            println!("Independent SFX buffers: accepted; iOS music backend pending");
        } else {
            println!("Music and independent SFX buffers: accepted");
        }
        println!(
            "SFX concurrent completion and cleanup: {}",
            if okay { "passed" } else { "failed" }
        );
        okay
    }
    #[cfg(not(any(target_os = "windows", target_os = "macos", target_os = "ios")))]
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
        assert_eq!(SOUNDS.len(), 169);
        assert_eq!(SOUNDS[0].id, "UI_Gen_Button_Pressed");
        assert!(!SOUNDS[0].looping);
        assert_eq!(SOUNDS[1].gain, 0.5);
        assert!((SOUNDS[0].gain - 0.67).abs() < 0.00001);
        let ticker = SOUNDS
            .iter()
            .find(|s| s.id == "ui_combat_resultticker_01")
            .expect("ticker loop sound");
        assert!(ticker.looping);
        assert_eq!(ticker.gain, 1.0);
        for s in SOUNDS {
            let original = pcm(s.waves[0], 1.).unwrap();
            let scaled = pcm(s.waves[0], s.gain).unwrap();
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
    fn per_control_ui_cues_are_packed_as_one_shots() {
        for id in [
            "ui_gen_spend_currency_01",
            "ui_camp_item_equip_01",
            "ui_camp_crafting_craft_item_01",
            "World_TreasureChest_Opened",
            "ui_gen_popup_enter_01",
            "ui_gen_popup_leave_01",
        ] {
            let sound = SOUNDS
                .iter()
                .find(|sound| sound.id == id)
                .unwrap_or_else(|| panic!("missing per-control cue {id}"));
            assert!(!sound.looping, "{id}");
            assert!(!sound.waves.is_empty(), "{id}");
        }
    }

    #[test]
    fn malformed_truncated_or_compressed_wave_is_rejected() {
        let source = SOUNDS[0].waves[0];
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
        let original = pcm(SOUNDS[0].waves[0], 1.).unwrap();
        let loud = pcm(SOUNDS[0].waves[0], 2.).unwrap();
        let silent = pcm(SOUNDS[0].waves[0], -1.).unwrap();
        assert_eq!(original.samples, loud.samples);
        assert_eq!(silent.samples.len(), original.samples.len());
        assert!(silent.samples.iter().all(|&s| s == 0));
    }
    #[test]
    fn silent_capture_and_mute_do_not_arm_or_play_button_or_loop_sounds() {
        let mut capture = SfxPlayer::new(true, false);
        capture.press();
        capture.release();
        capture.sync_loop("ui_combat_resultticker_01", true);
        assert!(!capture.pending_release && capture.voices.is_empty() && capture.loops.is_empty());
        let mut muted = SfxPlayer::new(false, true);
        muted.press();
        muted.cue("ui_combat_resultticker_01");
        muted.sync_loop("ui_combat_resultticker_01", true);
        assert!(!muted.pending_release && muted.voices.is_empty() && muted.loops.is_empty());
        muted.toggle();
        assert!(!muted.muted());
        muted.pending_release = true;
        muted.toggle();
        muted.release();
        assert!(!muted.pending_release && muted.voices.is_empty() && muted.loops.is_empty());
    }
}
