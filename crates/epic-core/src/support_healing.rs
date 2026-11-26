//! HealAndHotSkill and OnDealDamagePerTurn(4)/DoHeal(8).
//! The existing faction turn clock remains a proxy for native initiative.
use crate::{
    effects::{EffectKind, Side, Source},
    Battle, SkillDefinition,
};

impl Battle {
    pub(crate) fn heal_and_hot_target(
        &mut self,
        source: Source,
        target: Source,
        skill: SkillDefinition,
    ) {
        let source_health = match source.side {
            Side::Birds => self.heroes[source.index].max_hp,
            Side::Pigs => self.enemies[source.index].max_hp,
        };
        // Native m_InvokersHealth initializes to0; presence of invoker sets1.
        // Both take its >=0 source-health branch for the immediate heal.
        let amount = (source_health as f32 * skill.parameter("health_in_percent", 0.)) / 100.;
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
                    .map_or(0, |source| source.max_hp)
                } else {
                    unit.max_hp
                };
                amount += (health as f32 * percent) / 100.;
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
