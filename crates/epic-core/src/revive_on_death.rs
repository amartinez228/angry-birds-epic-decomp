//! HealOnDeath registers ReviveOnDeath(57) on OnAllHealthLost(21).

use crate::Fighter;

impl Fighter {
    pub(super) fn revive_on_lethal_damage(&mut self, damage: i32) -> i32 {
        if self.hp <= 0 || damage < self.hp {
            return damage;
        }
        let Some(percent) = self.effects.take_revive_on_death_percent() else {
            return damage;
        };
        // Handler41090 sets HP1, queues ModifiedHealth*percent/100 -1, and
        // calls HealCurrentTurn ignoring standard/consumable heal effects.
        let amount = (self.effective_max_hp() * percent) / 100. - 1.;
        self.hp = 1;
        self.queue_healing(amount);
        let healed = self.resolve_healing_with_standard_effects(false);
        // The damage service subsequently subtracts the handler's return value.
        // A negative normalized heal returns zero; all other results return one.
        // Native delayed curse/blessing cleanup and other death callbacks remain
        // separate work; do not approximate them with purge(), which drops passives.
        i32::from(healed >= 0)
    }
}

#[cfg(test)]
mod tests {
    use crate::{effects::EffectKind, Battle, Outcome, Profile, Side, Source, HATS, SKILLS};

    fn battle(id: &str) -> Battle {
        let mut battle = Battle::new(
            &Profile {
                unlocked: 3,
                ..Profile::default()
            },
            3,
        )
        .unwrap();
        let skill = *SKILLS.iter().find(|skill| skill.id == id).unwrap();
        battle.apply_passive_skill(Side::Birds, 0, skill);
        battle.heroes[0].hp = 100;
        battle.heroes[0].max_hp = 1000;
        battle.heroes[1].hp = 200;
        battle.heroes[1].max_hp = 1000;
        battle
    }

    fn armed(battle: &Battle) -> bool {
        battle.heroes[0]
            .effects
            .entries()
            .iter()
            .any(|e| matches!(e.kind, EffectKind::HealOnDeath(_)))
    }

    #[test]
    fn original_reborn_and_save_me_revive_the_wearer_without_healing_allies() {
        for id in ["bird_yellow_set_bonus_03", "bird_blue_set_bonus_03"] {
            let mut battle = battle(id);
            let rng = battle.rng_state;
            battle.heroes[0].receive_normalized_damage(1000);
            // Handler: HP=1; queue1000*50% -1; normalize499; heal; residual hit1.
            assert_eq!(battle.heroes[0].hp, 499, "{id}");
            assert!(!battle.heroes[0].knocked_out);
            assert!(!armed(&battle));
            battle.check_death_passives();
            assert_eq!(battle.heroes[1].hp, 200);
            assert_eq!(battle.rng_state, rng); // One-value native effect has no chance roll.
        }
    }

    #[test]
    fn nonlethal_hits_preserve_revive_and_the_next_lethal_hit_consumes_it_once() {
        let mut battle = battle("bird_yellow_set_bonus_03");
        battle.heroes[0].receive_normalized_damage(99);
        assert_eq!(battle.heroes[0].hp, 1);
        assert!(armed(&battle));
        battle.heroes[0].receive_normalized_damage(1);
        assert_eq!(battle.heroes[0].hp, 499);
        assert!(!armed(&battle));
        battle.heroes[0].receive_normalized_damage(499);
        assert_eq!(battle.heroes[0].hp, 0);
        assert!(battle.heroes[0].knocked_out);
    }

    #[test]
    fn revive_uses_fractional_maximum_health_with_integer_override_fallback() {
        for (maximum, expected) in [(55, 27), (1000, 499)] {
            let mut battle = battle("bird_yellow_set_bonus_03");
            battle.heroes[0].base_hp_f32 = 55.4;
            battle.heroes[0].max_hp = maximum;
            battle.heroes[0].hp = 10;
            battle.heroes[0].receive_normalized_damage(1000);
            assert_eq!(battle.heroes[0].hp, expected);
        }
    }

    #[test]
    fn revive_combines_raw_heal_queue_and_bypasses_standard_healing_reductions() {
        let mut battle = battle("bird_yellow_set_bonus_03");
        battle.heroes[0].effects.apply(
            "curse",
            Source::pig(0),
            3,
            EffectKind::HealingReduction(100.),
        );
        battle.heroes[0].queue_healing(1.5);
        battle.heroes[0].receive_normalized_damage(100);
        assert_eq!(battle.heroes[0].hp, 500); // 499+1.5=500.5 ->500, then HP1+500-1.
        assert_eq!(battle.heroes[0].summed_heal_per_turn, 0.);
    }

    #[test]
    fn ignored_or_capped_nonlethal_damage_does_not_consume_revive() {
        for guard in [
            EffectKind::IgnoreDamage {
                threshold: 10,
                ignore_higher: true,
            },
            EffectKind::CapDamageToMaxHp(5.),
        ] {
            let mut battle = battle("bird_yellow_set_bonus_03");
            battle.heroes[0]
                .effects
                .apply("guard", Source::bird(0), -1, guard);
            battle.heroes[0].receive_normalized_damage(1000);
            assert!(armed(&battle));
            assert!(battle.heroes[0].alive());
            assert!(battle.heroes[0].hp <= 100);
        }
    }

    #[test]
    fn a_death_scan_does_not_treat_revive_on_death_as_an_ally_heal() {
        let mut battle = battle("bird_yellow_set_bonus_03");
        battle.heroes[0].hp = 0; // Bypass the lethal-damage trigger deliberately.
        battle.heroes[0].knocked_out = true;
        battle.check_death_passives();
        assert_eq!(battle.heroes[1].hp, 200);
        assert!(armed(&battle));
    }

    #[test]
    fn lethal_periodic_poison_uses_the_same_revive_trigger() {
        let mut battle = battle("bird_blue_set_bonus_03");
        battle.heroes[0]
            .effects
            .apply("poison", Source::pig(0), 3, EffectKind::Poison(100));
        battle.periodic_effects_turn(Source::bird(0));
        assert_eq!(battle.heroes[0].hp, 499);
        assert!(battle.heroes[0].alive());
        assert!(!armed(&battle));
    }

    #[test]
    fn nonpositive_revive_heal_preserves_native_residual_damage_branch() {
        for (percent, expected_hp) in [(0., 1), (0.1, 0)] {
            let mut battle = battle("bird_yellow_set_bonus_03");
            battle.heroes[0].effects = Default::default();
            battle.heroes[0].effects.apply(
                "edge",
                Source::bird(0),
                -1,
                EffectKind::HealOnDeath(percent),
            );
            battle.heroes[0].receive_normalized_damage(100);
            assert_eq!(battle.heroes[0].hp, expected_hp);
            assert!(!armed(&battle));
            assert_eq!(battle.heroes[0].summed_heal_per_turn, 0.);
        }
    }

    #[test]
    fn live_enemy_attack_revives_last_bird_before_defeat_resolution() {
        let mut battle = battle("bird_yellow_set_bonus_03");
        for hero in &mut battle.heroes[1..] {
            hero.hp = 0;
            hero.knocked_out = true;
        }
        battle.enemies[0].attack = 1000;
        let attack = SKILLS[HATS[battle.heroes[0].hat].attack];
        battle.execute_enemy_skill(0, 0, attack);
        battle.resolve();
        assert_eq!(battle.heroes[0].hp, 499);
        assert!(battle.heroes[0].alive());
        assert_eq!(battle.outcome, Outcome::Active);
        assert!(!armed(&battle));
    }
}
