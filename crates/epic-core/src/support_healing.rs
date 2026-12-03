//! HealAndCleanseSkill, HealAndHotSkill and OnDealDamagePerTurn(4)/DoHeal(8).
//! The existing faction turn clock remains a proxy for native initiative.
use crate::{
    effects::{EffectKind, Side, Source},
    Battle, SkillDefinition,
};

impl Battle {
    /// HealAndCleanseSkill.Heal (38480): queue float health, cleanse, then
    /// HealCurrentTurn. Removing a healing curse must precede normalization.
    pub(crate) fn heal_and_cleanse_target(
        &mut self,
        source: Source,
        target: Source,
        selected: Source,
        skill: SkillDefinition,
    ) -> i32 {
        let percentage = skill.parameter("health_in_percent", 0.);
        if percentage != 0. {
            let basis = if skill.has_parameter("invoker") {
                source
            } else if skill.has_parameter("first_target") {
                selected
            } else {
                target
            };
            let health = match basis.side {
                Side::Birds => self.heroes[basis.index].effective_max_hp(),
                Side::Pigs => self.enemies[basis.index].effective_max_hp(),
            };
            let percentage = percentage
                + if target == selected {
                    skill.parameter("additional_percent_on_target", 0.)
                } else {
                    0.
                };
            let unit = match target.side {
                Side::Birds => &mut self.heroes[target.index],
                Side::Pigs => &mut self.enemies[target.index],
            };
            unit.queue_healing((health * percentage) / 100.);
        }
        if target == selected || !skill.has_parameter("cleanse_target") {
            // Native Random.value is consumed even at 0/100 percent.
            let sample = self.random_index(1_000_000) as f32 / 999_999.;
            if crate::class_actions::inclusive_chance_succeeds(
                skill.parameter("cleanse_chance", 0.),
                sample,
            ) {
                let unit = match target.side {
                    Side::Birds => &mut self.heroes[target.index],
                    Side::Pigs => &mut self.enemies[target.index],
                };
                unit.effects.cleanse();
            }
        }
        let unit = match target.side {
            Side::Birds => &mut self.heroes[target.index],
            Side::Pigs => &mut self.enemies[target.index],
        };
        unit.resolve_healing()
    }

    /// BattleMgr.DoNextStep resolves queued healing before periodic damage
    /// at 0xfa2f10..0xfa2ff4 and 0xfa3f70..0xfa4055. Keep the existing
    /// participation/poison magnitude model; faction expiry order is separate.
    pub(crate) fn periodic_effects_turn(&mut self, target: Source) {
        let unit = match target.side {
            Side::Birds => &self.heroes[target.index],
            Side::Pigs => &self.enemies[target.index],
        };
        if !unit.alive() {
            return;
        }
        self.heal_over_time_turn(target);
        let unit = match target.side {
            Side::Birds => &mut self.heroes[target.index],
            Side::Pigs => &mut self.enemies[target.index],
        };
        let poison_dmg = unit.effects.poison_damage();
        if poison_dmg > 0 {
            unit.receive_normalized_damage(poison_dmg);
        }
        let dot_heals = unit.effects.dot_and_heal_entries();
        for (source, damage_base, dot_damage_percent, dot_heal_percent) in dot_heals {
            let target_alive = match target.side {
                Side::Birds => self.heroes[target.index].alive(),
                Side::Pigs => self.enemies[target.index].alive(),
            };
            if !target_alive {
                break;
            }
            let source_alive = match source.side {
                Side::Birds => self.heroes[source.index].alive(),
                Side::Pigs => self.enemies[source.index].alive(),
            };
            if !source_alive {
                continue;
            }
            let base = damage_base.unwrap_or_else(|| match source.side {
                Side::Birds => self.heroes[source.index].attack_float_value(),
                Side::Pigs => self.enemies[source.index].attack_float_value(),
            });
            if dot_damage_percent > 0. {
                let raw_dmg = (base * dot_damage_percent) / 100.;
                let target_unit = match target.side {
                    Side::Birds => &mut self.heroes[target.index],
                    Side::Pigs => &mut self.enemies[target.index],
                };
                let hit = target_unit.damage_amount(raw_dmg);
                target_unit.receive_normalized_damage(hit);
            }
            if dot_heal_percent > 0. {
                let raw_heal = (base * dot_heal_percent) / 100.;
                let healer = match source.side {
                    Side::Birds => &mut self.heroes[source.index],
                    Side::Pigs => &mut self.enemies[source.index],
                };
                healer.queue_healing(raw_heal);
                let healed = healer.resolve_healing();
                self.forward_heal_links(source, healed);
            }
        }
    }

