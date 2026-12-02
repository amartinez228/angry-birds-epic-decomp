//! Enemy combo selection follows the native BattleService combo routines.
//! Special templates and support feasibility checks are still incomplete.
use crate::{
    effects::{EffectKind, Source},
    percent,
    retaliation::Retaliation,
    Battle, Fighter, SkillDefinition, SKILLS,
};

#[derive(Clone, Debug, Default)]
pub struct EnemyAi {
    combo: Option<usize>,
    next: usize,
    charge: Option<Charging>,
    pub(crate) undead_revive: Option<(u32, f32)>,
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::{effects::Effects, Profile, Side, PIGS};
    #[test]
    fn enemy_conditional_damage_uses_the_same_curse_rules_as_birds() {
        let mut battle = battle("pig_minion_rogue_bird1_1hit");
        battle.enemies[0].attack = 200;
        let skill = SKILLS
            .iter()
            .find(|skill| skill.id == "pig_attack_pigmies_spectators_b")
            .copied()
            .unwrap();
        battle.heroes[0]
            .effects
            .apply("curse", Source::pig(0), 2, EffectKind::Weakness(10.));
        battle.execute_enemy_skill(0, 0, skill);
        assert_eq!(battle.heroes[0].hp, 9685); // Three 70 * 1.5 hits.
        battle.heroes[0].effects.cleanse();
        battle.execute_enemy_skill(0, 0, skill);
        assert_eq!(battle.heroes[0].hp, 9475);
        // Wet/ink/etc. have no engine status model yet: a stun must not stand
        // in for one of those unrelated conditional flags.
        let wet = SKILLS
            .iter()
            .find(|skill| skill.id == "pig_attack_drone_blue")
            .copied()
            .unwrap();
        battle.heroes[0]
            .effects
            .apply("stun", Source::pig(0), 1, EffectKind::Stun);
        battle.execute_enemy_skill(0, 0, wet);
        assert_eq!(battle.heroes[0].hp, 9275);
    }
    #[test]
    fn collateral_stun_executes_secondary_damage_before_primary_then_stuns_primary() {
        let mut battle = battle("pig_brute_brute_bird1");
        for hero in &mut battle.heroes {
            hero.hp = 1000;
            hero.max_hp = 1000;
        }
        battle.enemies[0].attack = 100;
        battle.enable_presentation_trace();
        let skill = SKILLS
            .iter()
            .find(|skill| skill.id == "pig_attack_brute_battering")
            .copied()
            .unwrap();
        battle.execute_enemy_skill(0, 0, skill);
        assert_eq!(
            battle.heroes.iter().map(|hero| hero.hp).collect::<Vec<_>>(),
            vec![750, 875, 875]
        );
        assert!(battle.heroes[0].effects.is_stunned());
        assert!(!battle.heroes[1].effects.is_stunned() && !battle.heroes[2].effects.is_stunned());
        let events = battle.take_presentation_events();
        let crate::combat_events::CombatEvent::StateChanged(first) = &events[0] else {
            panic!("Secondary damage state");
        };
        assert_eq!(
            first.heroes[0].hp, 1000,
            "Primary damage must follow collateral"
        );
        assert_eq!(first.heroes.iter().filter(|hero| hero.hp == 875).count(), 1);
    }

    fn battle(pig_id: &str) -> Battle {
        let profile = Profile {
            unlocked: 3,
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 123).unwrap();
        battle.enemies.truncate(1);
        let pig = PIGS.iter().position(|pig| pig.id == pig_id).unwrap();
        battle.enemies[0].pig = Some(pig);
        battle.enemies[0].name = PIGS[pig].name.into();
        battle.enemies[0].hp = 10000;
        battle.enemies[0].max_hp = 10000;
        battle.enemies[0].attack = 10;
        battle.enemies[0]
            .effects
            .apply("forced-target", Source::bird(0), 99, EffectKind::Taunt(0));
        for hero in &mut battle.heroes {
            hero.hp = 10000;
            hero.max_hp = 10000;
        }
        battle
    }

    #[test]
    fn original_brute_charges_three_turns_then_deals_three_hundred_percent() {
        let mut battle = battle("pig_brute_brute_bird1");
        for turns in [3, 2, 1] {
            battle.enemy_action(0);
            assert_eq!(battle.heroes[0].hp, 10000);
            assert_eq!(battle.enemies[0].ai.charging_turns(), Some(turns));
        }
        battle.enemy_action(0);
        assert_eq!(battle.heroes[0].hp, 9970);
        assert_eq!(battle.enemies[0].ai.charging_turns(), None);
        battle.enemy_action(0);
        assert_eq!(battle.enemies[0].ai.charging_turns(), Some(3));
    }

    #[test]
    fn original_guard_captain_shields_then_attacks_three_times_before_repeating() {
        let mut battle = battle("pig_knight_guard_captain_bird1");
        for cycle in 0..2 {
            battle.enemy_action(0);
            assert_eq!(battle.enemies[0].effects.protection(), 30.);
            assert_eq!(battle.heroes[0].hp, 10000 - cycle * 30);
            for _ in 0..3 {
                battle.enemy_action(0);
            }
        }
        assert_eq!(battle.heroes[0].hp, 9940);
    }

    #[test]
    fn original_rogue_hits_twice_and_stops_if_retaliation_kills_attacker() {
        let mut battle = battle("pig_minion_rogue_bird1_1hit");
        battle.enemy_action(0);
        assert_eq!(battle.heroes[0].hp, 9980);
        battle.heroes[0].effects.apply(
            "thorns",
            Source::bird(1),
            3,
            EffectKind::Retaliation(Retaliation::Fixed { damage: 10000 }),
        );
        battle.enemy_action(0);
        assert_eq!(battle.heroes[0].hp, 9970);
        assert!(!battle.enemies[0].alive());
    }

    #[test]
    fn original_pyropig_charge_releases_area_damage() {
        let mut battle = battle("pig_caster_pyropig_bird2");
        battle.enemy_action(0);
        battle.enemy_action(0);
        assert!(battle.heroes.iter().all(|hero| hero.hp == 10000));
        battle.enemy_action(0);
        assert!(battle.heroes.iter().all(|hero| hero.hp == 9980));
    }

    #[test]
    fn original_pirate_multihit_applies_weakness_with_pig_source() {
        let mut battle = battle("pig_pirate_pirate");
        battle.enemy_action(0);
        assert_eq!(battle.heroes[0].hp, 9980);
        assert_eq!(
            battle.heroes[0].attack_value(),
            percent(battle.heroes[0].attack, 80.)
        );
        let debuff = battle.heroes[0]
            .effects
            .entries()
            .iter()
            .find(|effect| matches!(effect.kind, EffectKind::Weakness(_)))
            .unwrap();
        assert_eq!(debuff.source, Source::pig(0));
        assert_eq!(debuff.turns, 1);
    }

    #[test]
    fn original_matey_uses_direct_damage_and_poison_from_attack_power() {
        let mut battle = battle("pig_pirate_matey");
        battle.enemy_action(0);
        assert_eq!(battle.heroes[0].hp, 9996);
        assert_eq!(battle.heroes[0].effects.poison_damage(), 10);
        assert_eq!(battle.heroes[0].effects.entries()[0].turns, 2);
    }

    #[test]
    fn cage_waits_instead_of_attacking() {
        let mut battle = battle("pig_yellow_cage");
        battle.enemy_action(0);
        assert!(battle.heroes.iter().all(|hero| hero.hp == 10000));
        assert_eq!(battle.rage, 0);
    }

    #[test]
    fn weighted_combos_are_seeded_and_preserve_each_full_chain() {
        let mut first = battle("pig_moustache_pirate_captain_boss");
        let mut second = first.clone();
        let mut chains = std::collections::HashSet::new();
        for _ in 0..100 {
            let a = first.next_enemy_skill(0).unwrap();
            let b = second.next_enemy_skill(0).unwrap();
            assert_eq!(a, b);
            chains.insert(a);
            if SKILLS[a].target_type == 2 {
                assert_eq!(
                    SKILLS[first.next_enemy_skill(0).unwrap()].id,
                    "pig_attack_moustache_pirate_captain_01"
                );
                second.next_enemy_skill(0);
            }
        }
        assert_eq!(chains.len(), 2);
    }

