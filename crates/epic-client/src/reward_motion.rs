//! Original wheel spin/gain curves and recovered controller phase order.
//! Receipt entry/leave geometry and continuous coroutine clock remain adapted.
use crate::ui_motion::sample_keys;
use macroquad::prelude::*;

struct Curve {
    clip: &'static str,
    path: &'static str,
    property: &'static str,
    keys: &'static [[f32; 4]],
}
include!("reward_motion_generated.rs");
include!("reward_sequence_generated.rs");
include!("pacing_generated.rs");

fn sample(clip: &str, path: &str, property: &str, time: f32) -> f32 {
    let c = CURVES
        .iter()
        .find(|c| c.clip == clip && c.path == path && c.property == property)
        .expect("Recovered reward motion channel");
    sample_keys(c.keys, time)
}
fn wheel_duration(clip: &str) -> f32 {
    CURVES
        .iter()
        .filter(|c| c.clip == clip && c.path == "2_Wheel")
        .filter_map(|c| c.keys.last().map(|k| k[0]))
        .fold(0., f32::max)
}
pub fn entry_duration() -> f32 {
    wheel_duration("enter")
}
fn original(clip: &str, path: &str, property: &str, time: f32) -> f32 {
    let c = ORIGINAL_CURVES.iter().find(|c| c.clip == clip && c.path == path && c.property == property)
        .expect("Original reward sequence channel");
    sample_keys(c.keys, time)
}
pub fn prize_time() -> f32 {
    entry_duration() + START_DURATION + END_DURATION + original_pacing::TIME_FOR_SHOW_REWARD_WHEEL * 0.5
}
pub fn ready_time() -> f32 {
    prize_time() + GAIN_DURATION + original_pacing::TIME_FOR_SHOW_REWARD_WHEEL
}

#[derive(Clone, Copy, Debug)]
pub struct Pose {
    pub scale: Vec2,
    pub blur_left: f32,
    pub blur_right: f32,
    pub loot_alpha: f32,
    pub rotation: f32,
    pub index_applied: bool,
    pub highlight_alpha: f32,
    pub controls_ready: bool,
}