    pub(crate) fn heal_and_hot_target(
        &mut self,
        source: Source,
        target: Source,
        skill: SkillDefinition,
    ) {
        let source_health = match source.side {
            Side::Birds => self.heroes[source.index].effective_max_hp(),
            Side::Pigs => self.enemies[source.index].effective_max_hp(),
        };
        // Native m_InvokersHealth initializes to0; presence of invoker sets1.
        // Both take its >=0 source-health branch for the immediate heal.
        let amount = (source_health * skill.parameter("health_in_percent", 0.)) / 100.;
        let unit = match target.side {
            Side::Birds => &mut self.heroes[target.index],
            Side::Pigs => &mut self.enemies[target.index],
        };
        unit.queue_healing(amount);
        // Native rolls once per target even at0/100%, with inclusive success.
        // This uses the existing seeded runtime RNG, not Unity RNG parity.
        let sample = self.random_index(1_000_000) as f32 / 999_999.;
        let succeeds = crate::class_actions::inclusive_chance_succeeds(
            skill.parameter("hot_chance", 0.),
            sample,
        );
        let unit = match target.side {
            Side::Birds => &mut self.heroes[target.index],
            Side::Pigs => &mut self.enemies[target.index],
        };
        if succeeds {
            unit.effects.apply(
                skill.id,
                source,
                skill.duration,
                EffectKind::HealingOverTime {
                    percent: skill.parameter("hot_in_percent", 0.),
                    source_health: skill.has_parameter("invoker"),
                },
            );
        }
        unit.resolve_healing();
    }