    #[test]
    fn targeting_uses_current_health_and_respects_ally_self_exclusion() {
        let mut battle = battle("pig_shaman_shaman");
        battle.heroes[0].hp = 300;
        battle.heroes[1].hp = 200;
        battle.heroes[2].hp = 100;
        battle.enemies[0].effects = Effects::default();
        let attack = SKILLS
            .iter()
            .find(|skill| skill.id == "pig_attack_shaman_shaman")
            .copied()
            .unwrap();
        assert_eq!(
            battle.enemy_target(
                0,
                SkillDefinition {
                    targeting: 1,
                    ..attack
                }
            ),
            Some(2)
        );
        assert_eq!(
            battle.enemy_target(
                0,
                SkillDefinition {
                    targeting: 3,
                    ..attack
                }
            ),
            Some(0)
        );
        let heal = SKILLS
            .iter()
            .find(|skill| skill.id == "pig_support_shaman_shaman")
            .copied()
            .unwrap();
        assert_eq!(battle.enemy_target(0, heal), Some(0));
        assert_eq!(
            battle.enemy_target(
                0,
                SkillDefinition {
                    target_self: false,
                    ..heal
                }
            ),
            None
        );
    }

    #[test]
    fn enemy_heal_uses_caster_health_and_cleanses() {
        let mut battle = battle("pig_shaman_shaman");
        battle.enemies[0].hp = 100;
        battle.enemies[0]
            .effects
            .apply("poison", Source::bird(0), 3, EffectKind::Poison(30));
        let heal = SKILLS
            .iter()
            .find(|skill| skill.id == "pig_support_shaman_shaman")
            .copied()
            .unwrap();
        battle.execute_enemy_skill(0, 0, heal);
        assert_eq!(battle.enemies[0].hp, 3100);
        assert!(!battle.enemies[0].effects.is_poisoned());
    }

    #[test]
    fn shaman_dispatch_uses_fractional_health_and_cleanses_before_healing() {
        let mut battle = battle("pig_shaman_shaman");
        battle.enemies[0].hp = 1;
        battle.enemies[0].max_hp = 25;
        battle.enemies[0].base_hp_f32 = 25.4;
        battle.enemies[0].effects.apply(
            "curse",
            Source::bird(0),
            3,
            EffectKind::HealingReduction(100.),
        );
        let original = *SKILLS
            .iter()
            .find(|s| s.id == "pig_support_shaman_shaman")
            .unwrap();
        let skill = SkillDefinition {
            parameters: &[
                ("health_in_percent", 10.),
                ("invoker", 1.),
                ("cleanse_chance", 100.),
            ],
            ..original
        };
        battle.execute_enemy_skill(0, 0, skill);
        assert_eq!(battle.enemies[0].hp, 4);
        assert_eq!(battle.enemies[0].effects.reduce_healing(10.), 10.);
    }

    #[test]
    fn enemy_thorns_react_to_each_bird_hit_and_stop_a_dead_bird() {
        let mut battle = battle("pig_knight_guard_captain_bird1");
        battle.heroes[0].hp = 5;
        battle.enemies[0].effects.apply(
            "thorns",
            Source::pig(0),
            3,
            EffectKind::Retaliation(Retaliation::Fixed { damage: 10 }),
        );
        let before = battle.enemies[0].hp;
        battle.strike(0, 0).unwrap();
        assert_eq!(battle.heroes[0].hp, 0);
        assert_eq!(
            battle.enemies[0].hp,
            before - percent(battle.heroes[0].attack, 115.)
        );
    }

    fn flash_fixture() -> Battle {
        let mut battle = battle("pig_minion_rogue_bird1_1hit");
        battle.enemies[0].hp = 1;
        for health in [55.4, 35.4] {
            let mut ally = battle.enemies[0].clone();
            ally.base_hp_f32 = health;
            ally.max_hp = health as i32;
            battle.enemies.push(ally);
        }
        battle
    }

    fn flash_skill() -> SkillDefinition {
        *SKILLS
            .iter()
            .find(|s| s.id == "pig_support_bomb_curing")
            .unwrap()
    }

    #[test]
    fn healing_flash_variants_preserve_each_recipients_fractional_health() {
        for id in [
            "pig_support_bomb_curing",
            "pig_support_bomb_curing_02",
            "pig_support_bomb_easter_heal",
        ] {
            let mut battle = flash_fixture();
            let skill = *SKILLS.iter().find(|s| s.id == id).unwrap();
            let rng = battle.rng_state;
            battle.execute_enemy_skill(0, 0, skill);
            assert_eq!(battle.enemies[0].hp, 0);
            assert_eq!(battle.enemies[1].hp, 18, "{id}"); // 55.4*30%=16.62 ->17.
            assert_eq!(battle.enemies[2].hp, 12, "{id}"); // 35.4*30%=10.62 ->11.
            assert!(battle.heroes.iter().all(|hero| hero.hp == 10000));
            assert_eq!(battle.rng_state, rng);
        }
    }

    #[test]
    fn healing_flash_rounds_before_curse_and_keeps_negative_effects() {
        let mut battle = flash_fixture();
        battle.enemies[1].effects.apply(
            "curse",
            Source::bird(0),
            3,
            EffectKind::HealingReduction(25.),
        );
        battle.enemies[1]
            .effects
            .apply("poison", Source::bird(0), 3, EffectKind::Poison(2));
        battle.execute_enemy_skill(0, 0, flash_skill());
        assert_eq!(battle.enemies[1].hp, 14); // 16.62 ->17, then12.75 ->13.
        assert_eq!(battle.enemies[1].effects.reduce_healing(100.), 75.);
        assert!(battle.enemies[1].effects.is_poisoned());
    }

    #[test]
    fn zero_healing_flash_resolves_existing_queues_before_caster_disappears() {
        let mut battle = flash_fixture();
        battle.enemies[0].queue_healing(3.5);
        battle.enemies[1].queue_healing(7.5);
        let skill = SkillDefinition {
            parameters: &[("health_in_percent", 0.), ("all", 0.)],
            ..flash_skill()
        };
        battle.execute_enemy_skill(0, 0, skill);
        assert_eq!(battle.enemies[0].hp, 0);
        assert_eq!(battle.enemies[0].summed_heal_per_turn, 0.);
        assert_eq!(battle.enemies[1].hp, 9);
        assert_eq!(battle.enemies[1].summed_heal_per_turn, 0.);
        assert_eq!(battle.enemies[2].hp, 1);
    }

    #[test]
    fn healing_flash_self_damage_arms_undead_revival_like_the_native_service() {
        let mut battle = flash_fixture();
        let undead = *SKILLS
            .iter()
            .find(|skill| skill.id == "pig_passive_undead")
            .unwrap();
        battle.apply_passive_skill(Side::Pigs, 0, undead);
        battle.enemies[0].hp = 50;
        battle.execute_enemy_skill(0, 0, flash_skill());
        // Native38765 resolves CurrentHealth through DealDamageFromCurrentTurn,
        // whose lethal path dispatches OnAllHealthLost (Undead/ReviveOnDeath).
        assert_eq!(battle.enemies[0].hp, 0);
        assert_eq!(battle.enemies[0].ai.undead_revive, Some((2, 100.)));
    }

    #[test]
    fn healing_flash_self_damage_bypasses_attack_pipeline_damage_guards() {
        let mut battle = flash_fixture();
        battle.enemies[0].hp = 50;
        battle.enemies[0].effects.apply(
            "guard",
            Source::bird(0),
            -1,
            EffectKind::IgnoreDamage {
                threshold: 1_000,
                ignore_higher: false,
            },
        );
        battle.execute_enemy_skill(0, 0, flash_skill());
        // ReceiveDamage34649 only evaluates DoNotGetKilledByBird effects on
        // OnReceiveDamageImmediately; IgnoreDamage belongs to the attack
        // pipeline and must not survive self-damage.
        assert_eq!(battle.enemies[0].hp, 0);
    }

    #[test]
    fn healing_flash_self_damage_still_dispatches_heal_on_death() {
        let mut battle = flash_fixture();
        battle.enemies[0].max_hp = 1000;
        battle.enemies[0].base_hp_f32 = 1000.;
        battle.enemies[0].hp = 100;
        battle.enemies[0].effects.apply(
            "reborn",
            Source::pig(0),
            -1,
            EffectKind::HealOnDeath(50.),
        );
        let removed = battle.enemies[0].self_destruct_self_damage();
        // ReviveOnDeath sets CurrentHealth to 1, queues 500-1 and returns the
        // residual hit 1 that DealDamageFromCurrentTurn then subtracts.
        assert_eq!(removed, 1);
        assert_eq!(battle.enemies[0].hp, 499);
    }

