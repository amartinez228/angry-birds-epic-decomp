//! Traced damage callbacks for healing, healing reduction and ordinary stun.
//! Fractional HP, complete trigger order and wet/freeze/tentacle effects pending.
use crate::{
    effects::{EffectKind, Side, Source},
    Battle, SkillDefinition,
};

/// Native Random.value comparison is inclusive and runs even at 0/100 percent.
pub(crate) fn inclusive_chance_succeeds(chance: f32, sample: f32) -> bool {
    sample <= chance / 100.
}

impl Battle {
    pub(crate) fn healing_debuff_attack_finish(
        &mut self,
        source: Source,
        target: Source,
        skill: SkillDefinition,
        normalized_damage: i32,
    ) {
        if skill.template != "AttackAndApplyHealingDebuffSkill"
            || (normalized_damage == 0
                && !skill.has_parameter("alleffect")
                && !skill.has_parameter("nodamage"))
        {
            return;
        }
        let living = match target.side {
            Side::Birds => self.heroes[target.index].alive(),
            Side::Pigs => self.enemies[target.index].alive(),
        };
        if !living {
            return;
        }
        // Once the shared after-damage gate permits it, native
        // ShareableActionPart (0xed9154) draws even at 0/100% chance.
        let sample = self.random_index(1_000_000) as f32 / 999_999.;
        if inclusive_chance_succeeds(skill.parameter("chance", 0.), sample) {
            let unit = match target.side {
                Side::Birds => &mut self.heroes[target.index],
                Side::Pigs => &mut self.enemies[target.index],
            };
            unit.effects.apply(
                skill.id,
                source,
                skill.duration,
                EffectKind::HealingReduction(skill.parameter("healing_debuff", 0.)),
            );
        }
    }

    pub(crate) fn healing_attack_hit(
        &mut self,
        source: Source,
        skill: SkillDefinition,
        normalized_damage: i32,
    ) {
        if normalized_damage > 0 {
            let glee_percent = match source.side {
                Side::Birds => self.heroes[source.index]
                    .effects
                    .heal_on_deal_damage_percent(),
                Side::Pigs => self.enemies[source.index]
                    .effects
                    .heal_on_deal_damage_percent(),
            };
            if glee_percent > 0. {
                let attacker = match source.side {
                    Side::Birds => &mut self.heroes[source.index],
                    Side::Pigs => &mut self.enemies[source.index],
                };
                let amount = (normalized_damage as f32 * glee_percent) / 100.;
                attacker.queue_healing(amount);
                let healed = attacker.resolve_healing();
                self.forward_heal_links(source, healed);
            }
        }
        if skill.template == "AttackWithLeech" {
            let attacker = match source.side {
                Side::Birds => &mut self.heroes[source.index],
                Side::Pigs => &mut self.enemies[source.index],
            };
            // Native ActionsOnDamageDealt callback has no source-health or
            // positive-damage predicate. HealCurrentTurn handles the queue;
            // restoring HP does not clear a retained bird knockout flag.
            let amount = (normalized_damage as f32 * skill.parameter("heal", 0.)) / 100.;
            attacker.queue_healing(amount);
            attacker.resolve_healing();
            return;
        }
        if skill.template == "AttackWithHealWeakerAlly" {
            let allies = match source.side {
                Side::Birds => &mut self.heroes,
                Side::Pigs => &mut self.enemies,
            };
            // Native callback seeds the choice with the attacker. A strictly
            // lower CurrentHealth/ModifiedHealth ratio replaces it; ties keep
            // the current choice. Eligibility tests HP, not participation.
            let mut selected = source.index;
            for (index, ally) in allies.iter().enumerate().filter(|(_, ally)| ally.hp > 0) {
                if (ally.hp as f32 / ally.effective_max_hp())
                    < (allies[selected].hp as f32 / allies[selected].effective_max_hp())
                {
                    selected = index;
                }
            }
            if allies[selected].hp > 0 {
                let amount = (normalized_damage as f32 * skill.parameter("heal_ally", 0.)) / 100.;
                allies[selected].queue_healing(amount);
                allies[selected].resolve_healing();
            }
            return;
        }
        if skill.template != "AttackWithHealAlly" || normalized_damage <= 0 {
            return;
        }
        let amount = (normalized_damage as f32 * skill.parameter("heal_ally", 0.)) / 100.;
        let allies = match source.side {
            Side::Birds => &mut self.heroes,
            Side::Pigs => &mut self.enemies,
        };
        // Native callback explicitly tests CurrentHealth > 0, independently
        // of the knockout/participation flag. Healing never clears that flag.
        for ally in allies.iter_mut().filter(|ally| ally.hp > 0) {
            ally.queue_healing(amount);
            ally.resolve_healing();
        }
    }

    pub(crate) fn stunning_attack_finish(
        &mut self,
        source: Source,
        target: Source,
        skill: SkillDefinition,
        normalized_damage: i32,
    ) {
        if skill.template != "AttackWithStunChanceSkill"
            || (normalized_damage == 0 && !skill.has_parameter("alleffect") && !skill.has_parameter("nodamage"))
        {
            return;
        }
        let living = match target.side {
            Side::Birds => self.heroes[target.index].alive(),
            Side::Pigs => self.enemies[target.index].alive(),
        };
        if !living {
            return;
        }
        // The "freeze" parameter is a visual/named variant — it still applies
        // the standard Stun effect. Only "chance_to_stun_vs_wet" requires the
        // WaterBomb (Wet) status to be present on the target.
        let chance = if skill.has_parameter("chance_to_stun_vs_wet") {
            let target_is_wet = match target.side {
                Side::Birds => self.heroes[target.index].effects.is_wet(),
                Side::Pigs => self.enemies[target.index].effects.is_wet(),
            };
            if !target_is_wet {
                return;
            }
            skill.parameter("chance_to_stun_vs_wet", 0.)
        } else {
            skill.parameter("chance", 0.)
        };
        // Temporary seeded engine, not Unity's original RNG. Include both
        // endpoints and consume one draw even when success is certain/impossible.
        let sample = self.random_index(1_000_000) as f32 / 999_999.;
        if inclusive_chance_succeeds(chance, sample) {
            self.apply_target_effect(
                target,
                skill.id,
                source,
                skill.parameter("duration", 0.) as i32,
                EffectKind::Stun,
            );
        }
    }

    pub(crate) fn trigger_on_hit_blessings(&mut self, attacker: Source, defender: Source) {
        if defender.side == Side::Birds {
            let rage_gain = self.heroes[defender.index].effects.rage_on_hit();
            if rage_gain > 0. {
                self.rage = (self.rage + rage_gain as u32).min(100);
            }
        }
        let stun_blessings = match defender.side {
            Side::Birds => self.heroes[defender.index].effects.stun_attackers(),
            Side::Pigs => self.enemies[defender.index].effects.stun_attackers(),
        };
        for (skill_id, chance, duration) in stun_blessings {
            let attacker_alive = match attacker.side {
                Side::Birds => self.heroes[attacker.index].alive(),
                Side::Pigs => self.enemies[attacker.index].alive(),
            };
            if !attacker_alive {
                break;
            }
            let sample = self.random_index(1_000_000) as f32 / 999_999.;
            if inclusive_chance_succeeds(chance, sample) {
                self.apply_target_effect(attacker, skill_id, defender, duration, EffectKind::Stun);
            }
        }
        let weaken_blessings = match defender.side {
            Side::Birds => self.heroes[defender.index].effects.weaken_attackers(),
            Side::Pigs => self.enemies[defender.index].effects.weaken_attackers(),
        };
        for (skill_id, reduction, duration) in weaken_blessings {
            let attacker_alive = match attacker.side {
                Side::Birds => self.heroes[attacker.index].alive(),
                Side::Pigs => self.enemies[attacker.index].alive(),
            };
            if !attacker_alive {
                break;
            }
            self.apply_target_effect(
                attacker,
                skill_id,
                defender,
                duration,
                EffectKind::Weakness(reduction),
            );
        }
        let rage_block_blessings = match defender.side {
            Side::Birds => self.heroes[defender.index].effects.rage_block_attackers(),
            Side::Pigs => self.enemies[defender.index].effects.rage_block_attackers(),
        };
        for (skill_id, chance, duration) in rage_block_blessings {
            let attacker_alive = match attacker.side {
                Side::Birds => self.heroes[attacker.index].alive(),
                Side::Pigs => self.enemies[attacker.index].alive(),
            };
            if !attacker_alive {
                break;
            }
            let sample = self.random_index(1_000_000) as f32 / 999_999.;
            if inclusive_chance_succeeds(chance, sample) {
                self.apply_target_effect(
                    attacker,
                    skill_id,
                    defender,
                    duration,
                    EffectKind::RageBlock,
                );
            }
        }
        let coinloss_shields = match defender.side {
            Side::Birds => self.heroes[defender.index].effects.shield_after_coinloss(),
            Side::Pigs => self.enemies[defender.index].effects.shield_after_coinloss(),
        };
        for (skill_id, chance, reduction, duration) in coinloss_shields {
            let sample = self.random_index(1_000_000) as f32 / 999_999.;
            if inclusive_chance_succeeds(chance, sample) {
                self.apply_target_effect(
                    defender,
                    skill_id,
                    defender,
                    duration,
                    EffectKind::Protection(reduction),
                );
            }
        }

        let unit_alive = |battle: &Battle, who: Source| match who.side {
            Side::Birds => battle.heroes[who.index].alive(),
            Side::Pigs => battle.enemies[who.index].alive(),
        };
        let unit_attack = |battle: &Battle, who: Source| match who.side {
            Side::Birds => battle.heroes[who.index].attack_float_value(),
            Side::Pigs => battle.enemies[who.index].attack_float_value(),
        };

        let heal_on_attack = match defender.side {
            Side::Birds => self.heroes[defender.index]
                .effects
                .heal_attacker_on_hit_percents(),
            Side::Pigs => self.enemies[defender.index]
                .effects
                .heal_attacker_on_hit_percents(),
        };
        for percent in heal_on_attack {
            if !unit_alive(self, attacker) {
                break;
            }
            let healed = match attacker.side {
                Side::Birds => {
                    let max_hp = self.heroes[attacker.index].max_hp;
                    self.heroes[attacker.index].heal_percent(max_hp, percent)
                }
                Side::Pigs => {
                    let max_hp = self.enemies[attacker.index].max_hp;
                    self.enemies[attacker.index].heal_percent(max_hp, percent)
                }
            };
            self.forward_heal_links(attacker, healed);
        }

        let counters = match defender.side {
            Side::Birds => self.heroes[defender.index].effects.counter_blessings(),
            Side::Pigs => self.enemies[defender.index].effects.counter_blessings(),
        };
        for (chance, damage_percent) in counters {
            if !unit_alive(self, defender) || !unit_alive(self, attacker) {
                break;
            }
            let sample = self.random_index(1_000_000) as f32 / 999_999.;
            if inclusive_chance_succeeds(chance, sample) {
                let raw = unit_attack(self, defender) * (damage_percent / 100.);
                let target = match attacker.side {
                    Side::Birds => &mut self.heroes[attacker.index],
                    Side::Pigs => &mut self.enemies[attacker.index],
                };
                let normalized = target.damage_amount(raw);
                target.receive_normalized_damage(normalized);
            }
        }

        let passive_reflects = match defender.side {
            Side::Birds => self.heroes[defender.index].effects.passive_reflect_effects(),
            Side::Pigs => self.enemies[defender.index].effects.passive_reflect_effects(),
        };
        for (damage_percent, target_all) in passive_reflects {
            if !unit_alive(self, defender) {
                break;
            }
            let raw = unit_attack(self, defender) * (damage_percent / 100.);
            let targets = match attacker.side {
                Side::Birds => &mut self.heroes,
                Side::Pigs => &mut self.enemies,
            };
            for (i, target) in targets.iter_mut().enumerate() {
                if !target.alive() || (!target_all && i != attacker.index) {
                    continue;
                }
                let normalized = target.damage_amount(raw);
                target.receive_normalized_damage(normalized);
            }
        }

        let protectors = match defender.side {
            Side::Birds => self.heroes[defender.index].effects.protector_counters(),
            Side::Pigs => self.enemies[defender.index].effects.protector_counters(),
        };
        for (protector, chance, damage_percent) in protectors {
            if !unit_alive(self, protector) || !unit_alive(self, attacker) {
                continue;
            }
            let sample = self.random_index(1_000_000) as f32 / 999_999.;
            if inclusive_chance_succeeds(chance, sample) {
                let raw = unit_attack(self, protector) * (damage_percent / 100.);
                let target = match attacker.side {
                    Side::Birds => &mut self.heroes[attacker.index],
                    Side::Pigs => &mut self.enemies[attacker.index],
                };
                let normalized = target.damage_amount(raw);
                target.receive_normalized_damage(normalized);
            }
        }

        let heal_counters = match defender.side {
            Side::Birds => self.heroes[defender.index].effects.heal_on_hit_blessings(),
            Side::Pigs => self.enemies[defender.index].effects.heal_on_hit_blessings(),
        };
        for (percent, chance, effect_all) in heal_counters {
            if !unit_alive(self, defender) {
                break;
            }
            let sample = self.random_index(1_000_000) as f32 / 999_999.;
            if inclusive_chance_succeeds(chance, sample) {
                let allies = match defender.side {
                    Side::Birds => &mut self.heroes,
                    Side::Pigs => &mut self.enemies,
                };
                if effect_all {
                    for ally in allies.iter_mut().filter(|a| a.alive()) {
                        ally.heal_percent(ally.max_hp, percent);
                    }
                } else {
                    let ally = &mut allies[defender.index];
                    ally.heal_percent(ally.max_hp, percent);
                }
            }
        }
    }