struct Exit {
    started: f32,
    dispatched: bool,
}
#[derive(Default)]
pub struct RewardMotion {
    exit: Option<Exit>,
    sounded: u8,
}
impl RewardMotion {
    pub fn reset(&mut self) {
        self.exit = None;
        self.sounded = 0;
    }
    /// Original IDs and controller phase waits on the adapted receipt clock.
    /// No reward/profile state is changed by presentation audio.
    pub fn take_sound_cues(&mut self, elapsed: f32, start: usize, stars: u8, slots: usize) -> Vec<&'static str> {
        let mut ready = Vec::new();
        if !elapsed.is_finite() || self.leaving() { return ready; }
        for (bit, when) in [(1, crate::reward_sound_cues::ENTRY_TIME),
                            (2, entry_duration()),
                            (4, prize_time())] {
            if elapsed < when || self.sounded & bit != 0 { continue; }
            self.sounded |= bit;
            match bit {
                1 => ready.push(crate::reward_sound_cues::ENTRY_SOUND),
                2 => ready.extend_from_slice(crate::reward_sound_cues::resolve("wheel_spinning")),
                _ if slots == 8 && start < 8 && (1..=3).contains(&stars) => {
                    // Native43664 reads performance stars and thrown wheel index.
                    let main = start == 0 || (stars >= 2 && start == 7) || (stars >= 3 && start == 6);
                    ready.extend_from_slice(crate::reward_sound_cues::resolve(if main { "reward_main" } else { "reward_base" }));
                }
                _ => {}
            }
        }
        ready
    }
    pub fn leaving(&self) -> bool {
        self.exit.is_some()
    }
    pub fn pose(&self, elapsed: f32, now: f32) -> Pose {
        let spin_age = (elapsed - entry_duration()).max(0.);
        let end_started = entry_duration() + START_DURATION;
        let index_applied = elapsed >= end_started;
        let (clip, age) = if index_applied { ("end", elapsed - end_started) } else { ("start", spin_age) };
        let alpha = |path, property| original(clip, path, property, age).clamp(0., 1.);
        // Original curves have only z/w rotation. Negate for screen coordinates;
        // atan2 is unchanged by quaternion normalization, including q/-q wraps.
        let rotation = -2. * original(clip, "Control/Animation", "rotation.z", age)
            .atan2(original(clip, "Control/Animation", "rotation.w", age));
        let highlight_alpha = if elapsed < prize_time() { 0. } else {
            original("gain", "Highlight/Left", "mColor.a", elapsed - prize_time()).clamp(0., 1.)
        };
        let (scale_clip, scale_age) = self.exit.as_ref().map_or(("enter", elapsed), |exit| {
            ("leave", (now - exit.started).max(0.))
        });
        Pose {
            scale: vec2(
                sample(scale_clip, "2_Wheel", "scale.x", scale_age),
                sample(scale_clip, "2_Wheel", "scale.y", scale_age),
            ),
            blur_left: alpha("Control/Animation/Wheel_Spinning_Left", "mColor.a"),
            blur_right: alpha("Control/Animation/Wheel_Spinning_Right", "mColor.a"),
            loot_alpha: alpha("Control/Animation/Loot", "mAlpha"),
            rotation,
            index_applied,
            highlight_alpha,
            controls_ready: elapsed >= ready_time() && !self.leaving(),
        }
    }
    pub fn request_leave(&mut self, elapsed: f32, now: f32) -> bool {
        if !self.pose(elapsed, now).controls_ready {
            return false;
        }
        self.exit = Some(Exit {
            started: now,
            dispatched: false,
        });
        true
    }
    /// Retain final zero scale and input lock through the outgoing render frame.
    pub fn advance(&mut self, now: f32) -> bool {
        let Some(exit) = &mut self.exit else {
            return false;
        };
        if exit.dispatched || now - exit.started < wheel_duration("leave") {
            return false;
        }
        exit.dispatched = true;
        true
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    fn near(a: f32, b: f32) {
        assert!((a - b).abs() < 0.00001, "{a} != {b}");
    }
    #[test]
    fn reward_sounds_follow_original_entry_event_and_crossed_phases_once() {
        let mut motion = RewardMotion::default();
        assert!(motion.take_sound_cues(0.16, 0, 1, 8).is_empty());
        assert_eq!(motion.take_sound_cues(crate::reward_sound_cues::ENTRY_TIME, 0, 1, 8),
            vec!["UI_Combat_WheelOfFortune_Enter"]);
        assert!(motion.take_sound_cues(0.2, 0, 1, 8).is_empty());
        assert_eq!(motion.take_sound_cues(entry_duration(), 0, 1, 8),
            vec!["ui_combat_wheeloffortune_01"]);
        assert_eq!(motion.take_sound_cues(3., 0, 1, 8),
            vec!["ui_combat_wheeloffortune_mainprize_01"]);
        assert!(motion.take_sound_cues(4., 0, 1, 8).is_empty());
        assert!(motion.take_sound_cues(f32::NAN, 0, 1, 8).is_empty());
    }
    #[test]
    fn main_prize_audio_matches_all_eight_native_slots_and_three_star_counts() {
        for start in 0..8 {
            for stars in 1..=3 {
                let mut motion = RewardMotion::default();
                let cues = motion.take_sound_cues(3., start, stars, 8);
                let main = (0..stars as usize).any(|offset| (start + offset) % 8 == 0);
                assert_eq!(cues.len(), 3);
                assert_eq!(cues[2], if main { "ui_combat_wheeloffortune_mainprize_01" }
                    else { "ui_combat_wheeloffortune_basicprize_01" });
            }
        }
    }
    #[test]
    fn reroll_rearms_audio_but_leave_and_unknown_wheel_cannot_guess_prize() {
        let mut motion = RewardMotion::default();
        assert_eq!(motion.take_sound_cues(3., 1, 1, 8).len(), 3);
        assert!(motion.request_leave(ready_time(), 10.));
        assert!(motion.take_sound_cues(3., 1, 1, 8).is_empty());
        motion.reset();
        assert_eq!(motion.take_sound_cues(3., 1, 1, 8).len(), 3);
        motion.reset();
        assert_eq!(motion.take_sound_cues(3., 1, 1, 10).len(), 2);
    }
    #[test]
    fn entry_preserves_nonuniform_overshoot_and_defers_spin() {
        let motion = RewardMotion::default();
        let start = motion.pose(0., 0.);
        near(start.scale.x, 0.001);
        near(start.scale.y, 0.001);
        let peak = motion.pose(7. / 24., 0.);
        near(peak.scale.x, 1.1);
        near(peak.scale.y, 1.2);
        assert!(!peak.index_applied);
        assert!(!peak.controls_ready);
        let low = motion.pose(10. / 24., 0.);
        near(low.scale.x, 0.95);
        near(low.scale.y, 0.9);
        let rest = motion.pose(entry_duration(), 0.);
        near(rest.scale.x, 1.);
        near(rest.scale.y, 1.);
        assert!(!rest.index_applied);
    }
    #[test]
    fn original_spin_channels_fade_blur_and_loot_in_both_directions() {
        let motion = RewardMotion::default();
        let pose = |age| motion.pose(entry_duration() + age, 0.);
        near(pose(0.).blur_right, 0.);
        near(pose(0.375).loot_alpha, 1.);
        let mid = pose(0.5);
        assert!(mid.blur_left > 0. && mid.blur_left < 1.);
        assert!(mid.loot_alpha > 0. && mid.loot_alpha < 1.);
        near(pose(2. / 3.).blur_right, 1.);
        near(pose(2. / 3.).loot_alpha, 0.);
        let end_mid = pose(START_DURATION + 0.2);
        assert!(end_mid.blur_left > 0. && end_mid.blur_left < 1.);
        assert!(end_mid.loot_alpha > 0. && end_mid.loot_alpha < 1.);
        let end = pose(START_DURATION + END_DURATION);
        near(end.blur_left, 0.);
        near(end.blur_right, 0.);
        near(end.loot_alpha, 1.);
        assert!(!end.controls_ready);
        near(end.highlight_alpha, 0.);
    }
    #[test]
    fn early_or_repeated_departure_cannot_restart_or_dispatch_twice() {
        let mut motion = RewardMotion::default();
        assert!(!motion.request_leave(0., 10.));
        assert!(!motion.leaving());
        assert!(motion.request_leave(ready_time(), 20.));
        assert!(!motion.request_leave(ready_time(), 20.1));
        assert!(!motion.advance(20.1));
        assert!(motion.advance(20.2));
        assert!(!motion.advance(21.));
        let end = motion.pose(3., 21.);
        near(end.scale.x, 0.);
        near(end.scale.y, 0.);
        assert!(!end.controls_ready);
        assert!(motion.leaving());
        motion.reset();
        assert!(!motion.leaving());
        assert!(motion.pose(ready_time(), 22.).controls_ready);
    }
    #[test]
    fn leave_shrinks_the_complete_wheel_at_its_original_midpoint() {
        let mut motion = RewardMotion::default();
        motion.request_leave(ready_time(), 1.);
        let p = motion.pose(2.1, 1. + 1. / 12.);
        near(p.scale.x, 0.5);
        near(p.scale.y, 0.5);
    }
    #[test]
    fn native_sequence_delays_prize_until_after_end_and_controls_until_gain_and_wait() {
        let mut motion = RewardMotion::default();
        motion.take_sound_cues(entry_duration(), 0, 3, 8);
        near(prize_time() - entry_duration(), 1.875);
        near(ready_time() - entry_duration(), 2.875);
        let before = prize_time() - 0.001;
        assert!(motion.take_sound_cues(before, 0, 3, 8).is_empty());
        near(motion.pose(before, before).highlight_alpha, 0.);
        assert_eq!(motion.take_sound_cues(prize_time(), 0, 3, 8), vec!["ui_combat_wheeloffortune_mainprize_01"]);
        near(motion.pose(prize_time() + 0.125, 0.).highlight_alpha, 0.5019608);
        near(motion.pose(prize_time() + GAIN_DURATION, 0.).highlight_alpha, 1.);
        assert!(!motion.pose(ready_time() - 0.001, 0.).controls_ready);
        assert!(motion.pose(ready_time(), 0.).controls_ready);
    }
    #[test]
    fn original_quaternion_spin_and_index_snap_replace_cubic_rotation() {
        let motion = RewardMotion::default();
        let quarter = motion.pose(entry_duration() + 0.25, 0.);
        near(quarter.rotation, -2. * (-0.83370477_f32).atan2(0.5522104));
        assert!(!quarter.index_applied);
        assert!(motion.pose(entry_duration() + START_DURATION, 0.).index_applied);
        let end = motion.pose(entry_duration() + START_DURATION + END_DURATION, 0.);
        near(end.rotation.sin(), 0.);
        near(end.rotation.cos(), 1.);
    }
}