    #[test]
    fn attack_and_self_destruct_uses_the_shared_self_damage_pipeline() {
        let mut battle = battle("pig_minion_rogue_bird1_1hit");
        let undead = *SKILLS
            .iter()
            .find(|skill| skill.id == "pig_passive_undead")
            .unwrap();
        battle.apply_passive_skill(Side::Pigs, 0, undead);
        battle.enemies[0].effects.apply(
            "dodge",
            Source::bird(0),
            -1,
            EffectKind::IgnoreDamage {
                threshold: 1_000,
                ignore_higher: false,
            },
        );
        battle.enemies[0].hp = 50;
        battle.enemies[0].max_hp = 1000;
        let skill = *SKILLS
            .iter()
            .find(|skill| skill.id == "pig_attack_bomb_royal")
            .unwrap();
        battle.execute_enemy_skill(0, 0, skill);
        // Native0xee2b41 resolves CurrentHealth through the damage service,
        // which bypasses attack-pipeline guards and dispatches the lethal path.
        assert_eq!(battle.enemies[0].hp, 0);
        assert_eq!(battle.enemies[0].ai.undead_revive, Some((2, 100.)));
    }

    #[test]
    fn healing_flash_does_not_inherit_other_templates_health_bonus_or_cleanse_options() {
        let mut battle = flash_fixture();
        battle.enemies[1].effects.apply(
            "curse",
            Source::bird(0),
            3,
            EffectKind::HealingReduction(25.),
        );
        let skill = SkillDefinition {
            parameters: &[
                ("health_in_percent", 30.),
                ("all", 1.),
                ("invoker", 1.),
                ("first_target", 1.),
                ("additional_percent_on_target", 50.),
                ("cleanse_chance", 100.),
            ],
            ..flash_skill()
        };
        battle.execute_enemy_skill(0, 1, skill);
        assert_eq!(battle.enemies[1].hp, 14);
        assert_eq!(battle.enemies[2].hp, 12);
        assert_eq!(battle.enemies[1].effects.reduce_healing(100.), 75.);
    }

    #[test]
    fn healing_flash_without_all_heals_only_selected_recipient() {
        let mut battle = flash_fixture();
        let skill = SkillDefinition {
            parameters: &[("health_in_percent", 30.)],
            ..flash_skill()
        };
        battle.execute_enemy_skill(0, 1, skill);
        assert_eq!(battle.enemies[0].hp, 0);
        assert_eq!(battle.enemies[1].hp, 18);
        assert_eq!(battle.enemies[2].hp, 1);
    }

    #[test]
    fn healing_flash_preserves_integer_health_override_fallback() {
        let mut battle = flash_fixture();
        battle.enemies[1].max_hp = 100;
        battle.execute_enemy_skill(0, 0, flash_skill());
        assert_eq!(battle.enemies[1].hp, 31);
        assert_eq!(battle.enemies[2].hp, 12);
    }

    #[test]
    fn charged_healing_flash_waits_then_uses_updated_recipient_health() {
        let mut battle = flash_fixture();
        let skill = SKILLS
            .iter()
            .position(|s| s.id == flash_skill().id)
            .unwrap();
        battle.enemies[1].max_hp = 100;
        battle.enemies[0].ai.charge = Some(Charging {
            skill,
            target: 0,
            turns: 2,
        });
        battle.enemy_action(0);
        assert_eq!(battle.enemies[0].hp, 1);
        assert_eq!(battle.enemies[1].hp, 1);
        assert_eq!(battle.enemies[0].ai.charging_turns(), Some(1));
        battle.enemies[1].max_hp = 55;
        battle.enemy_action(0);
        assert_eq!(battle.enemies[0].hp, 0);
        assert_eq!(battle.enemies[1].hp, 18);
        assert_eq!(battle.enemies[0].ai.charging_turns(), None);
    }

    fn charged_heal(id: &str) -> SkillDefinition {
        *SKILLS.iter().find(|skill| skill.id == id).unwrap()
    }

    #[test]
    fn corporal_charged_heals_preserve_fractional_recipient_health() {
        for (id, health, expected_hp) in [
            ("pig_support_minion_corporal", 14.4, 10), // 60%: 8.64 ->9.
            ("pig_support_minion_corporal_boss", 30.4, 18), // 55%:16.72 ->17.
        ] {
            let mut battle = battle("pig_minion_rogue_bird1_1hit");
            battle.enemies[0].hp = 1;
            battle.enemies[0].max_hp = health as i32;
            battle.enemies[0].base_hp_f32 = health;
            let rng = battle.rng_state;
            battle.execute_enemy_skill(0, 0, charged_heal(id));
            assert_eq!(battle.enemies[0].hp, expected_hp, "{id}");
            assert_eq!(battle.rng_state, rng);
        }
    }

    #[test]
    fn chieftain_charged_heal_uses_fractional_invoker_health_for_all_allies() {
        let mut battle = battle("pig_minion_rogue_bird1_1hit");
        battle.enemies[0].hp = 1;
        let mut ally = battle.enemies[0].clone();
        ally.max_hp = 500;
        battle.enemies.push(ally);
        battle.enemies[0].max_hp = 50;
        battle.enemies[0].base_hp_f32 = 50.4;
        battle.execute_enemy_skill(0, 1, charged_heal("pig_support_moustache_chieftain"));
        assert_eq!(battle.enemies[0].hp, 14);
        assert_eq!(battle.enemies[1].hp, 14); // Source50.4*25%, not target500.
    }

    #[test]
    fn charged_heal_normalizes_before_curse_and_does_not_cleanse() {
        let mut battle = battle("pig_minion_rogue_bird1_1hit");
        battle.enemies[0].hp = 1;
        battle.enemies[0].max_hp = 14;
        battle.enemies[0].base_hp_f32 = 14.4;
        battle.enemies[0].effects.apply(
            "curse",
            Source::bird(0),
            3,
            EffectKind::HealingReduction(25.),
        );
        battle.enemies[0]
            .effects
            .apply("poison", Source::bird(0), 3, EffectKind::Poison(2));
        battle.execute_enemy_skill(0, 0, charged_heal("pig_support_minion_corporal"));
        assert_eq!(battle.enemies[0].hp, 8); // 8.64 ->9, then6.75 ->7.
        assert!(battle.enemies[0].effects.is_poisoned());
        assert_eq!(battle.enemies[0].effects.reduce_healing(100.), 75.);
    }

    #[test]
    fn zero_charged_heal_does_not_drain_preexisting_heal_queue() {
        let mut battle = battle("pig_minion_rogue_bird1_1hit");
        battle.enemies[0].hp = 1;
        battle.enemies[0].queue_healing(7.5);
        let skill = SkillDefinition {
            parameters: &[("health_in_percent", 0.)],
            ..charged_heal("pig_support_minion_corporal")
        };
        let rng = battle.rng_state;
        battle.execute_enemy_skill(0, 0, skill);
        assert_eq!(battle.enemies[0].hp, 1);
        assert_eq!(battle.enemies[0].summed_heal_per_turn, 7.5);
        assert_eq!(battle.rng_state, rng);
        assert_eq!(battle.enemies[0].resolve_healing(), 8);
    }

    #[test]
    fn charged_heal_uses_recipient_basis_and_retains_integer_override_fallback() {
        let mut battle = battle("pig_minion_rogue_bird1_1hit");
        let mut ally = battle.enemies[0].clone();
        ally.hp = 1;
        ally.max_hp = 14;
        ally.base_hp_f32 = 14.4;
        battle.enemies.push(ally);
        // No invoker: the source's much larger max health is irrelevant.
        let skill = SkillDefinition {
            parameters: &[("health_in_percent", 60.)],
            ..charged_heal("pig_support_minion_corporal")
        };
        battle.execute_enemy_skill(0, 1, skill);
        assert_eq!(battle.enemies[1].hp, 10);
        battle.enemies[1].hp = 1;
        battle.enemies[1].max_hp = 100;
        battle.execute_enemy_skill(0, 1, skill);
        assert_eq!(battle.enemies[1].hp, 61);
    }