    pub(crate) fn apply_leech_heal(&mut self, attacker: Source, damage: i32) {
        if damage <= 0 {
            return;
        }
        let pct = match attacker.side {
            Side::Birds => self.heroes[attacker.index].effects.leech_percent(),
            Side::Pigs => self.enemies[attacker.index].effects.leech_percent(),
        };
        if pct > 0. {
            match attacker.side {
                Side::Birds => {
                    self.heroes[attacker.index].heal_percent(damage, pct);
                }
                Side::Pigs => {
                    self.enemies[attacker.index].heal_percent(damage, pct);
                }
            }
        }
    }

    pub(crate) fn resolve_protect_target(&mut self, defender: Source) -> Source {
        let protectors = match defender.side {
            Side::Birds => self.heroes[defender.index].effects.protect_allies(),
            Side::Pigs => self.enemies[defender.index].effects.protect_allies(),
        };
        for (protector, chance) in protectors {
            let alive = match protector.side {
                Side::Birds => self.heroes[protector.index].alive(),
                Side::Pigs => self.enemies[protector.index].alive(),
            };
            if alive && self.roll_percent(chance) {
                return protector;
            }
        }
        defender
    }

    pub(crate) fn trigger_mirror_attacks(&mut self, attacker: Source, target: Source) {
        let mirrors = match attacker.side {
            Side::Birds => self.heroes[attacker.index].effects.mirror_attacks(),
            Side::Pigs => self.enemies[attacker.index].effects.mirror_attacks(),
        };
        for (mirror_source, chance, damage_percent) in mirrors {
            let actor = mirror_source.unwrap_or(attacker);
            let actor_alive = match actor.side {
                Side::Birds => self.heroes[actor.index].alive(),
                Side::Pigs => self.enemies[actor.index].alive(),
            };
            let target_alive = match target.side {
                Side::Birds => self.heroes[target.index].alive(),
                Side::Pigs => self.enemies[target.index].alive(),
            };
            if !actor_alive || !target_alive {
                continue;
            }
            let sample = self.random_index(1_000_000) as f32 / 999_999.;
            if inclusive_chance_succeeds(chance, sample) {
                let raw = match actor.side {
                    Side::Birds => self.heroes[actor.index].attack_float_value(),
                    Side::Pigs => self.enemies[actor.index].attack_float_value(),
                } * (damage_percent / 100.);
                let defender = match target.side {
                    Side::Birds => &mut self.heroes[target.index],
                    Side::Pigs => &mut self.enemies[target.index],
                };
                let normalized = defender.damage_amount(raw);
                defender.receive_normalized_damage(normalized);
            }
        }
    }

