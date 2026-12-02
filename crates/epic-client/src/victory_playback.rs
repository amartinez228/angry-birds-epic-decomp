//! Frame-driven victory counting and star events from native coroutine43652.
//! Gain clocks start when events are delivered, including after a frame stall.

use epic_core::scoring::ResultScore;

#[derive(Default)]
pub struct VictoryPlayback {
    score: Option<ResultScore>,
    display_score: Option<i32>,
    last_elapsed: Option<f32>,
    count_started: Option<f32>,
    points: u32,
    display_points: u32,
    gains: [Option<f32>; 3],
    next_star: usize,
    ready_at: Option<f32>,
    ready: bool,
}

impl VictoryPlayback {
    pub fn reset(&mut self) {
        *self = Self::default();
    }

    pub fn gains(&self) -> [Option<f32>; 3] {
        self.gains
    }

    pub fn ready(&self) -> bool {
        self.ready
    }

    #[cfg(test)]
    pub fn points(&self) -> u32 {
        self.points
    }

    pub fn display_points(&self) -> u32 {
        self.display_points
    }

    pub fn counting_sound(&self) -> bool {
        self.count_started.is_some() && self.ready_at.is_none()
    }

    /// Call once per presented frame. A repeated timestamp can represent a new
    /// coroutine resume, but a star index is emitted only once before reset.
    pub fn update(&mut self, score: ResultScore, elapsed: f32) -> Vec<usize> {
        self.update_with_display(score, score.points, elapsed)
    }

    pub fn update_with_display(
        &mut self,
        score: ResultScore,
        display_score: i32,
        elapsed: f32,
    ) -> Vec<usize> {
        let mut events = Vec::new();
        if !elapsed.is_finite() {
            return events;
        }
        if self.score != Some(score)
            || self.display_score != Some(display_score)
            || self.last_elapsed.is_some_and(|last| elapsed < last)
        {
            self.reset();
            self.score = Some(score);
            self.display_score = Some(display_score);
        }
        self.last_elapsed = Some(elapsed);
        if let Some(ready_at) = self.ready_at {
            self.ready = elapsed >= ready_at;
            return events;
        }
        if elapsed < 1. {
            return events;
        }
        // Native captures realtime only when the intro wait resumes. A stall
        // during entrance must postpone counting instead of skipping its start.
        let count_started = *self.count_started.get_or_insert(elapsed);

        let total = score.points.max(0) as u32;
        let display_total = display_score.max(0) as u32;
        let star_count = score.stars.min(3) as usize;
        // The native resume checks the PREVIOUS count before calculating the
        // current frame. Completion can therefore occur one frame after the
        // label first reaches its final value.
        if self.points >= total {
            if self.next_star == 0 && star_count > 0 {
                self.award(elapsed, &mut events);
            }
            while self.next_star < star_count && self.reached_threshold(score.per_star) {
                self.award(elapsed, &mut events);
            }
            self.points = total;
            self.display_points = display_total;
            self.ready_at = Some(elapsed + 1.);
            return events;
        }

        let progress = crate::victory_stars::score_progress(
            total,
            score.per_star,
            1. + elapsed - count_started,
        );
        self.points = ((total as f32 * progress) as u32).min(total);
        self.display_points = ((display_total as f32 * progress) as u32).min(display_total);
        // In-progress counting awards at most one star per native resume.
        if self.next_star < star_count && self.reached_threshold(score.per_star) {
            self.award(elapsed, &mut events);
        }
        events
    }

    fn reached_threshold(&self, per_star: i32) -> bool {
        // Invalid nonpositive thresholds use the caller's bounded star count.
        // Widen the product so malformed thresholds cannot overflow playback.
        self.points as i64 >= per_star as i64 * (self.next_star + 1) as i64
    }