    #[test]
    fn charging_waits_and_uses_invoker_health_at_release() {
        let mut battle = battle("pig_minion_rogue_bird1_1hit");
        battle.enemies[0].hp = 1;
        battle.enemies[0].max_hp = 90;
        battle.enemies[0].base_hp_f32 = 90.4;
        let skill = SKILLS
            .iter()
            .position(|s| s.id == "pig_support_moustache_chieftain")
            .unwrap();
        battle.enemies[0].ai.charge = Some(Charging {
            skill,
            target: 0,
            turns: 2,
        });
        battle.enemy_action(0);
        assert_eq!(battle.enemies[0].hp, 1);
        assert_eq!(battle.enemies[0].ai.charging_turns(), Some(1));
        battle.enemies[0].max_hp = 50;
        battle.enemies[0].base_hp_f32 = 50.4;
        battle.enemy_action(0);
        assert_eq!(battle.enemies[0].hp, 14);
        assert_eq!(battle.enemies[0].ai.charging_turns(), None);
    }

    #[test]
    fn charged_heal_self_selects_source_but_all_takes_precedence() {
        let mut battle = battle("pig_minion_rogue_bird1_1hit");
        battle.enemies[0].hp = 1;
        battle.enemies[0].max_hp = 100;
        let mut ally = battle.enemies[0].clone();
        ally.max_hp = 200;
        battle.enemies.push(ally);
        let original = charged_heal("pig_support_minion_corporal");
        battle.execute_enemy_skill(0, 1, original);
        assert_eq!(battle.enemies[0].hp, 61);
        assert_eq!(battle.enemies[1].hp, 1);
        let all = SkillDefinition {
            parameters: &[("health_in_percent", 10.), ("all", 0.), ("self", 0.)],
            ..original
        };
        battle.execute_enemy_skill(0, 1, all);
        assert_eq!(battle.enemies[0].hp, 71);
        assert_eq!(battle.enemies[1].hp, 21);
    }

    #[test]
    fn raging_storm_leeches_normalized_hit_including_overkill() {
        let mut battle = battle("pig_ghost_shipkobold_boss");
        battle.enemies[0].hp = 100;
        battle.heroes[0].hp = 12;
        battle.enemy_action(0);
        assert_eq!(battle.heroes[0].hp, 0);
        assert_eq!(battle.enemies[0].hp, 120); // Full20-damage hit *100%, not12 HP removed.
    }

    #[test]
    fn charge_retargets_when_its_original_target_dies() {
        let mut battle = battle("pig_brute_brute_bird1");
        battle.enemy_action(0);
        battle.heroes[0].hp = 0;
        for _ in 0..3 {
            battle.enemy_action(0);
        }
        assert_eq!(battle.heroes[1].hp + battle.heroes[2].hp, 19970);
        assert_eq!(battle.enemies[0].ai.charging_turns(), None);
    }
}

#[derive(Clone, Copy, Debug)]
struct Charging {
    skill: usize,
    target: usize,
    turns: u32,
}

impl EnemyAi {
    pub fn charging_turns(&self) -> Option<u32> {
        self.charge.map(|charge| charge.turns)
    }

    pub fn increase_charge_turns(&mut self, turns: u32) -> bool {
        if let Some(charge) = self.charge.as_mut() {
            charge.turns = charge.turns.saturating_add(turns);
            true
        } else {
            false
        }
    }

    pub fn reduce_charge_turns(&mut self, turns: u32) -> bool {
        if let Some(charge) = self.charge.as_mut() {
            charge.turns = charge.turns.saturating_sub(turns);
            true
        } else {
            false
        }
    }
}

impl Battle {
    fn next_enemy_skill(&mut self, enemy: usize) -> Option<usize> {
        let pig = *crate::pig_def(self.enemies[enemy].pig?);
        let ai = &self.enemies[enemy].ai;
        let active = ai
            .combo
            .filter(|&index| ai.next < pig.combos[index].skills.len());
        let combo = if let Some(index) = active {
            index
        } else {
            let total: f32 = pig.combos.iter().map(|combo| combo.weight).sum();
            if total <= 0. {
                self.enemies[enemy].ai.combo = None;
                return pig.skills.first().copied();
            }
            let roll = self.random_index(1 << 24) as f32 / (1 << 24) as f32 * total;
            let mut lower = 0.;
            let mut chosen = 0;
            for (index, combo) in pig.combos.iter().enumerate() {
                if roll >= lower {
                    chosen = index;
                }
                lower += combo.weight;
            }
            self.enemies[enemy].ai.next = 0;
            chosen
        };
        let ai = &mut self.enemies[enemy].ai;
        ai.combo = Some(combo);
        let skill = pig.combos[combo].skills[ai.next];
        ai.next += 1;
        Some(skill)
    }

    fn enemy_target(&mut self, enemy: usize, skill: SkillDefinition) -> Option<usize> {
        let support = skill.target_type == 2;
        let faction = if support { &self.enemies } else { &self.heroes };
        let living: Vec<_> = faction
            .iter()
            .enumerate()
            .filter(|(index, fighter)| {
                fighter.alive() && (!support || skill.target_self || *index != enemy)
            })
            .map(|(index, _)| index)
            .collect();
        if living.is_empty() {
            return None;
        }
        if !support {
            if let Some(target) = self.enemies[enemy]
                .effects
                .taunt_target()
                .filter(|target| living.contains(target))
            {
                return Some(target);
            }
        }
        match skill.targeting {
            1 => living.into_iter().min_by_key(|&i| faction[i].hp),
            3 => living.into_iter().max_by_key(|&i| faction[i].hp),
            11..=15 if !support => living
                .into_iter()
                .find(|&i| faction[i].bird == Some((skill.targeting - 11) as usize)),
            16 if support => Some(enemy),
            _ => Some(living[self.random_index(living.len())]),
        }
    }

    pub(crate) fn enemy_action(&mut self, enemy: usize) {
        let (skill_index, target) = if let Some(mut charge) = self.enemies[enemy].ai.charge.take() {
            if charge.turns > 1 {
                charge.turns -= 1;
                self.enemies[enemy].ai.charge = Some(charge);
                self.say(format!(
                    "{} is charging ({}).",
                    self.enemies[enemy].name, charge.turns
                ));
                return;
            }
            let skill = SKILLS[charge.skill];
            let faction = if skill.target_type == 2 {
                &self.enemies
            } else {
                &self.heroes
            };
            let target = if faction.get(charge.target).is_some_and(Fighter::alive) {
                Some(charge.target)
            } else {
                self.enemy_target(enemy, skill)
            };
            let Some(target) = target else {
                return;
            };
            (charge.skill, target)
        } else {
            let Some(index) = self.next_enemy_skill(enemy) else {
                return;
            };
            let skill = SKILLS[index];
            let Some(target) = self.enemy_target(enemy, skill) else {
                return;
            };
            let turns = skill.parameter("charge", 0.) as u32;
            if turns > 0 {
                self.enemies[enemy].ai.charge = Some(Charging {
                    skill: index,
                    target,
                    turns,
                });
                self.say(format!(
                    "{} charges {} ({}).",
                    self.enemies[enemy].name, skill.name, turns
                ));
                return;
            }
            (index, target)
        };
        let skill = SKILLS[skill_index];
        if skill.template != "DoNothingSkill" {
            self.trace_skill(
                Source::pig(enemy),
                skill_index,
                if skill.target_type == 2 {
                    crate::combat_events::SkillKind::Support
                } else {
                    crate::combat_events::SkillKind::Attack
                },
                Some(if skill.target_type == 2 {
                    Source::pig(target)
                } else {
                    Source::bird(target)
                }),
                skill.has_parameter("all"),
            );
        }
        self.execute_enemy_skill(enemy, target, skill);
        self.check_death_passives();
        self.trace_state();
    }

