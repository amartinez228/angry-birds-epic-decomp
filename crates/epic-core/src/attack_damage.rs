//! Conditional attack coefficients traced in original Init/damage callbacks.
//! Float coefficients flow into target defenses before native normalization.
//! Remaining perk/hook ordering and unimplemented status conditions retain
//! ordinary attack damage until their apply templates are implemented.
use crate::{effects::Effects, SkillDefinition};

impl SkillDefinition {
    /// Native conditional callbacks return a float and only enable positive
    /// coefficients. Keep base and conditional fractions through this method;
    /// the target's damage boundary performs ties-to-even normalization later.
    pub(crate) fn damage_against(
        &self,
        power: f32,
        source_hp_ratio: f32,
        target: &Effects,
    ) -> f32 {
        let base = power * (self.parameter("damage_in_percent", 100.) / 100.);
        if self.template == "SimpleAttackWithDamageBonusFromHealth" {
            let bonus = self.parameter("bonus_damage", 0.);
            let hp_percent = source_hp_ratio * 100.;
            let factor = (bonus / 100.) * (100. - hp_percent) / 100.;
            return if self.has_parameter("health_missing") {
                base * (1. + factor)
            } else {
                base * (1. - factor)
            };
        }
        // Identify whether any conditional bonus applies. These parameters
        // gate on specific active status effects; only positive multipliers
        // are enabled per native Init/callback recovery.
        let multiplier = if self.has_parameter("bonus_damage_vs_wet") && target.is_wet() {
            self.parameter("bonus_damage_vs_wet", 0.)
        } else if self.has_parameter("bonus_damage_vs_goo") && target.is_goo() {
            self.parameter("bonus_damage_vs_goo", 0.)
        } else if self.has_parameter("bonus_damage_vs_ink") && target.is_ink() {
            self.parameter("bonus_damage_vs_ink", 0.)
        } else if self.has_parameter("bonus_damage_vs_pumpkin") && target.is_pumpkin() {
            self.parameter("bonus_damage_vs_pumpkin", 0.)
        } else {
            match self.template {
                "AttackWithBonusDamageVsDebuff" if target.has_curse() => {
                    self.parameter("damage_against_debuff", 0.)
                }
                "AttackWithBonusDamage" if target.is_stunned() => {
                    self.parameter("bonus_damage_vs_stun", 0.)
                }
                _ => return base,
            }
        };
        if multiplier <= 0. {
            return base;
        }
        base * (multiplier / 100.)
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::{
        effects::{EffectKind, Source},
        SKILLS,
    };

    #[test]
    fn conditional_multipliers_keep_fractional_base_damage() {
        let mut target = Effects::default();
        target.apply("curse", Source::bird(0), 3, EffectKind::Stun);
        let stone = SKILLS
            .iter()
            .find(|s| s.template == "AttackWithBonusDamageVsDebuff")
            .unwrap();
        let stone = SkillDefinition {
            parameters: &[("damage_in_percent", 65.), ("damage_against_debuff", 150.)],
            ..*stone
        };
        assert_eq!(
            crate::combat_math::normalize(stone.damage_against(23., 1., &target)),
            22
        );
        let frost = SKILLS
            .iter()
            .find(|s| s.template == "AttackWithBonusDamage")
            .unwrap();
        let frost = SkillDefinition {
            parameters: &[("damage_in_percent", 90.), ("bonus_damage_vs_stun", 150.)],
            ..*frost
        };
        assert_eq!(
            crate::combat_math::normalize(frost.damage_against(3., 1., &target)),
            4
        );
        assert_eq!(
            crate::combat_math::normalize(stone.damage_against(23., 1., &Effects::default())),
            15
        );
    }

    #[test]
    fn wet_goo_ink_pumpkin_bonus_damage_enables_only_when_status_present() {
        let prototype = *SKILLS
            .iter()
            .find(|s| s.template == "AttackWithBonusDamage")
            .unwrap();
        let clean = Effects::default();
        let mut wet_target = Effects::default();
        wet_target.apply("wet", Source::pig(0), 3, EffectKind::Wet);
        // bonus_damage_vs_wet activates on Wet target, not on clean target.
        let wet_skill = SkillDefinition {
            parameters: &[("damage_in_percent", 100.), ("bonus_damage_vs_wet", 150.)],
            ..prototype
        };
        assert_eq!(
            crate::combat_math::normalize(wet_skill.damage_against(100., 1., &clean)),
            100
        );
        assert_eq!(
            crate::combat_math::normalize(wet_skill.damage_against(100., 1., &wet_target)),
            150
        );

        // bonus_damage_vs_goo activates on Goo target.
        let goo_skill = SkillDefinition {
            parameters: &[("damage_in_percent", 100.), ("bonus_damage_vs_goo", 125.)],
            ..prototype
        };
        let mut goo_target = Effects::default();
        goo_target.apply("goo", Source::pig(0), 2, EffectKind::Goo(25.));
        assert_eq!(
            crate::combat_math::normalize(goo_skill.damage_against(100., 1., &clean)),
            100
        );
        assert_eq!(
            crate::combat_math::normalize(goo_skill.damage_against(100., 1., &goo_target)),
            125
        );

        // bonus_damage_vs_ink activates on Ink target.
        let ink_skill = SkillDefinition {
            parameters: &[("damage_in_percent", 100.), ("bonus_damage_vs_ink", 150.)],
            ..prototype
        };
        let mut ink_target = Effects::default();
        ink_target.apply("ink", Source::pig(0), 2, EffectKind::Ink);
        assert_eq!(
            crate::combat_math::normalize(ink_skill.damage_against(100., 1., &clean)),
            100
        );
        assert_eq!(
            crate::combat_math::normalize(ink_skill.damage_against(100., 1., &ink_target)),
            150
        );

        // bonus_damage_vs_pumpkin activates on Pumpkin target.
        let pumpkin_skill = SkillDefinition {
            parameters: &[("damage_in_percent", 100.), ("bonus_damage_vs_pumpkin", 125.)],
            ..prototype
        };
        let mut pumpkin_target = Effects::default();
        pumpkin_target.apply("pumpkin", Source::pig(0), 2, EffectKind::Pumpkin);
        assert_eq!(
            crate::combat_math::normalize(pumpkin_skill.damage_against(100., 1., &clean)),
            100
        );
        assert_eq!(
            crate::combat_math::normalize(pumpkin_skill.damage_against(100., 1., &pumpkin_target)),
            125
        );
    }

    #[test]
    fn health_based_bonus_damage_matches_native_avenger_and_seadog_formulas() {
        let avenger = *SKILLS
            .iter()
            .find(|s| s.id == "bird_attack_red_avenger")
            .unwrap();
        // Avenger: damage_in_percent=90, bonus_damage=200, health_missing present.
        assert_eq!(
            crate::combat_math::normalize(avenger.damage_against(100., 1.0, &Effects::default())),
            90
        );
        assert_eq!(
            crate::combat_math::normalize(avenger.damage_against(100., 0.5, &Effects::default())),
            180
        );
        assert_eq!(
            crate::combat_math::normalize(avenger.damage_against(100., 0.0, &Effects::default())),
            270
        );

        let seadog = *SKILLS
            .iter()
            .find(|s| s.id == "bird_attack_black_seadog")
            .unwrap();
        // Sea Dog: damage_in_percent=125, bonus_damage=100, no health_missing.
        assert_eq!(
            crate::combat_math::normalize(seadog.damage_against(100., 1.0, &Effects::default())),
            125
        );
        assert_eq!(
            crate::combat_math::normalize(seadog.damage_against(100., 0.6, &Effects::default())),
            75
        );
        assert_eq!(
            crate::combat_math::normalize(seadog.damage_against(100., 0.0, &Effects::default())),
            0
        );
    }

    #[test]
    fn nonpositive_coefficients_disable_the_condition_instead_of_zeroing_damage() {
        let mut target = Effects::default();
        target.apply("curse", Source::bird(0), 3, EffectKind::Stun);
        let prototype = SKILLS
            .iter()
            .find(|s| s.template == "AttackWithBonusDamageVsDebuff")
            .unwrap();
        for parameters in [
            &[("damage_in_percent", 65.), ("damage_against_debuff", 0.)][..],
            &[("damage_in_percent", 65.), ("damage_against_debuff", -50.)][..],
            &[("damage_in_percent", 65.)][..],
        ] {
            let skill = SkillDefinition {
                parameters,
                ..*prototype
            };
            assert_eq!(skill.damage_against(100., 1., &target), 65.);
        }
    }
}