    fn award(&mut self, elapsed: f32, events: &mut Vec<usize>) {
        self.gains[self.next_star] = Some(elapsed);
        events.push(self.next_star);
        self.next_star += 1;
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn score(points: i32, stars: u8) -> ResultScore {
        ResultScore {
            points,
            per_star: 10_000,
            stars,
        }
    }

    #[test]
    fn intro_stall_starts_counting_when_the_wait_actually_resumes() {
        let mut playback = VictoryPlayback::default();
        let result = score(30_000, 3);
        assert!(playback.update(result, 0.).is_empty());
        assert!(playback.update(result, 5.).is_empty());
        assert_eq!(playback.points(), 0);
        assert_eq!(playback.update(result, 5.625), vec![0]);
        assert_eq!(playback.points(), 10_000);
        assert_eq!(playback.gains()[0], Some(5.625));
    }

    #[test]
    fn thresholds_start_gain_clocks_on_their_delivered_frames() {
        let mut playback = VictoryPlayback::default();
        let result = score(30_000, 3);
        assert!(playback.update(result, 1.).is_empty());
        assert!(playback.update(result, 1.624).is_empty());
        assert_eq!(playback.update(result, 1.625), vec![0]);
        assert!(playback.update(result, 1.625).is_empty());
        assert_eq!(playback.update(result, 2.25), vec![1]);
        assert_eq!(playback.update(result, 2.875), vec![2]);
        assert_eq!(playback.gains(), [Some(1.625), Some(2.25), Some(2.875)]);
        assert_eq!(playback.points(), 30_000);
        assert!(!playback.ready());
    }

    #[test]
    fn frame_stall_awards_one_while_counting_then_flushes_on_completion() {
        let mut playback = VictoryPlayback::default();
        let result = score(30_000, 3);
        playback.update(result, 1.);
        assert_eq!(playback.update(result, 5.), vec![0]);
        assert_eq!(playback.gains(), [Some(5.), None, None]);
        // Another frame may have the same clock reading. The native completion
        // branch flushes the remaining stars on that resume, without replaying0.
        assert_eq!(playback.update(result, 5.), vec![1, 2]);
        assert_eq!(playback.gains(), [Some(5.), Some(5.), Some(5.)]);
        assert!(playback.update(result, 5.).is_empty());
        assert!(!playback.ready());
        playback.update(result, 5.999);
        assert!(!playback.ready());
        playback.update(result, 6.);
        assert!(playback.ready());
        assert!(playback.update(result, 20.).is_empty());
    }

    #[test]
    fn in_progress_stall_still_awards_only_one_star_per_resume() {
        let mut playback = VictoryPlayback::default();
        let result = score(40_000, 3);
        playback.update(result, 1.);
        assert_eq!(playback.update(result, 2.875), vec![0]);
        assert!(playback.points() < 40_000);
        assert_eq!(playback.update(result, 2.875), vec![1]);
        assert_eq!(playback.update(result, 2.875), vec![2]);
        assert!(playback.update(result, 2.875).is_empty());
        assert!(!playback.ready());
    }

    #[test]
    fn low_and_zero_scores_receive_minimum_star_at_completion() {
        let mut playback = VictoryPlayback::default();
        let low = score(4_000, 1);
        assert!(playback.update(low, 1.).is_empty());
        assert!(playback.update(low, 1.25).is_empty());
        assert_eq!(playback.points(), 4_000);
        assert_eq!(playback.update(low, 1.3), vec![0]);
        assert_eq!(playback.gains(), [Some(1.3), None, None]);
        assert!(!playback.ready());
        playback.update(low, 2.3);
        assert!(playback.ready());

        playback.reset();
        let zero = score(0, 1);
        assert!(playback.update(zero, 0.9).is_empty());
        assert_eq!(playback.update(zero, 1.), vec![0]);
        assert!(!playback.ready());
        playback.update(zero, 2.);
        assert!(playback.ready());
    }

    #[test]
    fn score_change_backward_clock_and_explicit_reset_rearm_events() {
        let mut playback = VictoryPlayback::default();
        let first = score(30_000, 3);
        assert!(playback.update(first, 1.).is_empty());
        assert_eq!(playback.update(first, 2.), vec![0]);
        assert!(playback.update(score(20_000, 2), 2.).is_empty());
        assert_eq!(playback.gains(), [None; 3]);
        assert_eq!(playback.update(score(20_000, 2), 3.), vec![0]);
        assert!(playback.update(first, 0.).is_empty());
        assert_eq!(playback.gains(), [None; 3]);
        assert_eq!(playback.points(), 0);
        assert!(playback.update(first, 1.).is_empty());
        assert_eq!(playback.update(first, 2.), vec![0]);
        assert!(playback.update(first, 0.5).is_empty());
        assert_eq!(playback.gains(), [None; 3]);
        playback.reset();
        assert!(!playback.ready());
        assert_eq!(playback.points(), 0);
    }

    #[test]
    fn invalid_times_and_bounded_star_counts_do_not_duplicate_events() {
        let mut playback = VictoryPlayback::default();
        assert!(playback.update(score(30_000, 3), f32::NAN).is_empty());
        assert!(playback.update(score(30_000, 3), f32::INFINITY).is_empty());
        let no_stars = score(30_000, 0);
        assert!(playback.update(no_stars, 5.).is_empty());
        assert!(playback.update(no_stars, 5.).is_empty());
        assert_eq!(playback.gains(), [None; 3]);

        let malformed = ResultScore {
            per_star: 0,
            ..score(10, 255)
        };
        assert_eq!(playback.update(malformed, 1.), vec![0]);
        assert_eq!(playback.update(malformed, 5.), vec![1]);
        assert_eq!(playback.update(malformed, 5.), vec![2]);
        assert!(playback.update(malformed, 5.).is_empty());
        assert_eq!(playback.gains(), [Some(1.), Some(5.), Some(5.)]);
    }

    #[test]
    fn counting_sound_tracks_active_nonzero_counting_and_display_score_separately() {
        let mut playback = VictoryPlayback::default();
        let result = score(20_000, 2);
        // Intro phase keeps the ticker sound silent.
        assert!(playback.update_with_display(result, 40_000, 0.5).is_empty());
        assert!(!playback.counting_sound());
        // Counting begins after intro; duration follows m_Score (20_000 / 40_000 * 2.5 = 1.25s).
        assert!(playback.update_with_display(result, 40_000, 1.0).is_empty());
        assert!(playback.counting_sound());
        assert_eq!(playback.points(), 0);
        assert_eq!(playback.display_points(), 0);
        // At 50% progress (elapsed = 1.625), points = 10_000 (1 star) and display_points = 20_000.
        assert_eq!(playback.update_with_display(result, 40_000, 1.625), vec![0]);
        assert!(playback.counting_sound());
        assert_eq!(playback.points(), 10_000);
        assert_eq!(playback.display_points(), 20_000);
        // Reaching total completes on the following resume and stops the ticker sound.
        assert_eq!(playback.update_with_display(result, 40_000, 2.25), vec![1]);
        assert!(playback.counting_sound());
        assert!(playback.update_with_display(result, 40_000, 2.26).is_empty());
        assert!(!playback.counting_sound());
        assert_eq!(playback.points(), 20_000);
        assert_eq!(playback.display_points(), 40_000);

        // Zero-point wins resolve on the first resume without starting a looping ticker.
        playback.reset();
        assert_eq!(playback.update_with_display(score(0, 1), 0, 1.0), vec![0]);
        assert!(!playback.counting_sound());
    }
}