    pub(crate) fn execute_enemy_skill(
        &mut self,
        enemy: usize,
        target: usize,
        skill: SkillDefinition,
    ) {
        let skill = if skill.template == "ChangeSkillByHealth" {
            let hp_pct = self.enemies[enemy].hp_ratio() * 100.;
            skill
                .parameters
                .iter()
                .find(|(_, threshold)| *threshold <= hp_pct)
                .and_then(|(id, _)| SKILLS.iter().find(|s| s.id == *id).copied())
                .unwrap_or(skill)
        } else {
            skill
        };
        if skill.template == "DoNothingSkill" {
            self.say(format!("{} waits.", self.enemies[enemy].name));
            return;
        }
        if skill.template == "SummonCombatant" {
            self.execute_summon_combatant(enemy, skill);
            self.say(format!("{} uses {}.", self.enemies[enemy].name, skill.name));
            return;
        }
        if skill.template == "RunawaySkill" {
            self.enemies[enemy].hp = 0;
            self.enemies[enemy].death_passives_triggered = true;
            self.enemies[enemy].loot_rewarded = true;
            self.say(format!("{} runs away!", self.enemies[enemy].name));
            return;
        }
        if skill.template == "FocusAttackSkill" {
            let source = Source::pig(enemy);
            for ally in self.enemies.iter_mut().filter(|e| e.alive()) {
                ally.effects.apply(
                    skill.id,
                    source,
                    skill.duration,
                    EffectKind::Taunt(target),
                );
            }
            self.say(format!("{} uses {}.", self.enemies[enemy].name, skill.name));
            return;
        }
        if skill.template == "SuicideSkill" {
            // Native MoveNext0x6b6679 resolves CurrentHealth through
            // DealDamageFromCurrentTurn0x6b6cfb with the same self-damage flags.
            self.enemies[enemy].self_destruct_self_damage();
            self.say(format!("{} self-destructs!", self.enemies[enemy].name));
            return;
        }
        if skill.template == "SelfDestructAndApplyDot" {
            let source = Source::pig(enemy);
            let power = self.enemies[enemy].attack_value();
            let dot_pct = skill.parameter("dot_damage_in_percent", 0.);
            let all = skill.has_parameter("all");
            for i in 0..self.heroes.len() {
                if self.heroes[i].alive() && (all || i == target) {
                    self.apply_target_effect(
                        Source::bird(i),
                        skill.id,
                        source,
                        skill.duration,
                        EffectKind::Poison(percent(power, dot_pct)),
                    );
                }
            }
            // Native MoveNext0x141ace7 uses the shared self-damage call at
            // 0x141b613 after applying the dot.
            self.enemies[enemy].self_destruct_self_damage();
            self.say(format!("{} explodes!", self.enemies[enemy].name));
            return;
        }
        if skill.template == "AttackHailSkill" {
            let hits = skill.parameter("attack_count", 1.).max(1.) as u32;
            let pct = skill.parameter("damage_in_percent", 100.);
            let power = self.enemies[enemy].attack_value();
            for _ in 0..hits {
                let living: Vec<usize> = self
                    .heroes
                    .iter()
                    .enumerate()
                    .filter(|(_, h)| h.alive())
                    .map(|(i, _)| i)
                    .collect();
                if living.is_empty() {
                    break;
                }
                let t = living[self.random_index(living.len())];
                let dmg = percent(power, pct);
                let hit = self.heroes[t].damage_amount(dmg as f32);
                self.heroes[t].receive_normalized_damage(hit);
            }
            self.say(format!("{} uses {}.", self.enemies[enemy].name, skill.name));
            return;
        }
        if skill.target_type == 2 {
            self.enemy_support(enemy, target, skill);
            return;
        }
        if !skill.has_parameter("damage_in_percent") && !skill.has_parameter("nodamage") {
            self.say(format!(
                "{}: {} is not implemented yet.",
                self.enemies[enemy].name, skill.name
            ));
            return;
        }
        let source = Source::pig(enemy);
        let power = self.enemies[enemy].attack_value();
        let mut primary_power = self.enemies[enemy].attack_float_value();
        let per_defeated = self.enemies[enemy].effects.damage_per_defeated_pig();
        if per_defeated != 0. {
            let defeated = self.enemies.iter().filter(|e| !e.alive()).count() as f32;
            primary_power *= (1. + defeated * per_defeated / 100.).max(0.);
        }
        let rage_bonus = self.enemies[enemy].effects.damage_by_rage_bonus(self.rage);
        if rage_bonus != 0. {
            primary_power *= (1. + rage_bonus / 100.).max(0.);
        }
        let source_hp_ratio = self.enemies[enemy].hp_ratio();
        if skill.template == "AttackWithBonusPerPigOfGroup" {
            let bonus = skill.parameter("bonus_damage", 0.);
            let count = if skill.has_parameter("classify_egg") {
                self.enemies
                    .iter()
                    .filter(|e| {
                        e.alive()
                            && e.pig
                                .is_some_and(|p| crate::pig_def(p).id.contains("egg"))
                    })
                    .count() as f32
            } else {
                self.enemies.iter().filter(|e| e.alive()).count() as f32
            };
            primary_power *= (1. + (count * bonus) / 100.).max(0.);
        }
        if skill.template == "SprayAttackSkill" {
            let total = self.execute_spray_attack(source, skill, primary_power);
            self.rage = (self.rage + 8).min(100);
            self.say(format!(
                "{} uses {} for {total} damage.",
                self.enemies[enemy].name, skill.name
            ));
            return;
        }
        let mut collateral_targets = Vec::new();
        let mut primary_damage = 0;
        let mut total = 0;
        for i in 0..self.heroes.len() {
            if i != target && !skill.has_parameter("all") {
                continue;
            }
            let mut normalized_damage = 0;
            if !skill.has_parameter("nodamage") {
                for _ in 0..skill.parameter("attack_count", 1.) as u32 {
                    if !self.heroes[i].alive() || !self.enemies[enemy].alive() {
                        break;
                    }
                    total += self.collateral_before_hit(
                        source,
                        Source::bird(i),
                        skill,
                        &mut collateral_targets,
                    );
                    let mut amount = skill.damage_against(
                        primary_power,
                        source_hp_ratio,
                        &self.heroes[i].effects,
                    );
                    amount *= self.enemies[enemy]
                        .effects
                        .specific_debuff_bonus_multiplier(&self.heroes[i].effects);
                    for (chance, extra_damage) in self.enemies[enemy].effects.crit_chances() {
                        if self.roll_percent(chance) {
                            amount *= 1. + extra_damage / 100.;
                        }
                    }
                    if skill.template == "AttackWithCritChanceSkill"
                        && self.roll_percent(skill.parameter("chance", 0.))
                    {
                        amount *= 1. + skill.parameter("extra_damage_in_percent", 0.) / 100.;
                    }
                    let mut purge_after_hit = false;
                    if skill.template == "BurnBuffsOnAttack"
                        && self.roll_percent(skill.parameter("chance", 0.))
                    {
                        let buffs = self.heroes[i].effects.blessing_count();
                        let bonus = skill.parameter("bonus_damage_in_percent", 0.);
                        if buffs > 0 && bonus > 0. {
                            amount *= 1. + (buffs as f32) * (bonus / 100.);
                            purge_after_hit = skill.parameter("remove_effects", 0.) == 1.;
                        }
                    }
                    let actual_defender = self.resolve_protect_target(Source::bird(i));
                    let target_idx = actual_defender.index;
                    amount *= self.enemies[enemy]
                        .effects
                        .bonus_against_bird_multiplier(self.heroes[target_idx].bird);
                    let mut missed = self.attack_missed(source, actual_defender);
                    if !missed
                        && skill.template == "SimpleAttackWithMissSkill"
                        && skill.has_parameter("miss_chance")
                        && self.roll_percent(skill.parameter("miss_chance", 0.))
                    {
                        missed = true;
                    }
                    let normalized_hit = if missed {
                        0
                    } else {
                        let eff_amount =
                            self.apply_aura_incoming_modifiers(source, actual_defender, amount);
                        self.heroes[target_idx].damage_amount(eff_amount)
                    };
                    if purge_after_hit && !missed {
                        self.heroes[target_idx].purge_effects();
                    }
                    normalized_damage += normalized_hit;
                    let damage = self.heroes[target_idx].receive_normalized_damage(normalized_hit);
                    primary_damage += damage;
                    total += damage;
                    total += self.trigger_volley(actual_defender, damage);
                    total += self.trigger_aoe_curse(actual_defender, damage);
                    let reaction = self.heroes[target_idx].effects.retaliation_damage(damage);
                    self.enemies[enemy].damage(reaction);
                    self.trigger_on_hit_blessings(source, actual_defender);
                    if !missed {
                        self.trigger_attacker_stun_auras(source, actual_defender);
                    }
                    self.healing_attack_hit(source, skill, normalized_hit);
                    self.apply_leech_heal(source, damage);
                    if !missed {
                        self.trigger_leech_blessings_for_health(source, actual_defender);
                    }
                    total += self.collateral_hit(source, actual_defender, skill);
                }
                total += self.secondary_attack_finish(source, Source::bird(i), skill, primary_power);
            }
            if !self.heroes[i].alive() {
                continue;
            }
            let target_bird = Source::bird(i);
            let effect = match skill.template {
                "AttackWithDamageDebuffSkill" => Some((
                    skill.duration,
                    EffectKind::Weakness(skill.parameter("reduction_in_percent", 0.)),
                    skill.parameter("chance", 100.),
                )),
                "AttackWithIncreaseDamageReceived" => Some((
                    skill.duration,
                    EffectKind::Vulnerability(skill.parameter("increase_in_percent", 0.)),
                    skill.parameter("chance", 100.),
                )),
                "AttackAndApplyDotSkill" => Some((
                    skill.duration,
                    EffectKind::Poison(percent(
                        power,
                        skill.parameter("dot_damage_in_percent", 0.),
                    )),
                    skill.parameter("dot_chance", 100.),
                )),
                "AttackAndApplyRageBlockSkill" => Some((
                    skill.duration,
                    EffectKind::RageBlock,
                    skill.parameter("chance", 100.),
                )),
                "AttackAndApplyStealHealingSkill" => Some((
                    skill.duration,
                    EffectKind::StealHealing(skill.parameter("steal_healing_in_percent", 0.)),
                    skill.parameter("chance", 100.),
                )),
                "AttackAndApplyRandomDebuff" => {
                    let kind = match self.random_index(5) {
                        0 => EffectKind::Weakness(25.),
                        1 => EffectKind::Vulnerability(25.),
                        2 => EffectKind::HealingReduction(50.),
                        3 => EffectKind::Poison(percent(power, 35.)),
                        _ => EffectKind::Stun,
                    };
                    Some((skill.duration, kind, 100.))
                }
                "AttackAndDealDamageDelayed" => Some((
                    skill.duration,
                    EffectKind::DelayedDamage {
                        damage: power as f32 * (skill.parameter("damage_delayed", 0.) / 100.),
                        all: skill.parameter("delayed_all", 0.) == 1.,
                    },
                    100.,
                )),
                _ => None,
            };
            if let Some((duration, kind, chance)) = effect {
                if self.roll_percent(chance) {
                    self.apply_target_effect(target_bird, skill.id, source, duration, kind);
                }
            }
            // ApplyWetOnTargets: applies Wet and optionally Vulnerability.
            if skill.template == "ApplyWetOnTargets" {
                self.apply_target_effect(
                    target_bird,
                    skill.id,
                    source,
                    skill.duration,
                    EffectKind::Wet,
                );
                if skill.has_parameter("increase_in_percent") {
                    self.apply_target_effect(
                        target_bird,
                        skill.id,
                        source,
                        skill.duration,
                        EffectKind::Vulnerability(skill.parameter("increase_in_percent", 0.)),
                    );
                }
            }
            if skill.template == "SurpriseAttackSkill" {
                if self.roll_percent(skill.parameter("purge_chance", 0.)) {
                    self.heroes[i].purge_effects();
                }
                if self.heroes[i].alive() && self.roll_percent(skill.parameter("stun_chance", 0.)) {
                    self.apply_target_effect(
                        target_bird,
                        skill.id,
                        source,
                        skill.parameter("stun_duration", 1.) as i32,
                        EffectKind::Stun,
                    );
                }
            }
            // ApplyGooOnTargets: applies Goo (attacker damage reduction).
            if skill.template == "ApplyGooOnTargets" {
                self.apply_target_effect(
                    target_bird,
                    skill.id,
                    source,
                    skill.duration,
                    EffectKind::Goo(skill.parameter("reduce_damage_in_percent", 0.)),
                );
            }
            // AttackAndApplyAoeCurse: spreads damage_spread% of damage taken.
            if skill.template == "AttackAndApplyAoeCurse" {
                self.apply_target_effect(
                    target_bird,
                    skill.id,
                    source,
                    skill.duration,
                    EffectKind::AoeCurse(skill.parameter("damage_spread", 0.)),
                );
            }
            // AttackAndApplyHealOnAttackSkill: curses target so attackers heal.
            if skill.template == "AttackAndApplyHealOnAttackSkill"
                && self.roll_percent(skill.parameter("chance", 100.))
            {
                self.apply_target_effect(
                    target_bird,
                    skill.id,
                    source,
                    skill.duration,
                    EffectKind::HealAttackerOnHit(skill.parameter("health_in_percent", 0.)),
                );
            }
            // AttackAndApplyDotAndHealSkill: applies periodic damage + caster heal.
            if skill.template == "AttackAndApplyDotAndHealSkill"
                && self.roll_percent(skill.parameter("dot_chance", 100.))
            {
                let damage_base = if skill.parameter("use_total_of_damage", 0.) == 1. {
                    Some(normalized_damage as f32)
                } else {
                    None
                };
                self.apply_target_effect(
                    target_bird,
                    skill.id,
                    source,
                    skill.duration,
                    EffectKind::DotAndHeal {
                        damage_base,
                        dot_damage_percent: skill.parameter("dot_damage_in_percent", 0.),
                        dot_heal_percent: skill.parameter("dot_heal_in_percent", 0.),
                    },
                );
            }
            // AttackAndApplyMissChanceSkill: curses target with miss_chance%.
            if skill.template == "AttackAndApplyMissChanceSkill" {
                self.apply_target_effect(
                    target_bird,
                    skill.id,
                    source,
                    skill.duration,
                    EffectKind::MissChance(skill.parameter("miss_chance", 0.)),
                );
            }
            // AttackAndApplyVolleySkill: curses target to take extra damage per hit.
            if skill.template == "AttackAndApplyVolleySkill"
                && self.roll_percent(skill.parameter("chance", 100.))
            {
                self.apply_target_effect(
                    target_bird,
                    skill.id,
                    source,
                    skill.duration,
                    EffectKind::Volley(skill.parameter("volley_in_percent", 0.)),
                );
            }
            // StunCursedSkill: stuns target if it has any active curse.
            if skill.template == "StunCursedSkill"
                && self.heroes[i].effects.has_curse()
                && self.roll_percent(skill.parameter("chance_to_stun_cursed", 0.))
            {
                self.apply_target_effect(
                    target_bird,
                    skill.id,
                    source,
                    skill.parameter("duration", skill.duration as f32) as i32,
                    EffectKind::Stun,
                );
            }
            self.stunning_attack_finish(source, Source::bird(i), skill, normalized_damage);
            self.healing_debuff_attack_finish(source, Source::bird(i), skill, normalized_damage);
            if skill.template == "AttackWithPurgeSkill"
                && self.roll_percent(skill.parameter("purge_chance", 0.))
            {
                self.heroes[i].purge_effects();
            }
        }
        self.collateral_stun_finish(
            source,
            Source::bird(target),
            skill,
            &collateral_targets,
            primary_damage,
        );
        self.rage = (self.rage + 8).min(100);
        if skill.template == "ReduceRageAttackSkill" {
            self.rage = self
                .rage
                .saturating_sub(skill.parameter("ragereduce", 0.) as u32);
        }
        if skill.template == "AttackAndSelfDestruct" {
            // Native MoveNext0xee2237 calls DealDamageFromCurrentTurn twice:
            // the attack target first, then the caster at0xee2b41.
            self.enemies[enemy].self_destruct_self_damage();
        }
        self.say(format!(
            "{} uses {} for {total} damage.",
            self.enemies[enemy].name, skill.name
        ));
    }