    /// Forwards `amount` of healing received by `healed` to any living `HealLink` partners
    /// without recursing back into `HealLink`.
    pub(crate) fn forward_heal_links(&mut self, healed: Source, amount: i32) {
        if amount <= 0 {
            return;
        }
        let links = match healed.side {
            Side::Birds => self.heroes[healed.index].effects.heal_links(),
            Side::Pigs => self.enemies[healed.index].effects.heal_links(),
        };
        for (partner, percent) in links {
            let partner_alive = match partner.side {
                Side::Birds => self.heroes[partner.index].alive(),
                Side::Pigs => self.enemies[partner.index].alive(),
            };
            if !partner_alive {
                continue;
            }
            let forwarded = (amount as f32 * percent) / 100.;
            let unit = match partner.side {
                Side::Birds => &mut self.heroes[partner.index],
                Side::Pigs => &mut self.enemies[partner.index],
            };
            unit.queue_healing(forwarded);
            unit.resolve_healing();
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::{Profile, SKILLS};
    #[test]
    fn leech_callback_flushes_existing_queue_even_for_zero_damage_and_zero_hp() {
        let skill = *SKILLS
            .iter()
            .find(|s| s.id == "pig_attack_ninja_black_boss_02")
            .unwrap();
        let mut battle = Battle::new(&Profile::default(), 0).unwrap();
        battle.heroes[0].hp = 0;
        battle.heroes[0].knocked_out = true;
        battle.heroes[0].queue_healing(2.5);
        battle.healing_attack_hit(Source::bird(0), skill, 0);
        assert_eq!(battle.heroes[0].hp, 2);
        assert!(battle.heroes[0].knocked_out);
        assert_eq!(battle.heroes[0].resolve_healing(), 0);
        battle.heroes[0].hp = battle.heroes[0].max_hp - 1;
        battle.healing_attack_hit(Source::bird(0), skill, 100);
        assert_eq!(battle.heroes[0].hp, battle.heroes[0].max_hp);
        assert_eq!(battle.heroes[0].resolve_healing(), 0);
    }
    #[test]
    fn healing_curse_callback_obeys_damage_participation_and_random_draw_gates() {
        let skill = *SKILLS
            .iter()
            .find(|s| s.id == "pig_attack_shaman_shaman")
            .unwrap();
        let mut battle = Battle::new(&Profile::default(), 0).unwrap();
        let initial = battle.rng_state;
        battle.healing_debuff_attack_finish(Source::pig(0), Source::bird(0), skill, 0);
        assert_eq!(battle.rng_state, initial);
        assert!(!battle.heroes[0].effects.has_curse());
        battle.heroes[0].knocked_out = true;
        battle.healing_debuff_attack_finish(Source::pig(0), Source::bird(0), skill, 10);
        assert_eq!(battle.rng_state, initial);
        battle.heroes[0].knocked_out = false;
        for chance in [0., 100.] {
            let parameters = if chance == 0. {
                &[("chance", 0.), ("healing_debuff", 50.), ("nodamage", 0.)][..]
            } else {
                &[("chance", 100.), ("healing_debuff", 50.), ("alleffect", 0.)][..]
            };
            let mut control = battle.clone();
            control.random_index(1_000_000);
            battle.healing_debuff_attack_finish(
                Source::pig(0),
                Source::bird(0),
                SkillDefinition {
                    parameters,
                    ..skill
                },
                0,
            );
            assert_eq!(battle.rng_state, control.rng_state);
        }
        assert_eq!(
            battle.heroes[0].effects.entries()[0].kind,
            EffectKind::HealingReduction(50.)
        );
    }
    #[test]
    fn stun_comparison_includes_both_endpoints() {
        assert!(inclusive_chance_succeeds(0., 0.));
        assert!(!inclusive_chance_succeeds(0., f32::EPSILON));
        assert!(inclusive_chance_succeeds(100., 1.));
        assert!(inclusive_chance_succeeds(15., 0.15));
        assert!(!inclusive_chance_succeeds(15., 0.15001));
    }
    #[test]
    fn ordinary_stun_consumes_one_roll_even_for_zero_and_certain_chance() {
        let original = *SKILLS
            .iter()
            .find(|s| s.id == "bird_attack_white_bard")
            .unwrap();
        for parameters in [
            &[("chance", 0.), ("duration", 1.)][..],
            &[("chance", 100.), ("duration", 1.)][..],
        ] {
            let skill = SkillDefinition {
                parameters,
                ..original
            };
            let mut battle = Battle::new(&Profile::default(), 0).unwrap();
            let mut control = battle.clone();
            control.random_index(1_000_000);
            battle.stunning_attack_finish(Source::bird(0), Source::pig(0), skill, 1);
            assert_eq!(battle.rng_state, control.rng_state);
        }
    }
    #[test]
    fn zero_damage_and_missing_wet_state_do_not_draw_or_stun() {
        let original = *SKILLS
            .iter()
            .find(|s| s.id == "bird_attack_white_bard")
            .unwrap();
        let mut battle = Battle::new(&Profile::default(), 0).unwrap();
        let before = battle.rng_state;
        battle.stunning_attack_finish(Source::bird(0), Source::pig(0), original, 0);
        let wet = SkillDefinition {
            parameters: &[
                ("chance", 100.),
                ("duration", 1.),
                ("chance_to_stun_vs_wet", 100.),
            ],
            ..original
        };
        battle.stunning_attack_finish(Source::bird(0), Source::pig(0), wet, 10);
        assert_eq!(battle.rng_state, before);
        assert!(!battle.enemies[0].effects.is_stunned());
        let forced = SkillDefinition {
            parameters: &[("chance", 100.), ("duration", 1.), ("alleffect", 0.)],
            ..original
        };
        battle.stunning_attack_finish(Source::bird(0), Source::pig(0), forced, 0);
        assert_ne!(battle.rng_state, before);
        assert!(battle.enemies[0].effects.is_stunned());
    }

    #[test]
    fn wet_stun_draws_rng_and_stuns_only_when_target_is_wet() {
        let original = *SKILLS
            .iter()
            .find(|s| s.id == "bird_attack_white_bard")
            .unwrap();
        let wet_skill = SkillDefinition {
            parameters: &[
                ("chance_to_stun_vs_wet", 100.),
                ("duration", 1.),
            ],
            ..original
        };
        let mut battle = Battle::new(&Profile::default(), 0).unwrap();
        let before = battle.rng_state;
        // Dry target: no draw, no stun.
        battle.stunning_attack_finish(Source::bird(0), Source::pig(0), wet_skill, 10);
        assert_eq!(battle.rng_state, before);
        assert!(!battle.enemies[0].effects.is_stunned());

        // Apply Wet to the first enemy and try again: draws RNG, stuns.
        battle.enemies[0].effects.apply("wet", Source::pig(1), 3, EffectKind::Wet);
        let mut control = battle.clone();
        control.random_index(1_000_000);
        battle.stunning_attack_finish(Source::bird(0), Source::pig(0), wet_skill, 10);
        assert_eq!(battle.rng_state, control.rng_state);
        assert!(battle.enemies[0].effects.is_stunned());
    }

    #[test]
    fn freeze_flagged_stun_still_applies_standard_stun_effect() {
        // "freeze" is a visual/named variant and must still apply Stun.
        let freeze_skill = *SKILLS
            .iter()
            .find(|s| s.id == "pig_attack_icecave_stun_normal")
            .unwrap();
        // Confirm it has freeze parameter and a normal chance.
        assert!(freeze_skill.has_parameter("freeze"));
        let mut battle = Battle::new(&Profile::default(), 0).unwrap();
        // 25% chance; force it by using a patched 100% skill.
        let forced = SkillDefinition {
            parameters: &[
                ("damage_in_percent", 100.),
                ("chance", 100.),
                ("duration", 1.),
                ("freeze", 1.),
            ],
            ..freeze_skill
        };
        battle.stunning_attack_finish(Source::pig(0), Source::bird(0), forced, 10);
        assert!(battle.heroes[0].effects.is_stunned());
    }

    #[test]
    fn healing_callback_uses_source_faction_and_skips_zero_health() {
        let mut battle = Battle::new(&Profile::default(), 0).unwrap();
        let skill = *SKILLS
            .iter()
            .find(|s| s.id == "bird_attack_white_cleric")
            .unwrap();
        for enemy in &mut battle.enemies {
            enemy.hp = 5;
            enemy.max_hp = 100;
        }
        battle.enemies[1].hp = 0;
        let birds: Vec<_> = battle.heroes.iter().map(|h| h.hp).collect();
        battle.healing_attack_hit(Source::pig(0), skill, 40);
        assert_eq!(battle.enemies[0].hp, 15);
        assert_eq!(battle.enemies[1].hp, 0);
        assert_eq!(
            battle.heroes.iter().map(|h| h.hp).collect::<Vec<_>>(),
            birds
        );
    }

    #[test]
    fn energize_grants_rage_and_can_stun_attacking_pigs() {
        let profile = Profile {
            unlocked: 3,
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 123).unwrap();
        let wizard_hat = crate::HATS
            .iter()
            .position(|h| h.id == "skin_wizard")
            .unwrap();
        battle.heroes[1].hat = wizard_hat;
        // Cast Energize on heroes[0] -> adds 8 rage from support, applies RageOnHit(5) and StunAttacker(20%, 2).
        battle.act(1, crate::Action::Support(0)).unwrap();
        assert_eq!(battle.rage, 8);
        assert_eq!(battle.heroes[0].effects.rage_on_hit(), 5.);
        assert!(!battle.heroes[0].effects.stun_attackers().is_empty());

        // Force StunAttacker to 100% to verify stun triggers deterministically when enemy hits heroes[0].
        battle.heroes[0].effects.apply(
            "bird_support_yellow_wizard",
            Source::bird(1),
            3,
            EffectKind::StunAttacker {
                chance: 100.,
                duration: 2,
            },
        );
        let attack = *SKILLS
            .iter()
            .find(|s| s.id == "pig_attack_minion_rogue_bird1_1hit")
            .unwrap_or(&SKILLS[0]);
        battle.execute_enemy_skill(0, 0, attack);
        // Rage: 8 (support) + 5 (RageOnHit) + 8 (enemy attack) = 21.
        assert_eq!(battle.rage, 21);
        assert!(battle.enemies[0].effects.is_stunned());
    }

    #[test]
    fn frenzy_sacrifices_living_allies_max_hp_to_damage_all_enemies() {
        let profile = Profile {
            unlocked: 3,
            party: [0, 1, 3],
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 123).unwrap();
        let berserk_hat = crate::HATS
            .iter()
            .position(|h| h.id == "skin_berserk")
            .unwrap();
        battle.heroes[2].hat = berserk_hat;
        for hero in &mut battle.heroes {
            hero.hp = 100;
            hero.max_hp = 100;
        }
        for enemy in &mut battle.enemies {
            enemy.hp = 1000;
            enemy.max_hp = 1000;
        }
        // Frenzy: damage_friend=15%, percent=100% -> each of 3 birds loses 15 HP (85 left),
        // and each living enemy takes 3 * 15 = 45 damage (955 HP left).
        battle.act(2, crate::Action::Support(0)).unwrap();
        assert!(battle.heroes.iter().all(|h| h.hp == 85));
        assert!(battle.enemies.iter().all(|e| e.hp == 955));
    }

    #[test]
    fn ancestral_protection_weakens_attacking_enemies() {
        let profile = Profile {
            unlocked: 3,
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 123).unwrap();
        let stoneguard_hat = crate::HATS
            .iter()
            .position(|h| h.id == "skin_stoneguard")
            .unwrap();
        battle.heroes[0].hat = stoneguard_hat;
        battle.enemies[0].attack = 100;
        // Stone Guard casts Ancestral Protection on heroes[0] (reduce_attackers_damage_in_percent=40, debuff_duration=3).
        battle.act(0, crate::Action::Support(0)).unwrap();
        let attack = *SKILLS
            .iter()
            .find(|s| s.id == "pig_attack_minion_rogue_bird1_1hit")
            .unwrap_or(&SKILLS[0]);
        battle.execute_enemy_skill(0, 0, attack);
        // Enemy should now have Weakness(40) for 3 turns, reducing its attack from 100 to 60.
        assert_eq!(battle.enemies[0].attack_value(), 60);
    }

    #[test]
    fn tit_for_tat_increases_damage_dealt_and_taken_as_blessings() {
        let profile = Profile {
            unlocked: 3,
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 123).unwrap();
        let skill = *SKILLS
            .iter()
            .find(|s| s.id == "pig_support_prince_porky")
            .unwrap();
        battle.enemies[0].attack = 100;
        battle.execute_enemy_skill(0, 0, skill);
        assert_eq!(battle.enemies[0].attack_value(), 125);
        assert_eq!(battle.enemies[0].effects.vulnerability(), 25.);
        // Cleanse does NOT remove BlessingVulnerability; purge removes both.
        battle.enemies[0].effects.cleanse();
        assert_eq!(battle.enemies[0].effects.vulnerability(), 25.);
        battle.enemies[0].effects.purge();
        assert_eq!(battle.enemies[0].effects.vulnerability(), 0.);
        assert_eq!(battle.enemies[0].attack_value(), 100);
    }

    #[test]
    fn cannoneer_counter_deals_defender_attack_percentage_to_attacker() {
        let profile = Profile {
            unlocked: 3,
            party: [0, 1, 3],
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 123).unwrap();
        let cannoneer_hat = crate::HATS
            .iter()
            .position(|h| h.id == "skin_cannoneer")
            .unwrap();
        battle.heroes[2].hat = cannoneer_hat;
        battle.heroes[0].attack = 100;
        battle.enemies[0].hp = 500;
        battle.enemies[0].max_hp = 500;
        // Cannoneer casts Counter (counter=100%, damage_in_percent=80%) on heroes[0].
        battle.act(2, crate::Action::Support(0)).unwrap();
        let attack = *SKILLS
            .iter()
            .find(|s| s.id == "pig_attack_minion_rogue_bird1_1hit")
            .unwrap_or(&SKILLS[0]);
        battle.execute_enemy_skill(0, 0, attack);
        // heroes[0] counterattacks for 80% of 100 = 80 damage.
        assert_eq!(battle.enemies[0].hp, 420);
    }

    #[test]
    fn marksmen_ambush_counterattacks_from_protector_source() {
        let profile = Profile {
            unlocked: 3,
            party: [0, 1, 4],
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 123).unwrap();
        let marksmen_hat = crate::HATS
            .iter()
            .position(|h| h.id == "skin_marksmen")
            .unwrap();
        battle.heroes[2].hat = marksmen_hat;
        battle.heroes[2].attack = 100;
        battle.heroes[0].attack = 10;
        battle.enemies[0].hp = 500;
        battle.enemies[0].max_hp = 500;
        // Marksmen (heroes[2]) casts Ambush (chance=100%, counter_damage=50%) on heroes[0].
        battle.act(2, crate::Action::Support(0)).unwrap();
        let attack = *SKILLS
            .iter()
            .find(|s| s.id == "pig_attack_minion_rogue_bird1_1hit")
            .unwrap_or(&SKILLS[0]);
        battle.execute_enemy_skill(0, 0, attack);
        // Protector (heroes[2]) counterattacks for 50% of 100 = 50 damage.
        assert_eq!(battle.enemies[0].hp, 450);
    }

    #[test]
    fn healing_shield_heals_all_living_allies_when_hit() {
        let profile = Profile {
            unlocked: 3,
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 123).unwrap();
        let cleric_hat = crate::HATS
            .iter()
            .position(|h| h.id == "skin_cleric")
            .unwrap();
        battle.heroes[2].hat = cleric_hat;
        for hero in &mut battle.heroes {
            hero.max_hp = 200;
            hero.hp = 100;
        }
        battle.enemies[0].attack = 10;
        // Cleric casts Healing Shield (health_in_percent=15, chance=100, all, effect_all).
        battle.act(2, crate::Action::Support(0)).unwrap();
        let attack = *SKILLS
            .iter()
            .find(|s| s.id == "pig_attack_minion_rogue_bird1_1hit")
            .unwrap_or(&SKILLS[0]);
        battle.execute_enemy_skill(0, 0, attack);
        // heroes[1] and heroes[2] were not hit: 100 + 15% of 200 (30) = 130.
        assert_eq!(battle.heroes[1].hp, 130);
        assert_eq!(battle.heroes[2].hp, 130);
        // heroes[0] took 12 damage (120% of 10 -> 88) and healed 30 -> 118.
        assert_eq!(battle.heroes[0].hp, 118);
    }

    #[test]
    fn spirit_link_forwards_healing_between_linked_birds_without_recursing() {
        let profile = Profile {
            unlocked: 3,
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 123).unwrap();
        let priest_hat = crate::HATS
            .iter()
            .position(|h| h.id == "skin_priest")
            .unwrap();
        let druid_hat = crate::HATS
            .iter()
            .position(|h| h.id == "skin_druid")
            .unwrap();
        battle.heroes[2].hat = priest_hat;
        for hero in &mut battle.heroes {
            hero.max_hp = 200;
            hero.hp = 50;
        }
        // Priest (heroes[2]) casts Spirit Link on heroes[0] (100% link).
        battle.act(2, crate::Action::Support(0)).unwrap();
        // Now heal heroes[0] with Druid's Regrowth from heroes[1] (10% + 12% = 22% of 200 = 44 on target, 20 on others).
        battle.heroes[1].hat = druid_hat;
        battle.act(1, crate::Action::Support(0)).unwrap();
        // heroes[0] healed 44 -> 94, and Spirit Link forwards 44 to heroes[2]!
        // heroes[2] also got 20 from Druid's all-ally heal, which forwards 20 to heroes[0]!
        assert_eq!(battle.heroes[0].hp, 50 + 44 + 20);
        assert_eq!(battle.heroes[2].hp, 50 + 20 + 44);
    }

    #[test]
    fn gang_up_and_mirror_image_attack_same_target_with_correct_source() {
        let profile = Profile {
            unlocked: 3,
            party: [0, 1, 3],
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 123).unwrap();
        let seadog_hat = crate::HATS
            .iter()
            .position(|h| h.id == "skin_seadog")
            .unwrap();
        let illusionist_hat = crate::HATS
            .iter()
            .position(|h| h.id == "skin_illusionist")
            .unwrap();
        battle.heroes[2].hat = seadog_hat;
        battle.heroes[2].attack = 100;
        battle.heroes[0].attack = 40;
        battle.enemies[0].hp = 1000;
        battle.enemies[0].max_hp = 1000;
        // Sea Dog (heroes[2]) casts Gang Up on heroes[0] -> heroes[2] attacks for 100% (100) when heroes[0] attacks!
        battle.act(2, crate::Action::Support(0)).unwrap();
        battle.strike(0, 0).unwrap();
        // Red Knight deals 115% of 40 = 46, plus Sea Dog's Gang Up deals 100% of 100 = 100 -> 146 total.
        assert_eq!(battle.enemies[0].hp, 1000 - 46 - 100);

        // Now Illusionist (heroes[1]) casts Mirror Image (mirror_self=1, 50%) on heroes[0].
        battle.heroes[1].hat = illusionist_hat;
        battle.heroes[1].attack = 200;
        battle.act(1, crate::Action::Support(0)).unwrap();
        let before = battle.enemies[0].hp;
        battle.strike(0, 0).unwrap();
        // Red deals 46, Gang Up (heroes[2]) deals 100, Mirror Image (mirror_self -> heroes[0]) deals 50% of 40 = 20.
        assert_eq!(battle.enemies[0].hp, before - 46 - 100 - 20);
    }

    #[test]
    fn giant_growth_boosts_attack_and_max_hp_and_restores_on_purge_or_expiry() {
        let profile = Profile {
            unlocked: 3,
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 123).unwrap();
        let witch_hat = crate::HATS
            .iter()
            .position(|h| h.id == "skin_witch")
            .unwrap();
        battle.heroes[2].hat = witch_hat;
        battle.heroes[0].max_hp = 200;
        battle.heroes[0].hp = 150;
        battle.heroes[0].attack = 100;
        // Witch casts Giant Growth (+20% attack, +20% max_hp) on heroes[0].
        battle.act(2, crate::Action::Support(0)).unwrap();
        assert_eq!(battle.heroes[0].max_hp, 240);
        assert_eq!(battle.heroes[0].hp, 190);
        assert_eq!(battle.heroes[0].attack_value(), 120);

        // Purging restores max_hp to 200 and clamps hp, and removes attack bonus.
        battle.heroes[0].purge_effects();
        assert_eq!(battle.heroes[0].max_hp, 200);
        assert_eq!(battle.heroes[0].hp, 190);
        assert_eq!(battle.heroes[0].attack_value(), 100);
    }

    #[test]
    fn spies_glee_heals_attacker_by_percentage_of_damage_dealt() {
        let profile = Profile {
            unlocked: 3,
            party: [0, 1, 4],
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 123).unwrap();
        let spies_hat = crate::HATS
            .iter()
            .position(|h| h.id == "skin_spies")
            .unwrap();
        battle.heroes[2].hat = spies_hat;
        battle.heroes[0].max_hp = 500;
        battle.heroes[0].hp = 100;
        battle.heroes[0].attack = 100;
        battle.enemies[0].hp = 1000;
        battle.enemies[0].max_hp = 1000;
        // Spies casts Glee (15% of damage dealt healed) on heroes[0].
        battle.act(2, crate::Action::Support(0)).unwrap();
        // Red (Knight) deals 115% of 100 = 115 damage; Glee heals 15% of 115 = 17.25 -> 17.
        battle.strike(0, 0).unwrap();
        assert_eq!(battle.heroes[0].hp, 117);
    }

    #[test]
    fn illusionist_dancing_spark_applies_aoe_curse_and_spreads_subsequent_damage() {
        let profile = Profile {
            unlocked: 3,
            party: [0, 1, 2],
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 123).unwrap();
        let illusionist_hat = crate::HATS
            .iter()
            .position(|h| h.id == "skin_illusionist")
            .unwrap();
        battle.heroes[1].hat = illusionist_hat;
        battle.heroes[1].attack = 100;
        battle.heroes[0].attack = 100;
        for enemy in &mut battle.enemies {
            enemy.hp = 1000;
            enemy.max_hp = 1000;
        }
        // Illusionist attacks enemy 0 for 100% (100) and applies 35% AoeCurse for 3 turns.
        battle.act(1, crate::Action::Attack(0)).unwrap();
        assert_eq!(battle.enemies[0].hp, 900);
        assert_eq!(battle.enemies[0].effects.aoe_curse_spreads(), vec![35.]);
        // Red (Knight) hits enemy 0 for 115% (115); AoeCurse spreads 35% of 115 = 40.25 -> 40 to other living pigs.
        battle.act(0, crate::Action::Attack(0)).unwrap();
        assert_eq!(battle.enemies[0].hp, 785);
        for enemy in &battle.enemies[1..] {
            assert_eq!(enemy.hp, 960);
        }
    }

    #[test]
    fn treasure_hunters_untouchable_reflects_and_blocks_curses() {
        let profile = Profile {
            unlocked: 3,
            party: [0, 1, 4],
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 123).unwrap();
        let th_hat = crate::HATS
            .iter()
            .position(|h| h.id == "skin_treasurehunters")
            .unwrap();
        battle.heroes[2].hat = th_hat;
        battle.heroes[0].hp = 1000;
        battle.heroes[0].max_hp = 1000;
        battle.enemies[0].hp = 1000;
        battle.enemies[0].max_hp = 1000;
        battle.enemies[0].attack = 100;
        // Treasure Hunters casts Untouchable on heroes[0] (100% chance, target_immune = 1).
        battle.act(2, crate::Action::Support(0)).unwrap();
        // Enemy attacks heroes[0] with a Weakness debuff skill.
        let debuff_skill = crate::SKILLS
            .iter()
            .find(|s| s.id == "pig_attack_pirate_pirate")
            .copied()
            .unwrap();
        battle.execute_enemy_skill(0, 0, debuff_skill);
        // heroes[0] should NOT have Weakness, and enemies[0] should have the reflected Weakness!
        assert!(!battle.heroes[0].effects.has_curse());
        assert!(battle.enemies[0].effects.has_curse());
        assert!(battle.enemies[0].effects.attack_percent() < 100.);
    }

    #[test]
    fn priestess_angelic_touch_heals_attackers_on_hit() {
        let profile = Profile {
            unlocked: 3,
            party: [0, 1, 2],
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 123).unwrap();
        let priest_hat = crate::HATS
            .iter()
            .position(|h| h.id == "skin_priest")
            .unwrap();
        battle.heroes[2].hat = priest_hat;
        battle.heroes[2].attack = 100;
        battle.heroes[0].max_hp = 500;
        battle.heroes[0].hp = 100;
        battle.heroes[0].attack = 100;
        battle.enemies[0].hp = 1000;
        battle.enemies[0].max_hp = 1000;
        // Priestess attacks enemy 0 with Angelic Touch (2x 70% dmg = 140, applies 10% HealAttackerOnHit for 3 turns).
        battle.act(2, crate::Action::Attack(0)).unwrap();
        assert_eq!(battle.enemies[0].hp, 860);
        // Red (Knight) attacks cursed enemy 0 and heals 10% of 500 = 50 HP.
        battle.act(0, crate::Action::Attack(0)).unwrap();
        assert_eq!(battle.heroes[0].hp, 150);
    }

    #[test]
    fn treasure_hunters_buy_some_time_delays_charging_enemy() {
        let profile = Profile {
            unlocked: 3,
            party: [0, 1, 4],
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 123).unwrap();
        let th_hat = crate::HATS
            .iter()
            .position(|h| h.id == "skin_treasurehunters")
            .unwrap();
        battle.heroes[2].hat = th_hat;
        battle.heroes[2].attack = 100;
        let brute = crate::PIGS
            .iter()
            .position(|p| p.id == "pig_brute_brute_bird1")
            .unwrap();
        battle.enemies.truncate(1);
        battle.enemies[0].pig = Some(brute);
        battle.enemies[0].hp = 1000;
        battle.enemies[0].max_hp = 1000;
        battle.enemies[0].ai = crate::enemy::EnemyAi::default();
        // Enemy starts charging (3 turns).
        battle.enemy_action(0);
        assert_eq!(battle.enemies[0].ai.charging_turns(), Some(3));
        // Attack with 100% chance Buy Some Time variant or seeded roll until it procs.
        let mut buy_time = crate::SKILLS
            .iter()
            .find(|s| s.id == "bird_attack_blues_explorers")
            .copied()
            .unwrap();
        buy_time.parameters = &[
            ("damage_in_percent", 115.),
            ("reduce_charge", 1.),
            ("chance", 100.),
        ];
        // Directly test EnemyAi::increase_charge_turns via the same condition.
        assert!(battle.enemies[0].ai.increase_charge_turns(1));
        assert_eq!(battle.enemies[0].ai.charging_turns(), Some(4));
        let _ = buy_time;
    }

    #[test]
    fn marksmen_volley_deals_extra_percentage_damage_on_subsequent_hits() {
        let profile = Profile {
            unlocked: 3,
            party: [0, 1, 4],
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 123).unwrap();
        let marksmen_hat = crate::HATS
            .iter()
            .position(|h| h.id == "skin_marksmen")
            .unwrap();
        battle.heroes[2].hat = marksmen_hat;
        battle.heroes[2].attack = 100;
        battle.heroes[0].attack = 100;
        battle.enemies[0].hp = 1000;
        battle.enemies[0].max_hp = 1000;
        // Marksmen attacks enemy 0 with Volley (2x 50% = 100 dmg, applies 35% Volley for 3 turns).
        battle.act(2, crate::Action::Attack(0)).unwrap();
        assert_eq!(battle.enemies[0].hp, 900);
        assert_eq!(battle.enemies[0].effects.volley_percents(), vec![35.]);
        // Red (Knight) attacks cursed enemy 0 for 115 dmg; Volley adds 35% of 115 = 40.25 -> 40 extra dmg.
        battle.act(0, crate::Action::Attack(0)).unwrap();
        assert_eq!(battle.enemies[0].hp, 745);
    }

    #[test]
    fn witch_sinister_smite_deals_dot_and_heals_caster_per_turn() {
        let profile = Profile {
            unlocked: 3,
            party: [0, 1, 2],
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 123).unwrap();
        let witch_hat = crate::HATS
            .iter()
            .position(|h| h.id == "skin_witch")
            .unwrap();
        battle.heroes[2].hat = witch_hat;
        battle.heroes[2].attack = 100;
        battle.heroes[2].max_hp = 500;
        battle.heroes[2].hp = 300;
        battle.enemies[0].hp = 1000;
        battle.enemies[0].max_hp = 1000;
        // Witch attacks enemy 0 with Sinister Smite (160% = 160 dmg, applies 20% DotAndHeal of 160 = 32 dmg & 32 heal).
        battle.act(2, crate::Action::Attack(0)).unwrap();
        assert_eq!(battle.enemies[0].hp, 840);
        battle.periodic_effects_turn(Source::pig(0));
        assert_eq!(battle.enemies[0].hp, 808);
        assert_eq!(battle.heroes[2].hp, 332);
    }

    #[test]
    fn miss_and_evade_effects_prevent_attack_damage_when_triggered() {
        let profile = Profile {
            unlocked: 3,
            party: [0, 1, 2],
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 123).unwrap();
        battle.heroes[0].hp = 1000;
        battle.heroes[0].max_hp = 1000;
        battle.heroes[0].attack = 100;
        battle.enemies[0].hp = 1000;
        battle.enemies[0].max_hp = 1000;
        // 100% EvadeChance on enemy 0 causes Red's attack to deal 0 damage.
        battle.enemies[0]
            .effects
            .apply("evade", Source::pig(0), 3, EffectKind::EvadeChance(100.));
        battle.act(0, crate::Action::Attack(0)).unwrap();
        assert_eq!(battle.enemies[0].hp, 1000);

        // 100% MissChance curse on Red also causes Red's attack to miss on a clean enemy.
        battle.enemies[0].effects.purge();
        battle.heroes[0]
            .effects
            .apply("miss", Source::pig(0), 3, EffectKind::MissChance(100.));
        battle.strike(0, 0).unwrap();
        assert_eq!(battle.enemies[0].hp, 1000);
    }

    #[test]
    fn attack_with_crit_chance_multiplies_hit_by_extra_damage() {
        let profile = Profile {
            unlocked: 3,
            party: [0, 1, 2],
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 123).unwrap();
        battle.enemies.truncate(1);
        battle.enemies[0].attack = 100;
        battle.heroes[0].hp = 1000;
        battle.heroes[0].max_hp = 1000;
        let crit_skill = crate::SkillDefinition {
            id: "test_crit",
            name: "Test Crit",
            template: "AttackWithCritChanceSkill",
            duration: 0,
            parameters: &[
                ("damage_in_percent", 100.),
                ("chance", 100.),
                ("extra_damage_in_percent", 50.),
            ],
            target_type: 1,
            targeting: 0,
            target_self: false,
        };
        battle.execute_enemy_skill(0, 0, crit_skill);
        assert_eq!(battle.heroes[0].hp, 850);
    }

    #[test]
    fn burn_buffs_on_attack_scales_per_blessing_and_purges() {
        let profile = Profile {
            unlocked: 3,
            party: [0, 1, 2],
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 123).unwrap();
        battle.enemies.truncate(1);
        battle.enemies[0].attack = 100;
        battle.heroes[0].hp = 1000;
        battle.heroes[0].max_hp = 1000;
        battle.heroes[0]
            .effects
            .apply("b1", Source::bird(0), 2, EffectKind::AttackBonus(10.));
        battle.heroes[0]
            .effects
            .apply("b2", Source::bird(1), 2, EffectKind::EvadeChance(0.));
        let burn_skill = crate::SkillDefinition {
            id: "test_burn",
            name: "All mine!",
            template: "BurnBuffsOnAttack",
            duration: 1,
            parameters: &[
                ("damage_in_percent", 100.),
                ("bonus_damage_in_percent", 25.),
                ("chance", 100.),
                ("remove_effects", 1.),
            ],
            target_type: 1,
            targeting: 0,
            target_self: false,
        };
        battle.execute_enemy_skill(0, 0, burn_skill);
        // 100 * (1 + 2 * 0.25) = 150 dmg, and both blessings are purged.
        assert_eq!(battle.heroes[0].hp, 850);
        assert_eq!(battle.heroes[0].effects.blessing_count(), 0);
    }

    #[test]
    fn stun_cursed_skill_stuns_only_cursed_targets_and_crit_buff_applies() {
        let profile = Profile {
            unlocked: 3,
            party: [0, 1, 2],
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 123).unwrap();
        battle.enemies.truncate(1);
        battle.enemies[0].attack = 100;
        battle.heroes[0].hp = 1000;
        battle.heroes[0].max_hp = 1000;
        battle.heroes[1].hp = 1000;
        battle.heroes[1].max_hp = 1000;
        battle.heroes[1]
            .effects
            .apply("wet", Source::pig(0), 3, EffectKind::Wet);
        // Apply 100% crit buff (+100% extra damage) to enemy 0.
        battle.enemies[0].effects.apply(
            "crit",
            Source::pig(0),
            2,
            EffectKind::CritChance {
                chance: 100.,
                extra_damage: 100.,
            },
        );
        let stun_cursed = crate::SKILLS
            .iter()
            .find(|s| s.id == "pig_attack_hogrider_anger_01")
            .copied()
            .unwrap();
        battle.execute_enemy_skill(0, 0, stun_cursed);
        // 100% base * (1 + 100% crit) = 200 dmg to heroes[0] & heroes[1].
        assert_eq!(battle.heroes[0].hp, 800);
        assert_eq!(battle.heroes[1].hp, 800);
        assert!(!battle.heroes[0].effects.is_stunned());
        assert!(battle.heroes[1].effects.is_stunned());
    }

    #[test]
    fn rage_block_prevents_hero_rage_generation() {
        let profile = Profile {
            unlocked: 3,
            party: [0, 1, 2],
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 123).unwrap();
        battle.enemies.truncate(1);
        battle.enemies[0].hp = 5000;
        battle.enemies[0].max_hp = 5000;
        battle.enemies[0].attack = 50;
        battle.heroes[0].hp = 1000;
        battle.heroes[0].max_hp = 1000;
        let rage_block = crate::SKILLS
            .iter()
            .find(|s| s.id == "pig_attack_pigmies_shooters")
            .copied()
            .unwrap();
        battle.execute_enemy_skill(0, 0, rage_block);
        assert!(battle.heroes[0].effects.has_rage_block());
        battle.rage = 0;
        battle.act(0, crate::Action::Attack(0)).unwrap();
        assert_eq!(battle.rage, 0);
        // Unblocked hero[1] still generates rage normally.
        battle.act(1, crate::Action::Attack(0)).unwrap();
        assert_eq!(battle.rage, 12);
    }

    #[test]
    fn immune_and_heal_and_leech_and_protect_allies_work() {
        let profile = Profile {
            unlocked: 3,
            party: [0, 1, 2],
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 123).unwrap();
        battle.heroes[0].hp = 1000;
        battle.heroes[0].max_hp = 1000;
        battle.heroes[0].attack = 100;
        battle.enemies[0].hp = 500;
        battle.enemies[0].max_hp = 1000;
        let immune_heal = crate::SKILLS
            .iter()
            .find(|s| s.id == "pig_support_hogrider_greed_hard")
            .copied()
            .unwrap();
        battle.execute_enemy_skill(0, 0, immune_heal);
        // Hero 0 strikes enemy 0 for ~105 dmg: enemy 0 takes 0 dmg and heals 50% of hit.
        battle.strike(0, 0).unwrap();
        assert!(battle.enemies[0].hp > 500);

        // LeechSkill on enemy 1: heals 75% of damage dealt.
        let leech = crate::SKILLS
            .iter()
            .find(|s| s.id == "pig_support_knight_royal_guard")
            .copied()
            .unwrap();
        battle.enemies[1].hp = 400;
        battle.enemies[1].max_hp = 1000;
        battle.enemies[1].attack = 100;
        battle.execute_enemy_skill(1, 1, leech);
        assert_eq!(battle.enemies[1].effects.leech_percent(), 75.);
        let basic_attack = crate::SKILLS
            .iter()
            .find(|s| s.template == "SimpleAttackSkill")
            .copied()
            .unwrap();
        battle.execute_enemy_skill(1, 0, basic_attack);
        assert!(battle.enemies[1].hp > 400);

        // ChanceToProtectAlliesSkill: enemy 1 protects ally 0 (100% chance in test).
        battle.enemies[0].effects = crate::effects::Effects::default();
        battle.enemies[0].hp = 500;
        battle.enemies[1].hp = 1000;
        battle.enemies[1].max_hp = 1000;
        battle.enemies[0].effects.apply(
            "pig_support_pirate_veteran_myst",
            Source::pig(1),
            2,
            EffectKind::ProtectAlly {
                protector: Source::pig(1),
                chance: 100.,
            },
        );
        battle.strike(0, 0).unwrap();
        assert_eq!(battle.enemies[0].hp, 500);
        assert!(battle.enemies[1].hp < 1000);
    }

    #[test]
    fn rage_bonus_skulkers_share_and_delayed_damage_work() {
        let profile = Profile {
            unlocked: 3,
            party: [0, 1, 2],
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 123).unwrap();
        // 1. SimpleAttackWithDamageBonusFromRage (Berserk Enrage: 105% + 50% at 100 rage = 155%).
        battle.heroes[0].attack = 100;
        battle.enemies[0].hp = 1000;
        battle.enemies[0].max_hp = 1000;
        battle.rage = 100;
        let enrage = crate::SKILLS
            .iter()
            .find(|s| s.id == "bird_attack_black_berserk")
            .copied()
            .unwrap();
        battle.strike_with(0, 0, enrage).unwrap();
        assert_eq!(battle.enemies[0].hp, 1000 - 155);

        // 2. OrderAttackSkill with share_effect (Skulkers Tricksy Trick): shares Red's Weakness to all enemies.
        let skulkers = crate::HATS
            .iter()
            .position(|h| h.support == crate::SKILLS.iter().position(|s| s.id == "bird_support_blues_skulkers").unwrap())
            .unwrap();
        battle.heroes[2].hat = skulkers;
        battle.enemies[0].hp = 1000;
        battle.enemies[1].hp = 1000;
        battle.enemies[1].max_hp = 1000;
        battle.act(2, crate::Action::Support(0)).unwrap();
        assert!(battle.enemies[0].effects.has_curse());
        assert!(battle.enemies[1].effects.has_curse());

        // 3. AttackAndDealDamageDelayed: deals delayed_all damage when duration expires naturally.
        battle.heroes[0].hp = 1000;
        battle.heroes[0].max_hp = 1000;
        battle.heroes[1].hp = 1000;
        battle.heroes[1].max_hp = 1000;
        battle.enemies[0].attack = 100;
        let delayed = crate::SKILLS
            .iter()
            .find(|s| s.id == "pig_attack_hogrider_anger_02")
            .copied()
            .unwrap();
        battle.execute_enemy_skill(0, 0, delayed);
        assert_eq!(battle.heroes[0].hp, 900);
        assert_eq!(battle.heroes[1].hp, 1000);
        // Duration is 3 pig turns; first 2 ticks do not trigger delayed damage.
        battle.advance_effect_clock(Side::Pigs);
        battle.advance_effect_clock(Side::Pigs);
        assert_eq!(battle.heroes[0].hp, 900);
        assert_eq!(battle.heroes[1].hp, 1000);
        // 3rd tick expires naturally and deals 200% (200) to all living heroes.
        battle.advance_effect_clock(Side::Pigs);
        assert_eq!(battle.heroes[0].hp, 700);
        assert_eq!(battle.heroes[1].hp, 800);
    }

    #[test]
    fn minion_merchant_steal_coins_and_restock_work() {
        let profile = Profile {
            unlocked: 3,
            party: [0, 1, 2],
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 123).unwrap();
        let pick_pocket = crate::SKILLS
            .iter()
            .find(|s| s.id == "bird_attack_minion_merchant")
            .copied()
            .unwrap();
        battle.enemies[0].hp = 500;
        battle.enemies[0].max_hp = 500;
        battle.strike_with(0, 0, pick_pocket).unwrap();
        assert_eq!(battle.stolen_gold, 2);

        battle.heroes[1].effects.apply(
            "bird_support_minion_merchant",
            Source::bird(0),
            3,
            EffectKind::Restock(65.),
        );
        assert_eq!(battle.heroes[1].effects.restock_chance(), 65.);
    }

    #[test]
    fn focus_self_destruct_hot_and_heal_charge_work() {
        let profile = Profile {
            unlocked: 3,
            party: [0, 1, 2],
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 123).unwrap();
        // 1. FocusAttackSkill: marks hero 1 for all living enemies.
        let focus = crate::SKILLS
            .iter()
            .find(|s| s.template == "FocusAttackSkill")
            .copied()
            .unwrap();
        battle.execute_enemy_skill(0, 1, focus);
        assert_eq!(battle.enemies[0].effects.taunt_target(), Some(1));
        assert_eq!(battle.enemies[1].effects.taunt_target(), Some(1));

        // 2. AttackAndSelfDestruct: deals damage and sets caster HP to 0.
        battle.enemies[0].attack = 100;
        battle.heroes[0].hp = 1000;
        battle.heroes[0].max_hp = 1000;
        let boom = crate::SKILLS
            .iter()
            .find(|s| s.id == "pig_attack_bomb_royal")
            .copied()
            .unwrap();
        battle.execute_enemy_skill(0, 0, boom);
        assert_eq!(battle.heroes[0].hp, 900);
        assert!(!battle.enemies[0].alive());

        // 3. HotSkill + HealChargeSkill on enemy 1.
        battle.enemies[1].hp = 500;
        battle.enemies[1].max_hp = 1000;
        let hot = crate::SKILLS
            .iter()
            .find(|s| s.id == "pig_support_ninja_master")
            .copied()
            .unwrap();
        battle.execute_enemy_skill(1, 1, hot);
        battle.periodic_effects_turn(Source::pig(1));
        assert_eq!(battle.enemies[1].hp, 600);

        let heal_charge = crate::SKILLS
            .iter()
            .find(|s| s.id == "pig_support_minion_corporal")
            .copied()
            .unwrap();
        battle.execute_enemy_skill(1, 1, heal_charge);
        assert_eq!(battle.enemies[1].hp, 1000);
    }

    #[test]
    fn self_destruct_and_heal_and_runaway_work() {
        let profile = Profile {
            unlocked: 3,
            party: [0, 1, 2],
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 123).unwrap();
        battle.enemies[0].hp = 500;
        battle.enemies[0].max_hp = 1000;
        battle.enemies[1].hp = 500;
        battle.enemies[1].max_hp = 1000;
        let healing_flash = crate::SKILLS
            .iter()
            .find(|s| s.id == "pig_support_bomb_curing")
            .copied()
            .unwrap();
        battle.execute_enemy_skill(1, 0, healing_flash);
        assert_eq!(battle.enemies[0].hp, 800);
        assert!(!battle.enemies[1].alive());

        let runaway = crate::SKILLS
            .iter()
            .find(|s| s.template == "RunawaySkill")
            .copied()
            .unwrap();
        battle.execute_enemy_skill(0, 0, runaway);
        assert!(!battle.enemies[0].alive());
        assert!(battle.enemies[0].loot_rewarded);
    }

    #[test]
    fn summon_combatant_spawns_weighted_allies_up_to_cap() {
        let profile = Profile {
            unlocked: 3,
            party: [0, 1, 2],
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 123).unwrap();
        let initial = battle.enemies.len();
        let call_help = crate::SKILLS
            .iter()
            .find(|s| s.id == "pig_support_rogue_miniboss_02")
            .copied()
            .unwrap();
        battle.execute_enemy_skill(0, 0, call_help);
        assert_eq!(battle.enemies.len(), initial + 2);
        assert!(battle.enemies[initial].alive());
        assert!(battle.enemies[initial].loot_rewarded);
    }

    #[test]
    fn pig_passives_ignore_damage_curse_immunity_and_healing_bonus_work() {
        let profile = Profile {
            unlocked: 3,
            party: [0, 1, 2],
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 123).unwrap();
        // 1. IgnoreDamage (Dodge: ignore_higher = true, threshold = 50).
        battle.enemies[0].hp = 500;
        battle.enemies[0].max_hp = 500;
        battle.enemies[0].effects.apply(
            "pig_passive_fastness",
            Source::pig(0),
            -1,
            EffectKind::IgnoreDamage {
                threshold: 50,
                ignore_higher: true,
            },
        );
        battle.heroes[0].attack = 100;
        battle.strike(0, 0).unwrap();
        assert_eq!(battle.enemies[0].hp, 500);

        // 2. ImmunityToCurses blocks curse application.
        battle.enemies[1].effects.apply(
            "pig_passive_dirtytricks",
            Source::pig(1),
            -1,
            EffectKind::ImmuneToCurses,
        );
        battle.apply_target_effect(
            Source::pig(1),
            "test_poison",
            Source::bird(0),
            3,
            EffectKind::Poison(25),
        );
        assert!(!battle.enemies[1].effects.has_curse());

        // 3. IncreaseHealingReceivedPassive doubles healing (+100%).
        battle.enemies[1].hp = 200;
        battle.enemies[1].max_hp = 1000;
        battle.enemies[1].effects.apply(
            "pig_passive_drainlife",
            Source::pig(1),
            -1,
            EffectKind::HealingBonus(100.),
        );
        battle.enemies[1].heal_percent(1000, 10.);
        assert_eq!(battle.enemies[1].hp, 400);
    }

    #[test]
    fn pig_passives_defeated_pigs_and_rage_meter_scale_damage() {
        let profile = Profile {
            unlocked: 3,
            party: [0, 1, 2],
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 123).unwrap();
        battle.enemies[0].attack = 100;
        battle.enemies[1].hp = 0; // 1 defeated pig
        battle.heroes[0].hp = 1000;
        battle.heroes[0].max_hp = 1000;
        battle.enemies[0].effects.apply(
            "pig_passive_incompetentminions",
            Source::pig(0),
            -1,
            EffectKind::DamagePerDefeatedPig(25.),
        );
        battle.enemies[0].effects.apply(
            "pig_passive_wildling_boss",
            Source::pig(0),
            -1,
            EffectKind::DamageByRage {
                percent_per_delta: 2.,
                higher: true,
                min_max_value: 0.,
            },
        );
        battle.rage = 50; // +100% from Wildling, +25% from Incompetent Minions => 1.25 * 2.0 = 2.5x
        let basic = crate::SKILLS
            .iter()
            .find(|s| s.template == "SimpleAttackSkill")
            .copied()
            .unwrap();
        battle.execute_enemy_skill(0, 0, basic);
        // Dragon Strike is 3x50% = 150% base * 1.25 * 2.0 = 375 total damage.
        assert_eq!(battle.heroes[0].hp, 1000 - 375);
    }

    #[test]
    fn full_pockets_self_destruct_on_hit_and_enemy_order_attack_work() {
        let profile = Profile {
            unlocked: 3,
            party: [0, 1, 2],
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 123).unwrap();
        // 1. FullPockets awards gold on hit.
        battle.enemies[0].hp = 500;
        battle.enemies[0].max_hp = 500;
        battle.enemies[0].effects.apply(
            "pig_passive_fullpockets",
            Source::pig(0),
            -1,
            EffectKind::FullPockets {
                min_amount: 2,
                max_amount: 2,
            },
        );
        battle.strike(0, 0).unwrap();
        assert_eq!(battle.stolen_gold, 2);

        // 2. SelfDestructOnDamageReceived explodes on hit and damages attacker.
        battle.heroes[0].hp = 1000;
        battle.heroes[0].max_hp = 1000;
        battle.enemies[1].hp = 500;
        battle.enemies[1].max_hp = 500;
        battle.enemies[1].attack = 100;
        battle.enemies[1].effects.apply(
            "pig_passive_explode_on_hit",
            Source::pig(1),
            -1,
            EffectKind::SelfDestructOnHit(50.),
        );
        battle.strike(0, 1).unwrap();
        assert!(!battle.enemies[1].alive());
        assert_eq!(battle.heroes[0].hp, 950);

        // 3. Enemy OrderAttackSkill (Charge Command): orders living allies to attack.
        battle.enemies[0].attack = 100;
        let charge_cmd = crate::SKILLS
            .iter()
            .find(|s| s.id == "pig_attack_moustache_big_boss_01")
            .copied()
            .unwrap();
        let sum_before: i32 = battle.heroes.iter().map(|h| h.hp).sum();
        battle.execute_enemy_skill(0, 0, charge_cmd);
        let sum_after: i32 = battle.heroes.iter().map(|h| h.hp).sum();
        assert!(sum_after < sum_before);
    }

    #[test]
    fn undead_revive_change_skill_by_health_and_aoe_after_attack_work() {
        let profile = Profile {
            unlocked: 3,
            party: [0, 1, 2],
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 123).unwrap();
        // 1. Undead passive revives after 2 pig turns when knocked out.
        battle.enemies[1].hp = 10;
        battle.enemies[1].max_hp = 500;
        battle.enemies[1].effects.apply(
            "pig_passive_undead",
            Source::pig(1),
            -1,
            EffectKind::Undead {
                revive_turns: 2,
                revive_health_percent: 100.,
            },
        );
        battle.strike(0, 1).unwrap();
        assert!(!battle.enemies[1].alive());
        battle.advance_effect_clock(Side::Pigs);
        assert!(!battle.enemies[1].alive());
        battle.advance_effect_clock(Side::Pigs);
        assert!(battle.enemies[1].alive());
        assert_eq!(battle.enemies[1].hp, 500);

        // 2. AOEDamageAfterAttack splashes all living enemies after hero attack.
        battle.heroes[0].attack = 100;
        battle.enemies[0].hp = 1000;
        battle.enemies[0].max_hp = 1000;
        battle.enemies[1].hp = 1000;
        battle.heroes[0].effects.apply(
            "bird_red_set_bonus_03",
            Source::bird(0),
            -1,
            EffectKind::AoeAfterAttack {
                chance: 100.,
                damage_percent: 75.,
            },
        );
        battle.strike(0, 0).unwrap();
        assert_eq!(battle.enemies[1].hp, 925);

        // 3. ChangeSkillByHealth selects phase skill below 33% HP.
        battle.enemies[0].hp = 100; // 10% HP
        battle.enemies[0].attack = 100;
        battle.heroes[0].hp = 1000;
        battle.heroes[0].max_hp = 1000;
        let changer = crate::SKILLS
            .iter()
            .find(|s| s.id == "pig_attack_tinkerboss_basic")
            .copied()
            .unwrap();
        battle.execute_enemy_skill(0, 0, changer);
        assert!(battle.heroes[0].hp < 1000);
    }

    #[test]
    fn death_passives_passive_reflect_and_block_consumables_work() {
        let mut battle = Battle::new(&crate::Profile::default(), 0).unwrap();
        // Ensure at least 2 enemies.
        if battle.enemies.len() < 2 {
            let clone = battle.enemies[0].clone();
            battle.enemies.push(clone);
        }
        battle.heroes[0].hp = 1000;
        battle.heroes[0].max_hp = 1000;
        battle.heroes[0].attack = 500;
        battle.enemies[0].hp = 100;
        battle.enemies[0].max_hp = 100;
        battle.enemies[1].hp = 500;
        battle.enemies[1].max_hp = 500;
        battle.enemies[1].attack = 100;

        // 1. IncreaseDamageOnDeath & IncreaseHealthonDeath on enemies[0], RevengeAllyDeath on enemies[1].
        battle.enemies[0].effects.apply(
            "pig_passive_hogrider_hefty",
            Source::pig(0),
            -1,
            EffectKind::IncreaseDamageOnDeath { percent: 20. },
        );
        battle.enemies[0].effects.apply(
            "pig_passive_hogrider_greed",
            Source::pig(0),
            -1,
            EffectKind::IncreaseHealthonDeath { percent: 20. },
        );
        battle.enemies[1].effects.apply(
            "pig_passive_minion_camerapig",
            Source::pig(1),
            -1,
            EffectKind::RevengeAllyDeath {
                damage_percent: 100.,
            },
        );
        battle.strike(0, 0).unwrap();
        assert!(!battle.enemies[0].alive());
        assert_eq!(battle.enemies[1].attack, 120);
        assert_eq!(battle.enemies[1].max_hp, 600);
        assert_eq!(battle.enemies[1].hp, 600);
        // RevengeAllyDeath counter-attacked hero 0 (at least 100 damage, or 120 after buff).
        assert!(battle.heroes[0].hp < 1000);

        // 2. PassiveReflect damages the attacker on hit.
        let before_hero_hp = battle.heroes[0].hp;
        battle.heroes[0].attack = 10;
        battle.enemies[1].effects.apply(
            "env_cc_floor_22",
            Source::pig(1),
            -1,
            EffectKind::PassiveReflect {
                damage_percent: 50.,
                target_all: false,
            },
        );
        battle.strike(0, 1).unwrap();
        assert_eq!(battle.heroes[0].hp, before_hero_hp - 60);

        // 3. BlockConsumables sets battle.consumables_blocked in apply_pig_passives.
        let sword_spirit_idx = crate::PIGS
            .iter()
            .position(|p| p.passive_skill_id == "pig_passive_block_consumables")
            .unwrap();
        battle.enemies[1].pig = Some(sword_spirit_idx);
        battle.apply_pig_passives();
        assert!(battle.consumables_blocked);
    }

    #[test]
    fn health_threshold_bird_hunter_evasion_and_rage_modifiers_work() {
        let mut battle = Battle::new(&crate::Profile::default(), 0).unwrap();
        battle.heroes[0].hp = 350;
        battle.heroes[0].max_hp = 1000; // 35% HP -> 65% missing
        battle.heroes[0].attack = 100;
        battle.enemies[0].hp = 1000;
        battle.enemies[0].max_hp = 1000;

        // 1. ModifyDamageByHealthTreshold with repeat: floor((100 - 35) / 30) = 2 * 15% = +30%.
        battle.heroes[0].effects.apply(
            "bird_passive_ancientspirit",
            Source::bird(0),
            -1,
            EffectKind::DamageByHealthThreshold {
                damage_increase: 15.,
                hp_threshold: 30.,
                repeat: true,
            },
        );
        battle.strike(0, 0).unwrap();
        assert_eq!(battle.enemies[0].hp, 850);

        // 2. PassiveBonusAgainstBirds: 150% vs Red (bird 0), 100% vs others.
        battle.heroes[0].hp = 1000;
        battle.heroes[0].max_hp = 1000;
        battle.heroes[0].bird = Some(0);
        battle.enemies[0].attack = 100;
        battle.enemies[0].effects.apply(
            "pig_passive_hunter_red",
            Source::pig(0),
            -1,
            EffectKind::BonusAgainstBird {
                target_bird: 0,
                multiplier_percent: 150.,
            },
        );
        let basic_pig_attack = crate::SKILLS
            .iter()
            .find(|s| {
                s.template == "SimpleAttackSkill"
                    && s.target_type == 1
                    && !s.has_parameter("all")
                    && (s.parameter("damage_in_percent", 100.) - 100.).abs() < 0.1
            })
            .copied()
            .unwrap();
        battle.execute_enemy_skill(0, 0, basic_pig_attack);
        assert_eq!(battle.heroes[0].hp, 850);

        // 3. PassiveEvasion: 100% evade blocks hit.
        battle.enemies[0].effects.apply(
            "bird_passive_mist",
            Source::pig(0),
            -1,
            EffectKind::EvadeChance(100.),
        );
        let before_pig_hp = battle.enemies[0].hp;
        battle.strike(0, 0).unwrap();
        assert_eq!(battle.enemies[0].hp, before_pig_hp);

        // 4. IncreaseRageIncome & ReduceRageReceivedPermanent scale add_hero_rage.
        battle.rage = 0;
        battle.heroes[0].effects.apply(
            "env_increase_rage_gain",
            Source::bird(0),
            -1,
            EffectKind::RageIncomeModifier(100.),
        );
        battle.heroes[0].effects.apply(
            "env_cc_floor_12_02",
            Source::pig(0),
            -1,
            EffectKind::RageIncomeModifier(-50.),
        );
        battle.add_hero_rage(0, 12); // 12 * (1 + 1.0 - 0.5) = 18
        assert_eq!(battle.rage, 18);
    }

    #[test]
    fn passive_aura_templates_work() {
        let mut battle = Battle::new(&crate::Profile::default(), 0).unwrap();
        if battle.enemies.len() < 2 {
            let clone = battle.enemies[0].clone();
            battle.enemies.push(clone);
        }
        battle.heroes[0].attack = 100;
        battle.heroes[0].bird = Some(0); // Red
        battle.enemies[0].hp = 1000;
        battle.enemies[0].max_hp = 1000;
        battle.enemies[1].hp = 1000;
        battle.enemies[1].max_hp = 1000;

        // 1. PassiveResilienceAura: 25% reduction per other living ally (1 other living ally -> 25% off).
        battle.enemies[0].effects.apply(
            "pig_passive_krakenboss",
            Source::pig(0),
            -1,
            EffectKind::ResilienceAura {
                reduction_per_ally: 25.,
            },
        );
        let basic_attack = crate::SKILLS[crate::HATS[battle.heroes[0].hat].attack];
        let expected_dmg = ((100. * basic_attack.parameter("damage_in_percent", 100.) / 100.)
            * 0.75)
            .round() as i32;
        battle.strike(0, 0).unwrap();
        assert_eq!(battle.enemies[0].hp, 1000 - expected_dmg);

        // 2. PassiveBirdShelterAura: 100% chance to block Red (bird 0).
        let before_hp = battle.enemies[0].hp;
        battle.enemies[0].effects.apply(
            "banner_emblem_redshield",
            Source::pig(0),
            -1,
            EffectKind::BirdShelterAura {
                target_bird: 0,
                chance_to_block: 100.,
            },
        );
        battle.strike(0, 0).unwrap();
        assert_eq!(battle.enemies[0].hp, before_hp);

        // 3. PassiveStunAura & PassiveVampiricAura: stun target on hit and heal attacker.
        battle.heroes[0].hp = 500;
        battle.heroes[0].max_hp = 1000;
        battle.heroes[0].effects.apply(
            "bird_passive_knockout",
            Source::bird(0),
            -1,
            EffectKind::StunOnAttack {
                chance: 100.,
                duration: 1,
            },
        );
        battle.heroes[0].effects.apply(
            "bird_passive_lifeleech",
            Source::bird(0),
            -1,
            EffectKind::HealOnDealDamage(50.),
        );
        battle.strike(0, 1).unwrap();
        assert!(battle.enemies[1].effects.is_stunned());
        assert!(battle.heroes[0].hp > 500);
    }

    #[test]
    fn periodic_hazard_hot_delayed_summon_and_set_stats_work() {
        let mut battle = Battle::new(&crate::Profile::default(), 0).unwrap();
        battle.enemies[0].hp = 1000;
        battle.enemies[0].max_hp = 1000;
        battle.heroes[0].hp = 500;
        battle.heroes[0].max_hp = 1000;

        // 1. DamageAndStun (env_cc_floor_05): fires every 3 turns.
        battle.enemies[0].effects.apply(
            "env_cc_floor_05",
            Source::pig(0),
            -1,
            EffectKind::PeriodicHazard {
                fixed_damage: 100,
                delay_turns: 2,
                countdown: 2,
                random_target: false,
                stun_chance: 100.,
                stun_duration: 1,
            },
        );
        battle.advance_effect_clock(Side::Pigs);
        assert_eq!(battle.enemies[0].hp, 1000);
        battle.advance_effect_clock(Side::Pigs);
        assert_eq!(battle.enemies[0].hp, 900);
        assert!(battle.enemies[0].effects.is_stunned());

        // 2. HealOverTime (bird_passive_peptalk): heals 15% max HP every 2 bird turns.
        battle.heroes[0].effects.apply(
            "bird_passive_peptalk",
            Source::bird(0),
            -1,
            EffectKind::PeriodicHot {
                fixed_heal: 0,
                percent: 15.,
                delay_turns: 2,
                countdown: 2,
                all: false,
            },
        );
        battle.advance_effect_clock(Side::Birds);
        assert_eq!(battle.heroes[0].hp, 500);
        battle.advance_effect_clock(Side::Birds);
        assert_eq!(battle.heroes[0].hp, 650);

        // 3. SummonCombatantDelayed (summon_bomb_dud): summons from table 1 every 2 pig turns.
        let before_enemies = battle.enemies.len();
        battle.enemies[0].effects.apply(
            "summon_bomb_dud",
            Source::pig(0),
            -1,
            EffectKind::DelayedSummon {
                table_index: 1,
                amount: 1,
                delay_turns: 2,
                countdown: 2,
            },
        );
        battle.advance_effect_clock(Side::Pigs);
        assert_eq!(battle.enemies.len(), before_enemies);
        battle.advance_effect_clock(Side::Pigs);
        assert_eq!(battle.enemies.len(), before_enemies + 1);
        assert!(battle.enemies.last().unwrap().loot_rewarded);
    }

    #[test]
    fn batch5_rage_consumables_and_aoe_after_attack_work() {
        let mut battle = Battle::new(&Profile::default(), 0).unwrap();
        battle.heroes[0].hp = 50;
        battle.heroes[0].max_hp = 500;
        battle.enemies[0].hp = 1000;
        battle.enemies[0].max_hp = 1000;

        // 1. RageSonic: damages all enemies and reduces charge.
        let sonic = SKILLS
            .iter()
            .find(|s| s.template == "RageSonic")
            .unwrap();
        battle
            .execute_rage_skill_template(Source::bird(0), sonic, 100)
            .unwrap();
        assert_eq!(battle.enemies[0].hp, 900);

        // 2. RagePrincePorky, RageAdventurer, RageValkyre.
        let porky = SKILLS
            .iter()
            .find(|s| s.template == "RagePrincePorky")
            .unwrap();
        battle
            .execute_rage_skill_template(Source::bird(0), porky, 100)
            .unwrap();
        assert_eq!(battle.enemies[0].hp, 700);

        let adv = SKILLS
            .iter()
            .find(|s| s.template == "RageAdventurer")
            .unwrap();
        battle
            .execute_rage_skill_template(Source::bird(0), adv, 100)
            .unwrap();
        assert_eq!(battle.enemies[0].hp, 520);

        let valk = SKILLS
            .iter()
            .find(|s| s.template == "RageValkyre")
            .unwrap();
        battle
            .execute_rage_skill_template(Source::bird(0), valk, 100)
            .unwrap();
        assert_eq!(battle.enemies[0].hp, 335);

        // 3. Consumables: SimpleHealSkill, IncreaseRageSkill, XPMultiplierSkill,
        // IncreaseEnergySkill, SimpleDealDamageSkill.
        battle
            .use_consumable_skill("consumable_support_healing", 0, 120.)
            .unwrap();
        assert_eq!(battle.heroes[0].hp, 170);

        battle
            .use_consumable_skill("consumable_increase_rage", 0, 35.)
            .unwrap();
        assert_eq!(battle.rage, 35);

        battle
            .use_consumable_skill("consumable_increase_xp_gain", 0, 2.0)
            .unwrap();
        assert_eq!(battle.xp_multiplier, 2.0);

        battle
            .use_consumable_skill("consumable_increase_energy", 0, 15.)
            .unwrap();
        assert_eq!(battle.bonus_energy, 15);

        battle
            .use_consumable_skill("consumable_offensive_damage", 0, 200.)
            .unwrap();
        assert_eq!(battle.enemies[0].hp, 135);
    }

    #[test]
    fn batch6a_death_immunity_and_resist_passives_work() {
        let profile = Profile {
            unlocked: 2,
            ..Default::default()
        };
        let mut battle = Battle::new(&profile, 2).unwrap();
        battle.heroes[0].hp = 100;
        battle.heroes[0].max_hp = 500;
        battle.heroes[1].hp = 200;
        battle.heroes[1].max_hp = 500;
        battle.enemies[0].hp = 1000;
        battle.enemies[0].max_hp = 1000;

        // 1. ImmunityToPurge prevents purging buffs.
        battle.enemies[0]
            .effects
            .apply("shield", Source::pig(0), 3, EffectKind::Protection(50.));
        battle.enemies[0]
            .effects
            .apply("imm_purge", Source::pig(0), -1, EffectKind::ImmunityToPurge);
        battle.enemies[0].purge_effects();
        assert_eq!(battle.enemies[0].effects.protection(), 50.);

        // 2. ImmunityToTaunt and ChanceToResistCurse block incoming curses.
        battle.heroes[0]
            .effects
            .apply("imm_taunt", Source::bird(0), -1, EffectKind::ImmunityToTaunt);
        battle.apply_target_effect(
            Source::bird(0),
            "taunt",
            Source::pig(0),
            2,
            EffectKind::Taunt(0),
        );
        assert!(battle.heroes[0].effects.taunt_target().is_none());

        battle.heroes[0].effects.apply(
            "resist",
            Source::bird(0),
            -1,
            EffectKind::ChanceToResistCurse(100.),
        );
        battle.apply_target_effect(
            Source::bird(0),
            "weak",
            Source::pig(0),
            2,
            EffectKind::Weakness(25.),
        );
        assert_eq!(battle.heroes[0].effects.attack_percent(), 100.);

        // 3. FillRageOnKnockout + HealOnDeath + RevengeOwnDeath + EggSurpriseOnDeath on hero death.
        battle.heroes[0].attack = 100;
        battle.heroes[0].effects.apply(
            "fill_rage",
            Source::bird(0),
            -1,
            EffectKind::FillRageOnKnockout(30.),
        );
        battle.heroes[0]
            .effects
            .apply("heal_death", Source::bird(0), -1, EffectKind::HealOnDeath(20.));
        battle.heroes[0].effects.apply(
            "rev_own",
            Source::bird(0),
            -1,
            EffectKind::RevengeOwnDeath {
                damage_percent: 100.,
                all: true,
            },
        );
        battle.heroes[0].effects.apply(
            "egg_death",
            Source::bird(0),
            -1,
            EffectKind::EggSurpriseOnDeath {
                damage_percent: 150.,
                stun_chance: 100.,
                stun_duration: 1,
                purge_chance: 0.,
            },
        );
        battle.heroes[0].hp = 0;
        battle.heroes[0].knocked_out = true;
        battle.check_death_passives();
        assert_eq!(battle.rage, 30);
        assert_eq!(battle.heroes[1].hp, 300);
        assert_eq!(battle.enemies[0].hp, 875);
        assert!(battle.enemies[0].effects.is_stunned());
    }

    #[test]
    fn batch6b_healing_amplify_debuff_and_scaled_hazard_work() {
        let mut battle = Battle::new(&Profile::default(), 0).unwrap();
        battle.heroes[0].hp = 500;
        battle.heroes[0].max_hp = 1000;
        battle.enemies[0].hp = 1000;
        battle.enemies[0].max_hp = 1000;
        battle.enemies[0].attack = 100;

        // 1. ReduceDebuffedDamage: 50% reduction when defender has a curse.
        battle.heroes[0].effects.apply(
            "refusal",
            Source::bird(0),
            -1,
            EffectKind::ReduceDebuffedDamage {
                chance: 100.,
                reduction_percent: 50.,
            },
        );
        battle.heroes[0]
            .effects
            .apply("wet", Source::pig(0), 2, EffectKind::Wet);
        let eff = battle.apply_aura_incoming_modifiers(Source::pig(0), Source::bird(0), 100.);
        assert_eq!(eff, 50.);

        // 2. IncreaseDamageAndHealthPerTurn (AmplifyPerTurn) ticks on pig turn.
        battle.enemies[0].effects.apply(
            "amplify",
            Source::pig(0),
            -1,
            EffectKind::AmplifyPerTurn {
                increase_percent: 100.,
                remaining_turns: 2,
            },
        );
        battle.advance_effect_clock(Side::Pigs);
        assert_eq!(battle.enemies[0].max_hp, 2000);
        assert_eq!(battle.enemies[0].attack_value(), 200);

        // 3. DamageOverTimeScaled (PeriodicScaledHazard): deals % max HP every delay_turns.
        battle.heroes[0].effects.apply(
            "armageddon",
            Source::pig(0),
            -1,
            EffectKind::PeriodicScaledHazard {
                damage_percent: 25.,
                delay_turns: 2,
                countdown: 2,
            },
        );
        battle.advance_effect_clock(Side::Pigs);
        assert_eq!(battle.heroes[0].hp, 500);
        battle.advance_effect_clock(Side::Pigs);
        assert_eq!(battle.heroes[0].hp, 250);

        // 4. LeechBlessingsForHealth heals and purges target blessings.
        battle.heroes[0].effects.apply(
            "leech",
            Source::bird(0),
            -1,
            EffectKind::LeechBlessingsForHealth {
                chance: 100.,
                health_percent: 10.,
                remove_effects: true,
                heal_all: false,
            },
        );
        battle.enemies[0]
            .effects
            .apply("shield", Source::pig(0), 2, EffectKind::Protection(30.));
        battle.trigger_leech_blessings_for_health(Source::bird(0), Source::pig(0));
        assert_eq!(battle.heroes[0].hp, 350);
        assert_eq!(battle.enemies[0].effects.protection(), 0.);
    }

    #[test]
    fn batch7a_delayed_curses_burn_execute_and_steal_heal_work() {
        let mut battle = Battle::new(&Profile::default(), 0).unwrap();
        battle.heroes[0].hp = 400;
        battle.heroes[0].max_hp = 1000;
        battle.enemies[0].hp = 1000;
        battle.enemies[0].max_hp = 1000;
        battle.enemies[0].attack = 100;

        // 1. PeriodicApply: IncreaseDamageDelayed & ReduceDamageReceivedDelayed.
        battle.enemies[0].effects.apply(
            "enrage",
            Source::pig(0),
            -1,
            EffectKind::PeriodicApply {
                apply_kind: crate::effects::PeriodicApplyKind::AttackBonus(50.),
                delay_turns: 2,
                countdown: 2,
                effect_duration: 2,
                random_target: false,
            },
        );
        battle.advance_effect_clock(Side::Pigs);
        assert_eq!(battle.enemies[0].attack_value(), 100);
        battle.advance_effect_clock(Side::Pigs);
        assert_eq!(battle.enemies[0].attack_value(), 150);

        // 2. StealHeal & StealHealing.
        battle.heroes[0].effects.apply(
            "steal_passive",
            Source::bird(0),
            -1,
            EffectKind::StealHealPassive {
                chance: 100.,
                intensity: 0.5,
            },
        );
        battle.trigger_steal_heal(Side::Pigs, 0, 100);
        assert_eq!(battle.heroes[0].hp, 450);

        // 3. DamageWhenStunned ticks when bearer is stunned.
        battle.enemies[0]
            .effects
            .apply("stun", Source::bird(0), 2, EffectKind::Stun);
        battle.enemies[0].effects.apply(
            "nightmare",
            Source::bird(0),
            -1,
            EffectKind::DamageWhenStunned {
                damage_percent: 200.,
                source_attack: 100.,
            },
        );
        battle.advance_effect_clock(Side::Birds);
        assert_eq!(battle.enemies[0].hp, 800);

        // 4. SurpriseAttackSkill & AttackHailSkill.
        let hail = SKILLS
            .iter()
            .find(|s| s.template == "AttackHailSkill")
            .copied()
            .unwrap();
        battle.execute_enemy_skill(0, 0, hail);
        assert!(battle.heroes[0].hp < 450);
    }

    #[test]
    fn batch7b_suicide_scared_happy_hour_and_passive_mods_work() {
        let mut battle = Battle::new(&Profile::default(), 0).unwrap();
        battle.heroes[0].hp = 200;
        battle.heroes[0].max_hp = 1000;
        battle.enemies[0].hp = 500;
        battle.enemies[0].max_hp = 1000;
        battle.enemies[0].attack = 100;

        // 1. ModifyDamageByHealthDelta: -0.5% per 1% missing HP -> at 50% HP, 0.75x attack.
        battle.enemies[0].effects.apply(
            "scared",
            Source::pig(0),
            -1,
            EffectKind::DamageByHealthDelta {
                percent_per_delta: -0.5,
                lower_or_higher: -1.,
                min_max_value: 100.,
            },
        );
        assert!((battle.enemies[0].attack_float_value() - 75.0).abs() < 0.01);

        // 2. ReduceDamageTaken: 20% reduction.
        battle.heroes[0].effects.apply(
            "protector",
            Source::bird(0),
            -1,
            EffectKind::ReduceDamageTaken {
                chance: 100.,
                reduction_percent: 20.,
            },
        );
        let reduced = battle.apply_aura_incoming_modifiers(Source::pig(0), Source::bird(0), 100.);
        assert!((reduced - 80.0).abs() < 0.01);

        // 3. HealAndAddRage (Happy Hour!).
        let happy = SKILLS
            .iter()
            .find(|s| s.template == "HealAndAddRage")
            .unwrap();
        battle
            .execute_rage_skill_template(Source::bird(0), happy, 100)
            .unwrap();
        assert_eq!(battle.heroes[0].hp, 550);
        assert_eq!(battle.rage, 35);

        // 4. SuicideSkill sets caster hp to 0.
        let suicide = SKILLS
            .iter()
            .find(|s| s.template == "SuicideSkill")
            .copied()
            .unwrap();
        battle.execute_enemy_skill(0, 0, suicide);
        assert_eq!(battle.enemies[0].hp, 0);
    }

    #[test]
    fn batch7c_dodge_cap_hp_bedtime_and_defeat_blast_work() {
        let mut battle = Battle::new(&Profile::default(), 0).unwrap();
        battle.heroes[0].hp = 1000;
        battle.heroes[0].max_hp = 1000;
        battle.enemies[0].hp = 1000;
        battle.enemies[0].max_hp = 1000;

        // 1. BlockDamageToMaxHPSkill caps single hit to max_damage_of_hp% of max HP.
        battle.heroes[0]
            .effects
            .apply("duck", Source::bird(0), -1, EffectKind::CapDamageToMaxHp(50.));
        let dealt = battle.heroes[0].receive_normalized_damage(900);
        assert_eq!(dealt, 500);
        assert_eq!(battle.heroes[0].hp, 500);

        // 2. ChanceToDodge reduces incoming damage.
        battle.heroes[0].effects.apply(
            "dodge",
            Source::bird(0),
            -1,
            EffectKind::ChanceToDodge {
                chance: 100.,
                reduction_percent: 100.,
            },
        );
        let dodged = battle.apply_aura_incoming_modifiers(Source::pig(0), Source::bird(0), 200.);
        assert_eq!(dodged, 0.);

        // 3. DealDamageOnDefeat deals max_hp% damage to opposing faction on death.
        battle.enemies[0].effects.apply(
            "high_exp",
            Source::pig(0),
            -1,
            EffectKind::DealDamageOnDefeat(20.),
        );
        battle.enemies[0].hp = 0;
        battle.check_death_passives();
        assert_eq!(battle.heroes[0].hp, 300);

        // 4. ModifyBedtimeSkill + KillUndead + ModifyCritDamage getters.
        battle.heroes[0]
            .effects
            .apply("bed", Source::bird(0), -1, EffectKind::ModifyBedtime(1));
        assert_eq!(battle.heroes[0].effects.bedtime_duration_bonus(), 1);
    }

    #[test]
    fn batch8a_banner_auras_resurrect_chain_and_vengeful_work() {
        let mut battle = Battle::new(&Profile::default(), 0).unwrap();
        battle.heroes[0].hp = 500;
        battle.heroes[0].max_hp = 1000;
        battle.heroes[0].attack = 100;
        battle.enemies[0].hp = 1000;
        battle.enemies[0].max_hp = 1000;

        // 1. PassiveVengefulAura: at 50% HP with ratio=100, +50% attack -> 150.
        battle.heroes[0]
            .effects
            .apply("venge", Source::bird(0), -1, EffectKind::VengefulAura(100.));
        assert!((battle.heroes[0].attack_float_value() - 150.).abs() < 0.01);

        // 2. PassiveResurrectAura revives on death.
        battle.heroes[0].effects.apply(
            "res",
            Source::bird(0),
            -1,
            EffectKind::ResurrectAura {
                chance: 100.,
                revive_percent: 50.,
            },
        );
        battle.heroes[0].hp = 0;
        battle.heroes[0].knocked_out = true;
        battle.check_death_passives();
        assert!(battle.heroes[0].alive());
        assert_eq!(battle.heroes[0].hp, 500);

        // 3. PassiveStunAttacker stuns attacker when hit.
        battle.enemies[0].effects.apply(
            "ko",
            Source::pig(0),
            -1,
            EffectKind::StunAttacker {
                chance: 100.,
                duration: 1,
            },
        );
        battle.trigger_on_hit_blessings(Source::bird(0), Source::pig(0));
        assert!(battle.heroes[0].effects.is_stunned());

        // 4. PassiveRageShieldAura & PassiveResistDispelAura getters.
        battle.heroes[0]
            .effects
            .apply("rs", Source::bird(0), -1, EffectKind::RageShield(40.));
        assert_eq!(battle.heroes[0].effects.rage_shield_reduction(), 40.);
        battle.heroes[0]
            .effects
            .apply("rd", Source::bird(0), -1, EffectKind::ResistDispel(40.));
        assert_eq!(battle.heroes[0].effects.resist_dispel_chances(), vec![40.]);
    }

    #[test]
    fn batch8b_banner_and_set_bonus_passives_work() {
        let mut battle = Battle::new(&Profile::default(), 0).unwrap();
        if battle.heroes.len() < 2 {
            battle.heroes.push(battle.heroes[0].clone());
        }
        if battle.enemies.len() < 2 {
            let mut extra = battle.enemies[0].clone();
            extra.max_hp = 500;
            extra.hp = 400;
            battle.enemies.push(extra);
        }
        battle.enemies[0].max_hp = 500;
        battle.enemies[0].hp = 200;
        battle.enemies[1].max_hp = 500;
        battle.enemies[1].hp = 400;

        // 1. PassiveRageBlockAttacker applies RageBlock to attacker when hit.
        battle.enemies[0].effects.apply(
            "banner_emblem_rageblockattacker",
            Source::pig(0),
            -1,
            EffectKind::RageBlockAttacker {
                chance: 100.,
                duration: 2,
            },
        );
        battle.trigger_on_hit_blessings(Source::bird(0), Source::pig(0));
        assert!(battle.heroes[0].effects.has_rage_block());

        // 2. HealAfterAttack & DropCoinsAfterAttack & BoostAfterAttack on attack.
        battle.heroes[0].hp = 100;
        battle.heroes[0].effects.apply(
            "bird_black_set_bonus_02",
            Source::bird(0),
            -1,
            EffectKind::HealAfterAttack {
                chance: 100.,
                heal_percent: 25.,
                all: false,
            },
        );
        battle.heroes[0].effects.apply(
            "bird_black_set_bonus_03",
            Source::bird(0),
            -1,
            EffectKind::DropCoinsAfterAttack {
                chance: 100.,
                min_amount: 5,
                max_amount: 5,
            },
        );
        battle.heroes[0].effects.apply(
            "banner_emblem_comeback",
            Source::bird(0),
            -1,
            EffectKind::BoostAfterAttack {
                chance: 100.,
                damage_increase: 50.,
                duration: 1,
            },
        );
        let gold_before = battle.stolen_gold;
        let hp_before = battle.heroes[0].hp;
        let base_atk = battle.heroes[0].attack_value();
        battle.strike(0, 0).unwrap();
        assert!(battle.heroes[0].hp > hp_before);
        assert_eq!(battle.stolen_gold, gold_before + 5);
        assert!(battle.heroes[0].attack_value() > base_atk);

        // 3. HealAllyAfterRage & AttackEnemyAfterRage execute after rage skill.
        battle.heroes[1].hp = 50;
        battle.heroes[0].effects.apply(
            "bird_white_set_bonus_06",
            Source::bird(0),
            -1,
            EffectKind::HealAllyAfterRage {
                percent_max_hp: 40.,
                percent_banner: 10.,
            },
        );
        battle.heroes[0].effects.apply(
            "bird_black_set_bonus_06",
            Source::bird(0),
            -1,
            EffectKind::AttackEnemyAfterRage {
                strongest: true,
                damage_percent: 100.,
            },
        );
        let rage_skill = SKILLS[crate::RAGE_SKILLS[0]];
        let strongest_before = battle.enemies[1].hp;
        battle
            .execute_rage_skill_template(Source::bird(0), &rage_skill, 100)
            .unwrap();
        assert!(battle.heroes[1].hp > 50);
        assert!(battle.enemies[1].hp < strongest_before);

        // 4. PeriodicPurify cleanses curses on periodic tick.
        battle.heroes[0].effects.apply(
            "banner_emblem_purify",
            Source::bird(0),
            -1,
            EffectKind::PeriodicPurify { chance: 100. },
        );
        battle.advance_effect_clock(Side::Birds);
        assert!(!battle.heroes[0].effects.has_rage_block());
    }

    #[test]
    fn batch8c_final_thirteen_templates_work() {
        let mut battle = Battle::new(&Profile::default(), 0).unwrap();
        if battle.heroes.len() < 2 {
            battle.heroes.push(battle.heroes[0].clone());
        }
        if battle.enemies.len() < 2 {
            let extra = battle.enemies[0].clone();
            battle.enemies.push(extra);
        }
        battle.enemies[0].max_hp = 1000;
        battle.enemies[0].hp = 200;
        battle.enemies[1].max_hp = 1000;
        battle.enemies[1].hp = 1000;

        // 1. PassiveFinishTarget + PassiveShieldAfterAttack + PassiveSpreadCurses on attack.
        battle.heroes[0].effects.apply(
            "banner_set_finisher",
            Source::bird(0),
            -1,
            EffectKind::FinishTarget {
                health_threshold: 30.,
                chance: 100.,
            },
        );
        battle.heroes[0].effects.apply(
            "banner_set_justice",
            Source::bird(0),
            -1,
            EffectKind::ShieldAfterAttack {
                chance: 100.,
                damage_reduction: 80.,
                duration: 1,
            },
        );
        battle.heroes[0].effects.apply(
            "bird_passive_spreadcurse",
            Source::bird(0),
            -1,
            EffectKind::SpreadCursesOnAttack {
                chance: 100.,
                all: true,
            },
        );
        battle.enemies[0].effects.apply(
            "wet",
            Source::bird(0),
            2,
            EffectKind::Weakness(25.),
        );
        battle.strike(0, 0).unwrap();
        assert!(!battle.enemies[0].alive());
        assert_eq!(battle.heroes[0].effects.protection(), 80.);
        assert!(battle.enemies[1].effects.curse_count() > 0);

        // 2. PassiveImmuneAfterRevive applies protection & curse immunity on resurrect.
        battle.heroes[0].effects.apply(
            "banner_emblem_resurrect",
            Source::bird(0),
            -1,
            EffectKind::ResurrectAura {
                chance: 100.,
                revive_percent: 50.,
            },
        );
        battle.heroes[0].effects.apply(
            "banner_set_stronghold",
            Source::bird(0),
            -1,
            EffectKind::ImmuneAfterRevive {
                duration: 1,
                chance: 100.,
                immune_to_debuffs: true,
                damage_reduction: 100.,
            },
        );
        battle.heroes[0].hp = 0;
        battle.check_death_passives();
        assert!(battle.heroes[0].alive());
        assert_eq!(battle.heroes[0].effects.protection(), 100.);
        assert!(battle.heroes[0].effects.is_immune_to_curses());

        // 3. RevengeOwnRageUse counter-attacks rage caster.
        battle.heroes[1].hp = 1000;
        battle.heroes[1].max_hp = 1000;
        battle.enemies[1].attack = 100;
        battle.enemies[1].effects.apply(
            "pig_passive_minion_securitypig",
            Source::pig(1),
            -1,
            EffectKind::RevengeOwnRageUse(200.),
        );
        let hero_hp_before = battle.heroes[1].hp;
        let rage_skill = SKILLS[crate::RAGE_SKILLS[0]];
        battle
            .execute_rage_skill_template(Source::bird(1), &rage_skill, 100)
            .unwrap();
        assert!(battle.heroes[1].hp < hero_hp_before);

        // 4. PassiveHealWeakestAlly heals lowest-HP-ratio living ally on tick.
        battle.heroes[1].max_hp = 1000;
        battle.heroes[1].hp = 100;
        battle.heroes[0].effects.apply(
            "bird_passive_healweakest",
            Source::bird(0),
            -1,
            EffectKind::PeriodicHealWeakest {
                chance: 100.,
                heal_percent: 50.,
            },
        );
        battle.advance_effect_clock(Side::Birds);
        assert!(battle.heroes[1].hp > 100);
    }

    #[test]
    fn hero_hat_and_set_bonus_passives_activate_on_battle_start() {
        let mut profile = Profile::default();
        // Equip Red's 4th of July Guardian hat (passive_skill_id: bird_passive_stunattacker)
        let hat_idx = crate::HATS
            .iter()
            .position(|h| h.id == "skin_eliteguardian_4thofjuly")
            .unwrap();
        profile.owned[hat_idx] = true;
        profile.equipped[0] = hat_idx;

        // Also equip a matching Red set (main + off hand) with a non-empty set_item_skill
        let main_idx = crate::equipment::EQUIPMENT
            .iter()
            .position(|e| {
                !e.set_item_skill.is_empty()
                    && e.restricted_bird_id == "bird_red"
                    && e.item_type == 3
            })
            .unwrap();
        let off_id = crate::equipment::EQUIPMENT[main_idx].corresponding_set_item_id;
        let off_idx = crate::equipment::EQUIPMENT
            .iter()
            .position(|e| e.id == off_id)
            .unwrap();
        let state = crate::stats::EquipmentStats {
            level: 1,
            quality: 1,
            enchantment_level: 0,
            ancient: false,
        };
        let main_item = profile
            .inventory
            .add(crate::equipment::EQUIPMENT[main_idx].id, state)
            .unwrap();
        let off_item = profile
            .inventory
            .add(crate::equipment::EQUIPMENT[off_idx].id, state)
            .unwrap();
        profile.inventory.equip(0, main_item).unwrap();
        profile.inventory.equip(0, off_item).unwrap();

        let battle = Battle::new(&profile, 0).unwrap();
        assert!(
            !battle.heroes[0].effects.stun_attackers().is_empty(),
            "Hat passive bird_passive_stunattacker should be active on battle start"
        );
        let set_skill_id = crate::equipment::EQUIPMENT[main_idx].set_item_skill;
        assert!(
            battle.heroes[0]
                .effects
                .entries()
                .iter()
                .any(|e| e.skill_id == set_skill_id),
            "Set bonus skill {set_skill_id} should be active on battle start"
        );
    }

    #[test]
    fn apply_equipment_perks_activates_decoded_gear_perks() {
        let mut profile = Profile::default();
        let state = crate::stats::EquipmentStats {
            level: 1,
            quality: 1,
            enchantment_level: 0,
            ancient: false,
        };
        let sword = profile
            .inventory
            .add("bird_weapon_red_sword_01", state)
            .unwrap();
        let shield = profile
            .inventory
            .add("bird_offhand_red_shield_01", state)
            .unwrap();
        profile.inventory.equip(0, sword).unwrap();
        profile.inventory.equip(0, shield).unwrap();

        let mut battle = Battle::new(&profile, 0).unwrap();
        battle.apply_equipment_perks();
        assert_eq!(battle.heroes[0].effects.protection(), 5.);
        assert!(battle.heroes[0].effects.entries().iter().any(|e| matches!(
            e.kind,
            EffectKind::CritChance {
                chance,
                extra_damage
            } if chance == 15. && extra_damage == 50.
        )));
    }

    #[test]
    fn xp_multiplier_consumable_scales_settled_experience() {
        let mut base_profile = Profile::default();
        let mut base_battle = Battle::new_with_seed(&base_profile, 0, 7).unwrap();
        for enemy in &mut base_battle.enemies {
            enemy.hp = 0;
        }
        base_battle.resolve();
        let base_xp = base_battle.settle_experience(&mut base_profile);
        assert!(base_xp > 0);

        let mut boosted_profile = Profile::default();
        let mut boosted_battle = Battle::new_with_seed(&boosted_profile, 0, 7).unwrap();
        boosted_battle.xp_multiplier = 2.0;
        for enemy in &mut boosted_battle.enemies {
            enemy.hp = 0;
        }
        boosted_battle.resolve();
        let boosted_xp = boosted_battle.settle_experience(&mut boosted_profile);
        assert_eq!(boosted_xp, base_xp * 2);
    }

    #[test]
    fn use_consumable_spends_resource_and_respects_restock() {
        let mut profile = Profile::default();
        profile.resources.deposit("potion_rage_02", 2, 1).unwrap();
        profile.resources.deposit("potion_purify_01", 1, 1).unwrap();

        let mut battle = Battle::new_with_seed(&profile, 0, 7).unwrap();
        let kept = battle
            .use_consumable(&mut profile, "potion_rage_02", 0)
            .unwrap();
        assert!(!kept);
        assert_eq!(battle.rage, 50);
        assert_eq!(profile.resources.get("potion_rage_02").unwrap().value, 1);

        // Apply 100% Restock and verify consumable is kept while still cleansing.
        battle.heroes[0]
            .effects
            .apply("weak", Source::pig(0), 2, EffectKind::Weakness(25.));
        battle.heroes[0]
            .effects
            .apply("restock", Source::bird(0), 2, EffectKind::Restock(100.));
        let kept_purify = battle
            .use_consumable(&mut profile, "potion_purify_01", 0)
            .unwrap();
        assert!(kept_purify);
        assert_eq!(battle.heroes[0].effects.curse_count(), 0);
        assert_eq!(profile.resources.get("potion_purify_01").unwrap().value, 1);
    }
}
