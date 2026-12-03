//! Cosmetic animation cues advance at presentation transitions, independently of combat RNG.
use epic_core::effects::Source;

#[derive(Clone, Copy, PartialEq, Eq)]
pub enum Layer {
    Action,
    Reaction,
}
struct Cue {
    when: f32,
    source: Source,
    layer: Layer,
    sound: &'static str,
}
#[derive(Default)]
pub struct AudioTimeline {
    pending: Vec<Cue>,
    ready: Vec<&'static str>,
}
impl AudioTimeline {
    pub fn schedule(&mut self, source: Source, layer: Layer, when: f32, sound: &'static str) {
        if when.is_finite() && !sound.is_empty() {
            self.pending.push(Cue {
                when,
                source,
                layer,
                sound,
            });
        }
    }
    pub fn advance(&mut self, when: f32) {
        if !when.is_finite() {
            return;
        }
        // Stable ordering preserves authored duplicate matches at the same time.
        self.pending.sort_by(|a, b| a.when.total_cmp(&b.when));
        let end = self.pending.partition_point(|cue| cue.when <= when);
        self.ready
            .extend(self.pending.drain(..end).map(|cue| cue.sound));
    }
    pub fn interrupt(&mut self, source: Source, layer: Layer, when: f32) {
        self.advance(when);
        self.pending
            .retain(|cue| cue.source != source || cue.layer != layer);
    }
    pub fn wave_change(&mut self, when: f32) {
        self.advance(when);
        self.pending.clear();
    }
    pub fn take(&mut self, when: f32) -> Vec<&'static str> {
        self.advance(when);
        std::mem::take(&mut self.ready)
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    #[test]
    fn crossed_and_time_zero_cues_fire_once_after_whole_motion_frame_jump() {
        let mut t = AudioTimeline::default();
        t.schedule(Source::bird(0), Layer::Action, 0., "start");
        t.schedule(Source::bird(0), Layer::Action, 0.4, "hit");
        assert_eq!(t.take(2.), vec!["start", "hit"]);
        assert!(t.take(2.).is_empty());
    }
    #[test]
    fn interruption_keeps_crossed_boundary_and_cancels_only_future_matching_layer() {
        let mut t = AudioTimeline::default();
        for (time, id) in [(0.1, "past"), (0.2, "boundary"), (0.3, "canceled")] {
            t.schedule(Source::pig(0), Layer::Reaction, time, id);
        }
        t.schedule(Source::pig(0), Layer::Action, 0.3, "action");
        t.interrupt(Source::pig(0), Layer::Reaction, 0.2);
        t.schedule(Source::pig(0), Layer::Reaction, 0.2, "replacement");
        assert_eq!(
            t.take(1.),
            vec!["past", "boundary", "replacement", "action"]
        );
    }
    #[test]
    fn wave_changes_keep_ready_identity_and_cancel_future_old_actor_slot() {
        let mut t = AudioTimeline::default();
        t.schedule(Source::pig(0), Layer::Reaction, 0.1, "old_actor");
        t.schedule(Source::pig(0), Layer::Reaction, 0.3, "old_future");
        t.wave_change(0.2);
        t.schedule(Source::pig(0), Layer::Action, 0.2, "new_actor");
        assert_eq!(t.take(1.), vec!["old_actor", "new_actor"]);
    }
    #[test]
    fn duplicate_authored_matches_keep_order_and_invalid_times_do_not_queue() {
        let mut t = AudioTimeline::default();
        for id in ["a", "b"] {
            t.schedule(Source::bird(0), Layer::Action, 1., id);
        }
        t.schedule(Source::bird(0), Layer::Action, f32::NAN, "bad");
        assert_eq!(t.take(1.), vec!["a", "b"]);
        assert!(t.take(f32::INFINITY).is_empty());
    }
}