    fn enemy_support(&mut self, enemy: usize, target: usize, skill: SkillDefinition) {
        let source = Source::pig(enemy);
        let power = self.enemies[enemy].attack_value();
        let source_health = self.enemies[enemy].max_hp;
        let supported = matches!(
            skill.template,
            "BlockDamageSkill"
                | "ThornSkill"
                | "IncreaseDamageWithEffectsSkill"
                | "IncreaseDamageAndCleanse"
                | "IncreaseDamageDealtAndReceived"
                | "CounterEnemiesBlessing"
                | "BoostHealthAndAttackSkill"
                | "MirrorDebuffsSkill"
                | "ApplyEvadeChanceSkill"
                | "ApplyCritChanceSkill"
                | "HealAndCleanseSkill"
                | "HealAndHotSkill"
                | "HotSkill"
                | "HealChargeSkill"
                | "SelfDestructAndHeal"
                | "ImmuneAndHealSkill"
                | "LeechSkill"
                | "ChanceToProtectAlliesSkill"
                | "OrderAttackSkill"
                | "AddTemporaryHealthBuff"
                | "SacrificeUndeadForHealthSkill"
                | "ApplyEvadeAndSuicideSkill"
                | "CopyAllySkill"
                | "SummonDrone"
        );
        if !supported {
            self.say(format!(
                "{}: {} is not implemented yet.",
                self.enemies[enemy].name, skill.name
            ));
            return;
        }
        if skill.template == "CopyAllySkill" {
            let hp_pct = skill.parameter("percentage_of_hitpoints", 10.);
            let copied_hp = percent(self.enemies[target].max_hp, hp_pct).max(1);
            self.enemies[enemy].max_hp = copied_hp;
            self.enemies[enemy].hp = copied_hp;
            self.say(format!("{} uses {}.", self.enemies[enemy].name, skill.name));
            return;
        }
        if skill.template == "SummonDrone" {
            if let Some(&(table_id, count)) = skill
                .parameters
                .iter()
                .find(|(k, _)| k.starts_with("summon_"))
            {
                self.execute_summon_table_id(enemy, table_id, (count.max(1.)) as usize);
            }
            self.say(format!("{} uses {}.", self.enemies[enemy].name, skill.name));
            return;
        }
        if skill.template == "SacrificeUndeadForHealthSkill" {
            let pct = skill.parameter("health_in_percent", 0.);
            let mut sacrificed = 0usize;
            for i in 0..self.enemies.len() {
                if i != enemy
                    && self.enemies[i].alive()
                    && (self.enemies[i].effects.undead_revive().is_some()
                        || self.enemies[i].pig.is_some_and(|p| {
                            let id = crate::pig_def(p).id;
                            id.contains("zombie") || id.contains("ghost") || id.contains("undead")
                        }))
                {
                    self.enemies[i].hp = 0;
                    sacrificed += 1;
                }
            }
            if sacrificed > 0 {
                self.enemies[enemy].heal_percent(source_health, pct * sacrificed as f32);
            }
            self.say(format!("{} uses {}.", self.enemies[enemy].name, skill.name));
            return;
        }
        if skill.template == "ApplyEvadeAndSuicideSkill" {
            let pct = skill.parameter("percent", 0.);
            let all = skill.has_parameter("all");
            for (i, ally) in self.enemies.iter_mut().enumerate() {
                if ally.alive() && (all || i == target) {
                    ally.effects
                        .apply(skill.id, source, skill.duration, EffectKind::EvadeChance(pct));
                }
            }
            // Native MoveNext0xed0e1a uses the shared self-damage call at
            // 0xed148f after applying the evade blessing.
            self.enemies[enemy].self_destruct_self_damage();
            self.say(format!("{} uses {}.", self.enemies[enemy].name, skill.name));
            return;
        }
        if skill.template == "AddTemporaryHealthBuff" {
            let pct = skill.parameter("health_in_percent", 0.);
            let all = skill.has_parameter("all");
            for (i, ally) in self.enemies.iter_mut().enumerate() {
                if ally.alive() && (all || i == target) {
                    ally.apply_max_health_boost(skill.id, source, skill.duration, pct);
                }
            }
            self.say(format!("{} uses {}.", self.enemies[enemy].name, skill.name));
            return;
        }
        if skill.template == "OrderAttackSkill" {
            let scale = skill.parameter("damage_in_percent", 100.);
            let all = skill.has_parameter("all");
            let all_but_self = skill.has_parameter("all_but_self");
            for i in 0..self.enemies.len() {
                if !self.enemies[i].alive()
                    || (all_but_self && i == enemy)
                    || (!all && !all_but_self && i != target)
                {
                    continue;
                }
                let living_heroes: Vec<usize> = (0..self.heroes.len())
                    .filter(|&h| self.heroes[h].alive())
                    .collect();
                if living_heroes.is_empty() {
                    break;
                }
                let h = living_heroes[self.random_index(living_heroes.len())];
                let raw = self.enemies[i].attack_float_value() * (scale / 100.);
                let hit = self.heroes[h].damage_amount(raw);
                self.heroes[h].receive_normalized_damage(hit);
            }
            self.say(format!("{} uses {}.", self.enemies[enemy].name, skill.name));
            return;
        }
        if skill.template == "ChanceToProtectAlliesSkill" {
            let max_targets = skill.parameter("amount_of_targets", 1.).max(0.) as usize;
            let chance = skill.parameter("chance_to_protect", 0.);
            let mut candidates: Vec<usize> = (0..self.enemies.len())
                .filter(|&i| i != enemy && self.enemies[i].alive())
                .collect();
            for _ in 0..max_targets {
                if candidates.is_empty() {
                    break;
                }
                let pick = self.random_index(candidates.len());
                let ally = candidates.swap_remove(pick);
                self.enemies[ally].effects.apply(
                    skill.id,
                    source,
                    skill.duration,
                    EffectKind::ProtectAlly {
                        protector: source,
                        chance,
                    },
                );
            }
            self.say(format!("{} uses {}.", self.enemies[enemy].name, skill.name));
            return;
        }
        if skill.template == "HealChargeSkill" {
            // Native38510: all takes precedence over self; both are key-presence
            // flags. Keep the existing participation/charge clock for now.
            let all = skill.has_parameter("all");
            let target = if !all && skill.has_parameter("self") {
                enemy
            } else {
                target
            };
            let percentage = skill.parameter("health_in_percent", 0.);
            for i in 0..self.enemies.len() {
                if !self.enemies[i].alive() || (!all && i != target) || percentage == 0. {
                    continue;
                }
                let health = if skill.has_parameter("invoker") {
                    self.enemies[enemy].effective_max_hp()
                } else {
                    self.enemies[i].effective_max_hp()
                };
                self.enemies[i].queue_healing((health * percentage) / 100.);
                self.enemies[i].resolve_healing();
            }
            self.say(format!("{} uses {}.", self.enemies[enemy].name, skill.name));
            return;
        }
        if skill.template == "SelfDestructAndHeal" {
            let all = skill.has_parameter("all");
            let percentage = skill.parameter("health_in_percent", 0.);
            for i in 0..self.enemies.len() {
                if !self.enemies[i].alive() || (!all && i != target) {
                    continue;
                }
                // Native38765 always reads the recipient's ModifiedHealth,
                // queues the float percentage and resolves, even at zero.
                let health = self.enemies[i].effective_max_hp();
                self.enemies[i].queue_healing((health * percentage) / 100.);
                self.enemies[i].resolve_healing();
            }
            // Native38765 queues the caster's CurrentHealth as self-damage,
            // resolves it through DealDamageFromCurrentTurn40965 and then hides
            // the view. Route through the shared lethal-damage tail so Undead
            // arming and OnAllHealthLost/ReviveOnDeath run; the old hp=0 write
            // skipped both.
            self.enemies[enemy].self_destruct_self_damage();
            self.say(format!("{} uses {}.", self.enemies[enemy].name, skill.name));
            return;
        }
        for i in 0..self.enemies.len() {
            if !self.enemies[i].alive() || (i != target && !skill.has_parameter("all")) {
                continue;
            }
            let kind = match skill.template {
                "BlockDamageSkill" => Some(EffectKind::Protection(skill.parameter("percent", 0.))),
                "ThornSkill" => Some(EffectKind::Retaliation(Retaliation::Fixed {
                    damage: percent(
                        power,
                        skill.parameter("enemy_damage_retaliated_percent", 0.),
                    ),
                })),
                "IncreaseDamageWithEffectsSkill" | "IncreaseDamageAndCleanse" => Some(
                    EffectKind::AttackBonus(skill.parameter("damage_increase", 0.)),
                ),
                "IncreaseDamageDealtAndReceived" => {
                    let taken = skill.parameter("damage_taken_increase", 0.);
                    if taken != 0. {
                        self.enemies[i].effects.apply(
                            skill.id,
                            source,
                            skill.duration,
                            EffectKind::BlessingVulnerability(taken),
                        );
                    }
                    Some(EffectKind::AttackBonus(
                        skill.parameter("damage_dealt_increase", 0.),
                    ))
                }
                "CounterEnemiesBlessing" => Some(EffectKind::Counter {
                    chance: skill.parameter("counter", 0.),
                    damage_percent: skill.parameter("damage_in_percent", 0.),
                }),
                "MirrorDebuffsSkill" => {
                    if skill.parameter("cleanse_on_cast", 0.) == 1. {
                        self.enemies[i].effects.cleanse();
                    }
                    Some(EffectKind::MirrorDebuffs {
                        chance: skill.parameter("chance", 100.),
                        immune: skill.parameter("target_immune", 0.) == 1.,
                    })
                }
                "ApplyEvadeChanceSkill" => Some(EffectKind::EvadeChance(
                    skill.parameter("percent", 0.),
                )),
                "ApplyCritChanceSkill" => Some(EffectKind::CritChance {
                    chance: skill.parameter("critchance_in_percent", 0.),
                    extra_damage: skill.parameter("extra_damage", 0.),
                }),
                "ImmuneAndHealSkill" => Some(EffectKind::ImmuneAndHeal(
                    skill.parameter("heal_percent_of_damage", 0.),
                )),
                "LeechSkill" if self.roll_percent(skill.parameter("chance", 100.)) => {
                    Some(EffectKind::Leech(skill.parameter("health_in_percent", 0.)))
                }
                _ => None,
            };
            if let Some(kind) = kind {
                self.enemies[i]
                    .effects
                    .apply(skill.id, source, skill.duration, kind);
            }
            if skill.template == "BoostHealthAndAttackSkill" {
                let dmg = skill.parameter("damage_increase", 0.);
                if dmg != 0. {
                    self.enemies[i].effects.apply(
                        skill.id,
                        source,
                        skill.duration,
                        EffectKind::AttackBonus(dmg),
                    );
                }
                let hp_bonus = skill.parameter("total_health_bonus", 0.);
                if hp_bonus != 0. {
                    self.enemies[i].apply_max_health_boost(
                        skill.id,
                        source,
                        skill.duration,
                        hp_bonus,
                    );
                }
            }
            if skill.template == "HealAndHotSkill" {
                self.heal_and_hot_target(source, Source::pig(i), skill);
            }
            if skill.template == "HotSkill"
                && self.roll_percent(skill.parameter("hot_chance", 100.))
            {
                self.enemies[i].effects.apply(
                    skill.id,
                    source,
                    skill.duration,
                    EffectKind::HealingOverTime {
                        percent: skill.parameter("health_in_percent", 0.),
                        source_health: skill.has_parameter("invoker"),
                    },
                );
            }
            if skill.template == "HealAndCleanseSkill" {
                self.heal_and_cleanse_target(source, Source::pig(i), Source::pig(target), skill);
                continue;
            }
            if (!skill.has_parameter("cleanse_target") || i == target)
                && self.roll_percent(skill.parameter("cleanse_chance", 0.))
            {
                self.enemies[i].effects.cleanse();
            }
        }
        self.say(format!("{} uses {}.", self.enemies[enemy].name, skill.name));
    }
}