    pub(crate) fn heal_over_time_turn(&mut self, target: Source) {
        let unit = match target.side {
            Side::Birds => &self.heroes[target.index],
            Side::Pigs => &self.enemies[target.index],
        };
        let mut amount = unit.effects.regeneration() as f32;
        for effect in unit.effects.entries() {
            if let EffectKind::HealingOverTime {
                percent,
                source_health,
            } = effect.kind
            {
                let health = if source_health {
                    match effect.source.side {
                        Side::Birds => self.heroes.get(effect.source.index),
                        Side::Pigs => self.enemies.get(effect.source.index),
                    }
                    .map_or(0., |source| source.effective_max_hp())
                } else {
                    unit.effective_max_hp()
                };
                amount += (health * percent) / 100.;
            }
        }
        let unit = match target.side {
            Side::Birds => &mut self.heroes[target.index],
            Side::Pigs => &mut self.enemies[target.index],
        };
        unit.queue_healing(amount);
        unit.resolve_healing();
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::{Profile, HATS, SKILLS};

    fn battle() -> Battle {
        let mut profile = Profile {
            unlocked: 3,
            ..Default::default()
        };
        profile
            .buy_and_equip(HATS.iter().position(|h| h.id == "skin_bard").unwrap())
            .unwrap();
        let mut battle = Battle::new(&profile, 3).unwrap();
        for hero in &mut battle.heroes {
            hero.hp = 1;
            hero.max_hp = 1000;
        }
        battle
    }

    fn skill() -> SkillDefinition {
        *SKILLS
            .iter()
            .find(|s| s.id == "bird_support_white_bard")
            .unwrap()
    }

    fn cleanse_skill(parameters: &'static [(&'static str, f32)]) -> SkillDefinition {
        SkillDefinition {
            template: "HealAndCleanseSkill",
            parameters,
            ..skill()
        }
    }

    #[test]
    fn cleanse_healing_preserves_all_three_float_health_bases() {
        for (parameters, expected) in [
            (&[("health_in_percent", 5.), ("invoker", 0.)][..], 4),
            (&[("health_in_percent", 5.), ("first_target", 0.)][..], 5),
            (&[("health_in_percent", 5.)][..], 6),
            // Parameter presence matters, and invoker takes precedence.
            (
                &[
                    ("health_in_percent", 5.),
                    ("invoker", 0.),
                    ("first_target", 1.),
                ][..],
                4,
            ),
        ] {
            let mut battle = battle();
            for (index, hp) in [50.4, 70.4, 90.4].into_iter().enumerate() {
                battle.heroes[index].max_hp = hp as i32;
                battle.heroes[index].base_hp_f32 = hp;
            }
            battle.heal_and_cleanse_target(
                Source::bird(0),
                Source::bird(2),
                Source::bird(1),
                cleanse_skill(parameters),
            );
            assert_eq!(battle.heroes[2].hp, expected);
        }
    }

    #[test]
    fn cleanse_removes_healing_curse_before_resolving_queued_heal() {
        for target in [Source::bird(0), Source::pig(0)] {
            let mut battle = battle();
            let unit = match target.side {
                Side::Birds => &mut battle.heroes[target.index],
                Side::Pigs => &mut battle.enemies[target.index],
            };
            unit.hp = 1;
            unit.max_hp = 100;
            unit.effects
                .apply("curse", target, 3, EffectKind::HealingReduction(100.));
            battle.heal_and_cleanse_target(
                target,
                target,
                target,
                cleanse_skill(&[("health_in_percent", 10.), ("cleanse_chance", 100.)]),
            );
            let unit = match target.side {
                Side::Birds => &battle.heroes[target.index],
                Side::Pigs => &battle.enemies[target.index],
            };
            assert_eq!(unit.hp, 11);
            assert_eq!(unit.effects.reduce_healing(10.), 10.);
        }
    }

    #[test]
    fn zero_base_percentage_skips_bonus_but_still_cleanses() {
        let mut battle = battle();
        battle.heroes[0]
            .effects
            .apply("poison", Source::pig(0), 3, EffectKind::Poison(10));
        battle.heal_and_cleanse_target(
            Source::bird(0),
            Source::bird(0),
            Source::bird(0),
            cleanse_skill(&[
                ("health_in_percent", 0.),
                ("additional_percent_on_target", 90.),
                ("cleanse_chance", 100.),
            ]),
        );
        assert_eq!(battle.heroes[0].hp, 1);
        assert!(!battle.heroes[0].effects.is_poisoned());
    }

    #[test]
    fn selected_only_cleanse_skips_rng_and_retains_other_targets_curse() {
        let mut battle = battle();
        battle.heroes[0].effects.apply(
            "curse",
            Source::pig(0),
            3,
            EffectKind::HealingReduction(100.),
        );
        let state = battle.rng_state;
        let skill = cleanse_skill(&[
            ("health_in_percent", 10.),
            ("cleanse_target", 0.),
            ("cleanse_chance", 100.),
            ("additional_percent_on_target", 5.),
        ]);
        battle.heal_and_cleanse_target(Source::bird(2), Source::bird(0), Source::bird(1), skill);
        assert_eq!(battle.rng_state, state);
        assert_eq!(battle.heroes[0].hp, 1);
        battle.heal_and_cleanse_target(Source::bird(2), Source::bird(1), Source::bird(1), skill);
        assert_ne!(battle.rng_state, state);
        assert_eq!(battle.heroes[1].hp, 151);
    }

    #[test]
    fn druid_dispatch_preserves_fractional_invoker_health() {
        let mut profile = Profile {
            unlocked: 3,
            ..Profile::default()
        };
        profile
            .buy_and_equip(HATS.iter().position(|h| h.id == "skin_druid").unwrap())
            .unwrap();
        let mut battle = Battle::new(&profile, 3).unwrap();
        for hero in &mut battle.heroes {
            hero.hp = 1;
            hero.max_hp = 1000;
        }
        battle.heroes[2].max_hp = 25;
        battle.heroes[2].base_hp_f32 = 25.4;
        battle.act(2, crate::Action::Support(0)).unwrap();
        assert_eq!(battle.heroes[0].hp, 7); // 25.4 *22% ->6.
        assert_eq!(battle.heroes[1].hp, 4); // 25.4 *10% ->3, not2.
    }

    #[test]
    fn cleanse_always_consumes_one_roll_for_eligible_targets() {
        for parameters in [
            &[("cleanse_chance", 0.)][..],
            &[("cleanse_chance", 100.)][..],
        ] {
            let mut battle = battle();
            let mut expected = battle.clone();
            expected.random_index(1_000_000);
            battle.heal_and_cleanse_target(
                Source::bird(0),
                Source::bird(0),
                Source::bird(0),
                cleanse_skill(parameters),
            );
            assert_eq!(battle.rng_state, expected.rng_state);
        }
    }

    #[test]
    fn bard_preserves_fractional_source_health_until_heal_normalization() {
        let mut battle = battle();
        battle.heroes[2].base_hp_f32 = 30.4;
        battle.heroes[2].max_hp = 30;
        battle.act(2, crate::Action::Support(0)).unwrap();
        // Native ModifiedHealth30.4 *15%=4.56 ->5, rather than30 *15%=4.
        assert!(battle.heroes.iter().all(|hero| hero.hp == 6));
    }

    #[test]
    fn fractional_hot_source_rounds_before_healing_reduction() {
        let mut battle = battle();
        battle.heroes[2].base_hp_f32 = 50.4;
        battle.heroes[2].max_hp = 50;
        battle.heal_and_hot_target(Source::bird(2), Source::bird(0), skill());
        assert_eq!(battle.heroes[0].hp, 9); // 7.56 ->8 immediate healing.
        battle.heal_over_time_turn(Source::bird(0));
        assert_eq!(battle.heroes[0].hp, 12); // 2.52 ->3, rather than2.5 ->2.
        battle.heroes[0].effects.apply(
            "curse",
            Source::pig(0),
            3,
            EffectKind::HealingReduction(50.),
        );
        battle.heal_over_time_turn(Source::bird(0));
        assert_eq!(battle.heroes[0].hp, 14); // Initial3, then50% gives1.5 ->2.
    }

    #[test]
    fn target_based_hot_uses_fractional_target_health() {
        let mut battle = battle();
        battle.heroes[0].base_hp_f32 = 30.4;
        battle.heroes[0].max_hp = 30;
        battle.heroes[1].base_hp_f32 = 50.4;
        battle.heroes[1].max_hp = 50;
        let skill = SkillDefinition {
            parameters: &[
                ("health_in_percent", 15.),
                ("hot_chance", 100.),
                ("hot_in_percent", 5.),
            ],
            ..skill()
        };
        battle.heal_and_hot_target(Source::bird(0), Source::bird(1), skill);
        assert_eq!(battle.heroes[1].hp, 6);
        battle.heal_over_time_turn(Source::bird(1));
        assert_eq!(battle.heroes[1].hp, 9);
    }

    #[test]
    fn explicit_integer_health_override_still_controls_percentage_heals() {
        let mut battle = battle();
        battle.heroes[2].base_hp_f32 = 50.4;
        battle.heroes[2].max_hp = 100;
        battle.heal_and_hot_target(Source::bird(2), Source::bird(0), skill());
        assert_eq!(battle.heroes[0].hp, 16);
        battle.heal_over_time_turn(Source::bird(0));
        assert_eq!(battle.heroes[0].hp, 21);
    }

    #[test]
    fn pig_support_also_preserves_fractional_source_health() {
        let mut battle = battle();
        let skill = *SKILLS
            .iter()
            .find(|s| s.id == "pig_support_caster_referee")
            .unwrap();
        battle.enemies[0].hp = 1;
        battle.enemies[0].base_hp_f32 = 25.4;
        battle.enemies[0].max_hp = 25;
        battle.heal_and_hot_target(Source::pig(0), Source::pig(0), skill);
        assert_eq!(battle.enemies[0].hp, 4); // 2.54 ->3, rather than2.5 ->2.
        battle.enemies[0].base_hp_f32 = 50.4;
        battle.enemies[0].max_hp = 50;
        battle.heal_over_time_turn(Source::pig(0));
        assert_eq!(battle.enemies[0].hp, 7);
    }

    fn periodic_fixture(battle: &mut Battle, target: Source, hp: i32, heal: f32, poison: i32) {
        let unit = match target.side {
            Side::Birds => &mut battle.heroes[target.index],
            Side::Pigs => &mut battle.enemies[target.index],
        };
        unit.max_hp = 100;
        unit.hp = hp;
        unit.effects.apply(
            "hot",
            target,
            -1,
            EffectKind::HealingOverTime {
                percent: heal,
                source_health: false,
            },
        );
        unit.effects
            .apply("poison", Source::pig(0), -1, EffectKind::Poison(poison));
    }

    #[test]
    fn healing_resolves_before_otherwise_lethal_poison_for_both_factions() {
        for target in [Source::bird(0), Source::pig(0)] {
            let mut battle = battle();
            periodic_fixture(&mut battle, target, 5, 20., 10);
            battle.periodic_effects_turn(target);
            let unit = match target.side {
                Side::Birds => &battle.heroes[target.index],
                Side::Pigs => &battle.enemies[target.index],
            };
            assert_eq!(unit.hp, 15);
            assert!(unit.alive());
        }
    }

    #[test]
    fn periodic_healing_caps_before_poison_instead_of_netting_the_amounts() {
        for target in [Source::bird(0), Source::pig(0)] {
            let mut battle = battle();
            periodic_fixture(&mut battle, target, 90, 50., 30);
            battle.periodic_effects_turn(target);
            let hp = match target.side {
                Side::Birds => battle.heroes[target.index].hp,
                Side::Pigs => battle.enemies[target.index].hp,
            };
            assert_eq!(hp, 70); // 90+50 capped100, then30 damage.
        }
    }

    #[test]
    fn healing_reductions_run_before_periodic_damage_and_dead_targets_stay_excluded() {
        for (reduction, hp) in [(50., 5), (100., 0)] {
            let mut battle = battle();
            periodic_fixture(&mut battle, Source::bird(0), 5, 20., 10);
            battle.heroes[0].effects.apply(
                "curse",
                Source::pig(0),
                -1,
                EffectKind::HealingReduction(reduction),
            );
            battle.periodic_effects_turn(Source::bird(0));
            assert_eq!(battle.heroes[0].hp, hp);
            battle.heroes[0].hp = 0;
            battle.heroes[0].effects.cleanse();
            battle.periodic_effects_turn(Source::bird(0));
            assert_eq!(battle.heroes[0].hp, 0);
        }
    }

    #[test]
    fn live_round_routes_bird_and_pig_periodic_effects_through_healing_first() {
        let mut battle = battle();
        for enemy in &mut battle.enemies {
            enemy.attack = 0;
        }
        periodic_fixture(&mut battle, Source::bird(0), 5, 20., 10);
        periodic_fixture(&mut battle, Source::pig(0), 5, 20., 10);
        battle.enemy_turn();
        assert_eq!(battle.heroes[0].hp, 15);
        assert_eq!(battle.enemies[0].hp, 15);
        assert!(battle.heroes[0].alive() && battle.enemies[0].alive());
    }

    #[test]
    fn bard_live_support_rounds_once_and_draws_for_each_target_at_certain_chance() {
        let mut battle = battle();
        battle.heroes[2].max_hp = 30;
        let mut control = battle.clone();
        for _ in 0..3 {
            control.random_index(1_000_000);
        }
        battle.act(2, crate::Action::Support(0)).unwrap();
        assert!(battle.heroes.iter().all(|h| h.hp == 5)); // 30*15%=4.5 ->4.
        assert_eq!(battle.rng_state, control.rng_state);
        battle.heal_over_time_turn(Source::bird(0));
        assert_eq!(battle.heroes[0].hp, 7); // 30*5%=1.5 ->2.
    }

    #[test]
    fn regeneration_reloads_source_health_even_if_source_is_knocked_out() {
        let mut battle = battle();
        battle.heroes[2].max_hp = 600;
        battle.heal_and_hot_target(Source::bird(2), Source::bird(0), skill());
        assert_eq!(battle.heroes[0].hp, 91);
        battle.heroes[2].hp = 0;
        battle.heroes[2].knocked_out = true;
        battle.heroes[2].max_hp = 800;
        battle.heal_over_time_turn(Source::bird(0));
        assert_eq!(battle.heroes[0].hp, 131);
    }

    #[test]
    fn absent_invoker_uses_source_for_immediate_heal_and_target_for_later_ticks() {
        let mut battle = battle();
        battle.heroes[0].max_hp = 40;
        battle.heroes[1].max_hp = 100;
        let skill = SkillDefinition {
            parameters: &[
                ("health_in_percent", 15.),
                ("hot_chance", 100.),
                ("hot_in_percent", 5.),
            ],
            ..skill()
        };
        battle.heal_and_hot_target(Source::bird(0), Source::bird(1), skill);
        assert_eq!(battle.heroes[1].hp, 7);
        battle.heroes[1].max_hp = 200;
        battle.heal_over_time_turn(Source::bird(1));
        assert_eq!(battle.heroes[1].hp, 17);
    }

    #[test]
    fn regeneration_stacks_raw_fractions_before_healing_reduction_and_rounding() {
        let mut battle = battle();
        battle.heroes[1].max_hp = 30;
        battle.heroes[2].max_hp = 30;
        for source in [Source::bird(1), Source::bird(2)] {
            battle.heroes[0].effects.apply(
                "hot",
                source,
                3,
                EffectKind::HealingOverTime {
                    percent: 5.,
                    source_health: true,
                },
            );
        }
        battle.heal_over_time_turn(Source::bird(0));
        assert_eq!(battle.heroes[0].hp, 4); // 1.5+1.5 ->3, not2+2.
        battle.heroes[0].hp = 1;
        battle.heroes[0].effects.apply(
            "curse",
            Source::pig(0),
            3,
            EffectKind::HealingReduction(50.),
        );
        battle.heal_over_time_turn(Source::bird(0));
        assert_eq!(battle.heroes[0].hp, 3); // 1.5+1.5 ->3, then1.5 ->2.
    }

    #[test]
    fn regeneration_is_a_refreshable_purgeable_blessing_on_the_source_clock() {
        let mut battle = battle();
        for _ in 0..2 {
            battle.heal_and_hot_target(Source::bird(2), Source::bird(0), skill());
        }
        let effects = &mut battle.heroes[0].effects;
        assert_eq!(effects.entries().len(), 1);
        assert!(!effects.has_curse());
        effects.cleanse();
        effects.advance_source_turn(Side::Pigs);
        assert_eq!(effects.entries()[0].turns, 3);
        for _ in 0..3 {
            effects.advance_source_turn(Side::Birds);
        }
        assert!(effects.entries().is_empty());
        battle.heal_and_hot_target(Source::bird(2), Source::bird(0), skill());
        battle.heroes[0].effects.purge();
        assert!(battle.heroes[0].effects.entries().is_empty());
    }

    #[test]
    fn zero_chance_still_draws_once_and_does_not_gate_immediate_healing() {
        let mut battle = battle();
        let skill = SkillDefinition {
            parameters: &[
                ("health_in_percent", 15.),
                ("hot_chance", 0.),
                ("hot_in_percent", 5.),
                ("invoker", 1.),
            ],
            ..skill()
        };
        let mut control = battle.clone();
        let sample = control.random_index(1_000_000) as f32 / 999_999.;
        battle.heal_and_hot_target(Source::bird(2), Source::bird(0), skill);
        assert_eq!(battle.rng_state, control.rng_state);
        assert_eq!(battle.heroes[0].hp, 151);
        assert_eq!(!battle.heroes[0].effects.entries().is_empty(), sample == 0.);
    }
}
