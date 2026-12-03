//! Preserve fractional rage between grants (native float storage: content/rage.json).
//! Grant timing/base amounts and the integer HUD/damage formulas remain provisional.
use crate::Battle;

impl Battle {
    fn current_rage(&self) -> f32 {
        // Existing callers and capture fixtures can still set the public whole
        // points directly. A changed whole value supersedes the cached fraction.
        if self.rage == self.rage_exact as u32 {
            self.rage_exact
        } else {
            self.rage.min(100) as f32
        }
    }

    pub(crate) fn set_rage(&mut self, value: f32) {
        self.rage_exact = value.clamp(0., 100.);
        self.rage = self.rage_exact as u32;
    }

    pub(crate) fn gain_rage(&mut self, amount: f32) {
        if amount > 0. {
            self.set_rage(self.current_rage() + amount);
        }
    }

    pub(crate) fn reduce_rage(&mut self, amount: f32) {
        self.set_rage(self.current_rage() - amount);
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::{effects::EffectKind, Action, Profile, Source};

    fn battle() -> Battle {
        let profile = Profile {
            unlocked: 3,
            ..Profile::default()
        };
        Battle::new_with_seed(&profile, 3, 123).unwrap()
    }

    #[test]
    fn modified_support_gains_keep_halves_until_the_next_action() {
        let mut battle = battle();
        assert_eq!(battle.heroes.len(), 3);
        for hero in &mut battle.heroes {
            hero.effects.apply(
                "income",
                Source::bird(0),
                -1,
                EffectKind::RageIncomeModifier(6.25),
            );
        }
        // Each support currently grants8 base points. Previously8.5 rounded
        // to9 twice. Native storage retains8.5, then17 rather than18.
        battle.act(0, Action::Support(0)).unwrap();
        assert_eq!(battle.rage, 8);
        assert_eq!(battle.current_rage(), 8.5);
        battle.act(1, Action::Support(1)).unwrap();
        assert_eq!(battle.rage, 17);
        assert_eq!(battle.current_rage(), 17.);
    }

    #[test]
    fn fractions_survive_integer_gain_and_rage_reduction() {
        let mut battle = battle();
        battle.gain_rage(0.75);
        battle.gain_rage(8.);
        battle.reduce_rage(3.);
        assert_eq!(battle.rage, 5);
        assert_eq!(battle.current_rage(), 5.75);
        battle.gain_rage(0.25);
        assert_eq!(battle.rage, 6);
        battle.reduce_rage(50.);
        assert_eq!(battle.current_rage(), 0.);
    }

    #[test]
    fn cap_and_pepper_clear_fractional_state_and_honor_public_overrides() {
        let mut battle = battle();
        battle.gain_rage(99.75);
        assert!(battle.act(0, Action::Pepper).is_err());
        battle.gain_rage(0.5);
        assert_eq!(battle.current_rage(), 100.);
        battle.act(0, Action::Pepper).unwrap();
        assert_eq!(battle.current_rage(), 0.);
        battle.gain_rage(0.5);
        battle.rage = 50;
        battle.gain_rage(0.25);
        assert_eq!(battle.current_rage(), 50.25);
        battle.rage = 0;
        battle.gain_rage(0.25);
        assert_eq!(battle.current_rage(), 0.25);
    }

    #[test]
    fn clones_keep_fractional_state_and_retry_starts_empty() {
        let mut battle = battle();
        battle.gain_rage(20.5);
        let mut cloned = battle.clone();
        cloned.gain_rage(0.25);
        assert_eq!(cloned.current_rage(), 20.75);
        assert_eq!(battle.current_rage(), 20.5);
        let profile = Profile {
            unlocked: 3,
            ..Profile::default()
        };
        let restarted = battle.retry(&profile, 7).unwrap();
        assert_eq!(restarted.current_rage(), 0.);
    }

    #[test]
    fn rage_block_and_zero_income_preserve_pending_fraction() {
        let mut battle = battle();
        battle.gain_rage(0.5);
        battle.heroes[0]
            .effects
            .apply("block", Source::pig(0), 2, EffectKind::RageBlock);
        battle.add_hero_rage(0, 12);
        assert_eq!(battle.current_rage(), 0.5);
        battle.heroes[1].effects.apply(
            "no-income",
            Source::pig(0),
            -1,
            EffectKind::RageIncomeModifier(-100.),
        );
        battle.add_hero_rage(1, 12);
        assert_eq!(battle.current_rage(), 0.5);
    }
}