#[cfg(test)]
mod healing_curse_tests {
    use super::*;

    #[test]
    fn original_pig_heal_and_hot_skills_heal_their_faction_and_retain_percentages() {
        for id in [
            "pig_support_sonic_eggpawn_giant",
            "pig_support_caster_referee",
        ] {
            let mut battle = leech_battle();
            let mut ally = battle.enemies[0].clone();
            ally.max_hp = 2000;
            battle.enemies.push(ally);
            let other = battle.enemies.len() - 1;
            let skill = *SKILLS.iter().find(|s| s.id == id).unwrap();
            battle.execute_enemy_skill(0, 0, skill);
            assert_eq!(battle.enemies[0].hp, 101);
            assert_eq!(battle.enemies[other].hp, 101);
            assert!(battle.heroes.iter().all(|h| h.hp == 1000));
            battle.enemies[0].max_hp = 1200;
            battle.heal_over_time_turn(Source::pig(other));
            assert_eq!(battle.enemies[other].hp, 161);
        }
    }

    fn leech_battle() -> Battle {
        let profile = crate::Profile {
            unlocked: 3,
            ..Default::default()
        };
        let mut battle = Battle::new(&profile, 3).unwrap();
        battle.enemies[0].max_hp = 1000;
        battle.enemies[0].hp = 1;
        for hero in &mut battle.heroes {
            hero.max_hp = 1000;
            hero.hp = 1000;
        }
        battle
    }

