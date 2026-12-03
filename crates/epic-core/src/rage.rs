//! Preserve fractional rage between grants (native float storage: content/rage.json).
//! Standard hit grants follow recovered services; special callbacks, complete
//! faction availability and enemy-PvP rage remain unfinished.
use crate::Battle;

impl Battle {
    pub(crate) fn current_rage(&self) -> f32 {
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

    pub(crate) fn attack_rage(&mut self, hero: usize, first_target: &mut bool) {
        self.add_hero_rage(hero, if *first_target { 10 } else { 1 });
        *first_target = false;
    }

    pub fn can_use_rage(&self, hero: usize) -> bool {
        self.outcome == crate::Outcome::Active
            && self.rage >= 100
            && self
                .heroes
                .get(hero)
                .is_some_and(|bird| bird.can_act() && !bird.effects.has_rage_block())
    }

    pub(crate) fn receive_hero_hit(&mut self, hero: usize, amount: i32) -> i32 {
        let queued = self.heroes[hero].prepare_normalized_damage(amount);
        self.receive_damage_rage(hero, queued.unwrap_or(0));
        queued.map_or(0, |damage| self.heroes[hero].apply_lethal_damage(damage))
    }

    pub(crate) fn receive_damage_rage(&mut self, hero: usize, normalized_damage: i32) {
        let base = if normalized_damage > 0 && self.rage_initial_health > 0 {
            ((normalized_damage as f32 / self.rage_initial_health as f32)
                * f32::from_bits(0x3f266666))
                * 100.
        } else {
            0.
        };
        // Native trigger13 income operations precede trigger25 Energize.
        let modified = self.heroes[hero].effects.modify_rage_income(base);
        let gain = self.heroes[hero].effects.add_attacked_rage(modified);
        self.gain_rage(gain);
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
    fn modified_attack_gains_keep_halves_until_the_next_action() {
        let mut battle = battle();
        assert_eq!(battle.heroes.len(), 3);
        for hero in &mut battle.heroes {
            hero.effects.apply(
                "income",
                Source::bird(0),
                -1,
                EffectKind::RageIncomeModifier(5.),
            );
        }
        // Two first-hit grants of10, each modified to10.5, accumulate to21.
        battle.enemies[0].hp = 10000;
        battle.enemies[0].max_hp = 10000;
        battle.act(0, Action::Attack(0)).unwrap();
        assert_eq!(battle.rage, 10);
        assert_eq!(battle.current_rage(), 10.5);
        battle.act(2, Action::Attack(0)).unwrap();
        assert_eq!(battle.rage, 21);
        assert_eq!(battle.current_rage(), 21.);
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
    fn rage_block_prevents_spending_but_does_not_block_income() {
        let mut battle = battle();
        battle.gain_rage(0.5);
        battle.heroes[0]
            .effects
            .apply("block", Source::pig(0), 2, EffectKind::RageBlock);
        battle.add_hero_rage(0, 12);
        assert_eq!(battle.current_rage(), 12.5);
        battle.set_rage(100.);
        assert!(!battle.can_use_rage(0));
        assert!(battle.can_use_rage(1));
        assert!(battle.act(0, Action::Pepper).is_err());
        assert_eq!(battle.current_rage(), 100.);
        battle.set_rage(0.5);
        battle.heroes[1].effects.apply(
            "no-income",
            Source::pig(0),
            -1,
            EffectKind::RageIncomeModifier(-100.),
        );
        battle.add_hero_rage(1, 12);
        assert_eq!(battle.current_rage(), 0.5);
    }
    #[test]
    fn rage_scaled_attack_retains_fraction_until_damage_normalization() {
        let mut battle = battle();
        battle.heroes[0].attack = 1000;
        battle.enemies[0].hp = 5000;
        battle.enemies[0].max_hp = 5000;
        battle.set_rage(50.75);
        let attack = crate::SKILLS
            .iter()
            .find(|s| s.id == "bird_attack_black_berserk")
            .copied()
            .unwrap();
        battle.strike_with(0, 0, attack).unwrap();
        // 1050 base +1000*0.50*0.5075 =1303.75, normalized once to1304.
        assert_eq!(battle.enemies[0].hp, 5000 - 1304);
    }

    #[test]
    fn fractional_rage_damage_bonus_respects_both_threshold_directions() {
        use crate::effects::Effects;
        let mut effects = Effects::default();
        effects.apply(
            "above",
            Source::pig(0),
            -1,
            EffectKind::DamageByRage {
                percent_per_delta: 2.,
                higher: true,
                min_max_value: 50.,
            },
        );
        assert_eq!(effects.damage_by_rage_bonus_float(50.75), 1.5);
        assert_eq!(effects.damage_by_rage_bonus_float(49.75), 0.);
        effects.apply(
            "below",
            Source::pig(0),
            -1,
            EffectKind::DamageByRage {
                percent_per_delta: 4.,
                higher: false,
                min_max_value: 50.,
            },
        );
        assert_eq!(effects.damage_by_rage_bonus_float(49.75), 1.);
        // Existing public whole-point callers retain their old API and result.
        assert_eq!(effects.damage_by_rage_bonus(49), 4.);
    }
    #[test]
    fn standard_multi_hit_and_area_grants_share_one_first_target() {
        let mut battle = battle();
        while battle.enemies.len() < 3 {
            battle.enemies.push(battle.enemies[0].clone());
        }
        for enemy in &mut battle.enemies {
            enemy.hp = 10000;
            enemy.max_hp = 10000;
        }
        battle.heroes[0].attack = 100;
        let mut attack = crate::SKILLS[crate::HATS[battle.heroes[0].hat].attack];
        attack.parameters = &[
            ("all", 1.),
            ("attack_count", 3.),
            ("damage_in_percent", 10.),
        ];
        battle.strike_with(0, 0, attack).unwrap();
        assert_eq!(battle.rage, 18); //10 +8 subsequent resolutions.
        battle.set_rage(0.);
        for enemy in &mut battle.enemies {
            enemy.hp = 1;
        }
        battle.strike_with(0, 0, attack).unwrap();
        assert_eq!(battle.rage, 12); //Dead targets cannot generate later hit grants.
    }

    #[test]
    fn zero_damage_and_evaded_attack_resolutions_still_grant_rage() {
        let mut battle = battle();
        battle.enemies[0]
            .effects
            .apply("evade", Source::pig(0), -1, EffectKind::EvadeChance(100.));
        let before = battle.enemies[0].hp;
        let mut attack = crate::SKILLS[crate::HATS[battle.heroes[0].hat].attack];
        attack.parameters = &[("damage_in_percent", 0.)];
        battle.strike_with(0, 0, attack).unwrap();
        assert_eq!(battle.rage, 10);
        assert_eq!(battle.enemies[0].hp, before);
        attack.parameters = &[("damage_in_percent", 100.)];
        battle.strike_with(0, 0, attack).unwrap();
        assert_eq!(battle.rage, 20);
        assert_eq!(battle.enemies[0].hp, before);
    }

    #[test]
    fn each_spray_shot_starts_a_new_native_attack_grant() {
        let mut battle = battle();
        for enemy in &mut battle.enemies {
            enemy.hp = 10000;
            enemy.max_hp = 10000;
        }
        let mut spray = *crate::SKILLS
            .iter()
            .find(|skill| skill.template == "SprayAttackSkill")
            .unwrap();
        spray.parameters = &[("spray_count", 3.), ("damage_in_percent", 10.)];
        battle.strike_with(0, 0, spray).unwrap();
        assert_eq!(battle.rage, 30);
    }

    #[test]
    fn ordinary_support_has_no_generic_rage_grant() {
        let mut battle = battle();
        battle.act(0, Action::Support(0)).unwrap();
        assert_eq!(battle.current_rage(), 0.);
    }

    #[test]
    fn received_damage_modifiers_precede_energize_and_ignore_pepper_block() {
        let mut battle = battle();
        battle.rage_initial_health = 1000;
        // Insert reduction first: native operation39 still runs before40.
        let effects = &mut battle.heroes[0].effects;
        effects.apply(
            "reduction",
            Source::pig(0),
            -1,
            EffectKind::RageIncomeReduction(50.),
        );
        effects.apply(
            "increase",
            Source::bird(0),
            -1,
            EffectKind::RageIncomeModifier(50.),
        );
        effects.apply("energize", Source::bird(1), 3, EffectKind::RageOnHit(5.));
        effects.apply("block", Source::pig(0), 3, EffectKind::RageBlock);
        battle.receive_damage_rage(0, 20);
        let base = ((20. / 1000.) * f32::from_bits(0x3f266666)) * 100.;
        let increased = base + (50. * base) / 100.;
        let expected = increased + (50. * increased) / -100. + 5.;
        assert_eq!(battle.current_rage(), expected);
        battle.set_rage(0.);
        battle.receive_damage_rage(0, 0);
        assert_eq!(battle.current_rage(), 5.);
    }

    #[test]
    fn initial_health_denominator_is_captured_before_later_stat_changes() {
        let mut battle = battle();
        let initial: i32 = battle
            .heroes
            .iter()
            .map(|hero| hero.base_hp_f32 as i32)
            .sum();
        assert_eq!(battle.rage_initial_health, initial);
        for hero in &mut battle.heroes {
            hero.hp = 1;
            hero.max_hp = 10000;
            hero.base_hp_f32 = 10000.75;
        }
        battle.receive_damage_rage(0, 10);
        let expected = ((10. / initial as f32) * f32::from_bits(0x3f266666)) * 100.;
        assert_eq!(battle.current_rage(), expected);
        assert_eq!(battle.clone().rage_initial_health, initial);
    }

    #[test]
    fn owned_golden_chili_fills_fresh_campaign_and_extra_mode_battles() {
        let mut profile = Profile {
            unlocked: 3,
            ..Profile::default()
        };
        profile
            .resources
            .deposit("permanent_golden_chili", 1, 1)
            .unwrap();
        let saved = profile.encode();
        let campaign = Battle::new_with_seed(&profile, 3, 123).unwrap();
        assert_eq!(campaign.current_rage(), 100.);
        assert_eq!(campaign.retry(&profile, 456).unwrap().current_rage(), 100.);
        for day in 0..7 {
            assert_eq!(
                Battle::new_daily_dungeon(&profile, day, 123)
                    .unwrap()
                    .current_rage(),
                100.
            );
        }
        assert_eq!(
            Battle::new_chronicle_cave(&profile, 0, 0, 123)
                .unwrap()
                .current_rage(),
            100.
        );
        let event = crate::arena_events::EVENT_BATTLES[0];
        assert_eq!(
            Battle::new_event_battle(&profile, event.hotspot_id, 123)
                .unwrap()
                .current_rage(),
            100.
        );
        assert_eq!(profile.encode(), saved);
    }
    #[test]
    fn receiving_rage_uses_guarded_queued_damage_before_overkill_clamp() {
        let mut battle = battle();
        battle.rage_initial_health = 1000;
        battle.heroes[0].hp = 5;
        assert_eq!(battle.receive_hero_hit(0, 20), 5);
        let expected = ((20. / 1000.) * f32::from_bits(0x3f266666)) * 100.;
        assert_eq!(battle.current_rage(), expected);
        battle.set_rage(0.);
        battle.heroes[1].effects.apply(
            "ignore",
            Source::bird(1),
            -1,
            EffectKind::IgnoreDamage {
                threshold: 100,
                ignore_higher: false,
            },
        );
        battle.heroes[1]
            .effects
            .apply("energize", Source::bird(1), 3, EffectKind::RageOnHit(5.));
        let hp = battle.heroes[1].hp;
        assert_eq!(battle.receive_hero_hit(1, 20), 0);
        assert_eq!(battle.heroes[1].hp, hp);
        assert_eq!(battle.current_rage(), 5.);
    }
    #[test]
    fn fixed_consumable_rage_bypasses_income_modifiers_without_rounding() {
        let mut battle = battle();
        battle.heroes[0].effects.apply(
            "income",
            Source::bird(0),
            -1,
            EffectKind::RageIncomeModifier(50.),
        );
        battle.heroes[0]
            .effects
            .apply("blocked", Source::pig(0), 2, EffectKind::RageBlock);
        let skill = crate::SKILLS
            .iter()
            .find(|skill| skill.template == "IncreaseRageSkill")
            .unwrap();
        battle.use_consumable_skill(skill.id, 0, 12.5).unwrap();
        assert_eq!(battle.current_rage(), 12.5);
        battle.use_consumable_skill(skill.id, 0, 200.).unwrap();
        assert_eq!(battle.current_rage(), 100.);
        assert!(!battle.can_use_rage(0));
    }
    #[test]
    fn blocked_hit_does_not_enter_the_lethal_revival_tail() {
        let mut battle = battle();
        let hero = &mut battle.heroes[0];
        hero.hp = 0;
        hero.effects
            .apply("revive", Source::bird(0), -1, EffectKind::HealOnDeath(50.));
        hero.effects.apply(
            "ignore",
            Source::bird(0),
            -1,
            EffectKind::IgnoreDamage {
                threshold: 100,
                ignore_higher: false,
            },
        );
        let effects = hero.effects.clone();
        assert_eq!(battle.receive_hero_hit(0, 20), 0);
        assert_eq!(battle.heroes[0].hp, 0);
        assert_eq!(battle.heroes[0].effects, effects);
    }
}