    #[test]
    fn recovering_strike_heals_original_two_hundred_percent_of_overkill_hit() {
        let mut battle = leech_battle();
        battle.enemies[0].attack = 10;
        battle.heroes[0].hp = 1;
        let skill = *SKILLS
            .iter()
            .find(|s| s.id == "pig_attack_knight_royal_guard_boss")
            .unwrap();
        battle.execute_enemy_skill(0, 0, skill);
        assert_eq!(battle.heroes[0].hp, 0);
        assert_eq!(battle.enemies[0].hp, 21); // Ten normalized damage *200%, not one HP removed.
    }

    #[test]
    fn draining_punch_rounds_and_applies_healing_curses_after_each_of_three_hits() {
        let skill = *SKILLS
            .iter()
            .find(|s| s.id == "pig_attack_ninja_black_boss_02")
            .unwrap();
        for (reduction, expected) in [(0., 7), (50., 4), (100., 1)] {
            let mut battle = leech_battle();
            battle.enemies[0].attack = 5;
            if reduction > 0. {
                battle.enemies[0].effects.apply(
                    "curse",
                    Source::bird(0),
                    3,
                    EffectKind::HealingReduction(reduction),
                );
            }
            battle.execute_enemy_skill(0, 0, skill);
            assert_eq!(battle.heroes[0].hp, 985);
            assert_eq!(battle.enemies[0].hp, expected);
        }
    }

    #[test]
    fn black_storm_leeches_each_area_target_including_overkill() {
        let mut battle = leech_battle();
        battle.enemies[0].attack = 10;
        battle.heroes[0].hp = 1;
        let skill = *SKILLS
            .iter()
            .find(|s| s.id == "pig_attack_wizpig_01")
            .unwrap();
        battle.execute_enemy_skill(0, 0, skill);
        assert_eq!(battle.heroes[0].hp, 0);
        assert_eq!(battle.heroes[1].hp, 980);
        assert_eq!(battle.heroes[2].hp, 980);
        assert_eq!(battle.enemies[0].hp, 31); // Three20-damage hits *50%.
    }

    #[test]
    fn drone_attack_heals_weakest_pig_per_hit_using_original_coefficient() {
        let profile = crate::Profile {
            unlocked: 3,
            ..Default::default()
        };
        let mut battle = Battle::new(&profile, 3).unwrap();
        let skill = *SKILLS
            .iter()
            .find(|s| s.id == "pig_attack_drone_snatch_01")
            .unwrap();
        let mut ally = battle.enemies[0].clone();
        ally.hp = 1;
        ally.max_hp = 1000;
        battle.enemies.push(ally);
        let selected = battle.enemies.len() - 1;
        battle.enemies[0].attack = 10;
        for hero in &mut battle.heroes {
            hero.hp = 1000;
            hero.max_hp = 1000;
        }
        battle.heroes[0].hp = 1;
        battle.execute_enemy_skill(0, 0, skill);
        assert_eq!(battle.heroes[0].hp, 0);
        assert_eq!(battle.heroes[1].hp, 1000);
        assert_eq!(battle.enemies[selected].hp, 6); // Ten normalized damage *50%, even on overkill.
    }

    #[test]
    fn shaman_area_attack_curses_survivors_but_skips_shields_and_knockouts() {
        let profile = crate::Profile {
            unlocked: 3,
            ..Default::default()
        };
        let mut battle = Battle::new(&profile, 3).unwrap();
        let skill = *SKILLS
            .iter()
            .find(|s| s.id == "pig_attack_shaman_shaman")
            .unwrap();
        for hero in &mut battle.heroes {
            hero.hp = 1000;
            hero.max_hp = 1000;
        }
        battle.enemies[0].attack = 10;
        battle.heroes[1]
            .effects
            .apply("shield", Source::bird(1), 3, EffectKind::Protection(100.));
        battle.heroes[2].hp = 1;
        let mut control = battle.clone();
        control.random_index(1_000_000); // Only the unshielded surviving target rolls.
        battle.execute_enemy_skill(0, 0, skill);
        assert_eq!(battle.rng_state, control.rng_state);
        assert!(battle.heroes[0].effects.has_curse());
        assert!(!battle.heroes[1].effects.has_curse());
        assert!(!battle.heroes[2].effects.has_curse());
        assert!(battle.heroes[2].knocked_out);
        battle.heroes[0].heal(10);
        assert_eq!(battle.heroes[0].hp, 995);
    }
}
