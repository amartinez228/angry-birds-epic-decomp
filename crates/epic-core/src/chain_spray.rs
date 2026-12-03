//! Native-traced secondary and multi-target attack patterns:
//! - AttackWithChainSkill (36222.asm): chains without replacement excluding primary,
//!   scaling each step by ((100 - chain_reduction) / 100)^step.
//! - BonusDamageAndRandomTarget (36304.asm): samples spray_count opposing targets
//!   without replacement excluding primary, dealing spray_damage% of ModifiedAttack.
//! - SprayAttackSkill (36473.asm): samples spray_count opposing targets with
//!   replacement, dealing damage_in_percent% of ModifiedAttack per hit.
use crate::{
    effects::{Side, Source},
    Battle, Fighter, SkillDefinition,
};

impl Battle {
    fn secondary_unit(&self, source: Source) -> &Fighter {
        match source.side {
            Side::Birds => &self.heroes[source.index],
            Side::Pigs => &self.enemies[source.index],
        }
    }

    fn secondary_unit_mut(&mut self, source: Source) -> &mut Fighter {
        match source.side {
            Side::Birds => &mut self.heroes[source.index],
            Side::Pigs => &mut self.enemies[source.index],
        }
    }

    fn opposing_living(&self, source: Source, exclude: Option<Source>) -> Vec<Source> {
        let side = match source.side {
            Side::Birds => Side::Pigs,
            Side::Pigs => Side::Birds,
        };
        let faction = match side {
            Side::Birds => &self.heroes,
            Side::Pigs => &self.enemies,
        };
        faction
            .iter()
            .enumerate()
            .filter(|(_, unit)| unit.alive())
            .map(|(index, _)| Source { side, index })
            .filter(|&candidate| Some(candidate) != exclude)
            .collect()
    }

    fn deal_secondary_hit(
        &mut self,
        source: Source,
        target: Source,
        raw_amount: f32,
        label: &str,
    ) -> i32 {
        let normalized = self.secondary_unit(target).damage_amount(raw_amount);
        let damage = if target.side == Side::Birds {
            self.receive_hero_hit(target.index, normalized)
        } else {
            self.secondary_unit_mut(target).receive_normalized_damage(normalized)
        };
        let reaction = self
            .secondary_unit(target)
            .effects
            .retaliation_damage(damage);
        self.secondary_unit_mut(source).damage(reaction);
        self.say(format!(
            "{label} hits {} for {damage} damage.",
            self.secondary_unit(target).name
        ));
        self.trace_state();
        damage
    }

    /// Executes `AttackWithChainSkill` secondary bounces (36222.asm) or
    /// `BonusDamageAndRandomTarget` random spray hits (36304.asm) after a primary hit.
    pub(crate) fn secondary_attack_finish(
        &mut self,
        source: Source,
        primary: Source,
        skill: SkillDefinition,
        primary_power: f32,
    ) -> i32 {
        match skill.template {
            "AttackWithChainSkill" => {
                let mut candidates = self.opposing_living(source, Some(primary));
                let bounces = (skill.parameter("chain", 0.) as usize).min(candidates.len());
                let keep_ratio = (100. - skill.parameter("chain_reduction", 0.)) / 100.;
                let base = primary_power * (skill.parameter("damage_in_percent", 100.) / 100.);
                let mut total = 0;
                for step in 1..=bounces {
                    if candidates.is_empty() || !self.secondary_unit(source).alive() {
                        break;
                    }
                    let pick = self.random_index(candidates.len());
                    let target = candidates.remove(pick);
                    let raw = base * keep_ratio.powi(step as i32);
                    total += self.deal_secondary_hit(source, target, raw, skill.name);
                }
                total
            }
            "BonusDamageAndRandomTarget" => {
                let mut candidates = self.opposing_living(source, Some(primary));
                let count = (skill.parameter("spray_count", 0.) as usize).min(candidates.len());
                let raw = primary_power * (skill.parameter("spray_damage", 0.) / 100.);
                let mut total = 0;
                for _ in 0..count {
                    if candidates.is_empty() || !self.secondary_unit(source).alive() {
                        break;
                    }
                    let pick = self.random_index(candidates.len());
                    let target = candidates.remove(pick);
                    total += self.deal_secondary_hit(source, target, raw, skill.name);
                }
                total
            }
            _ => 0,
        }
    }

    /// Executes `SprayAttackSkill` (36473.asm): `spray_count` random opposing
    /// targets sampled with replacement, without a separate primary hit.
    pub(crate) fn execute_spray_attack(
        &mut self,
        source: Source,
        skill: SkillDefinition,
        primary_power: f32,
    ) -> i32 {
        let count = skill.parameter("spray_count", 0.).max(0.) as usize;
        let raw = primary_power * (skill.parameter("damage_in_percent", 100.) / 100.);
        let mut total = 0;
        for _ in 0..count {
            if !self.secondary_unit(source).alive() {
                break;
            }
            let candidates = self.opposing_living(source, None);
            if candidates.is_empty() {
                break;
            }
            let pick = self.random_index(candidates.len());
            let target = candidates[pick];
            if source.side == Side::Birds {
                // Each native spray shot starts its own shared attack coroutine.
                self.add_hero_rage(source.index, 10);
            }
            total += self.deal_secondary_hit(source, target, raw, skill.name);
        }
        total
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::{
        effects::{EffectKind, Source},
        Profile, PIGS, SKILLS,
    };

    #[test]
    fn chain_lightning_bounces_without_replacement_and_decays_by_powi() {
        let profile = Profile {
            unlocked: 3,
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 42).unwrap();
        // Ensure 3 living enemies with plenty of HP.
        while battle.enemies.len() < 3 {
            let clone = battle.enemies[0].clone();
            battle.enemies.push(clone);
        }
        for enemy in &mut battle.enemies {
            enemy.hp = 1000;
            enemy.max_hp = 1000;
        }
        battle.heroes[0].attack = 100;
        let wizard_hat = crate::HATS
            .iter()
            .position(|h| h.id == "skin_wizard")
            .unwrap();
        battle.heroes[0].hat = wizard_hat;
        battle.strike(0, 0).unwrap();

        // Wizard Chain Lightning: damage_in_percent=100, chain=3, chain_reduction=33.
        // Primary enemy[0] takes 100 -> 900 HP.
        // Remaining 2 enemies take round(67)=67 and round(44.89)=45 (in random order).
        assert_eq!(battle.enemies[0].hp, 900);
        let mut remaining_hps: Vec<i32> = battle.enemies[1..].iter().map(|e| e.hp).collect();
        remaining_hps.sort();
        assert_eq!(remaining_hps, vec![933, 955]);
    }

    #[test]
    fn spray_attack_hits_spray_count_times_with_replacement_and_no_extra_primary() {
        let profile = Profile {
            unlocked: 3,
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 7).unwrap();
        battle.enemies.truncate(1);
        let pig = PIGS
            .iter()
            .position(|p| p.id == "pig_drone_hasty_01")
            .unwrap_or(0);
        battle.enemies[0].pig = Some(pig);
        battle.enemies[0].hp = 1000;
        battle.enemies[0].max_hp = 1000;
        battle.enemies[0].attack = 100;
        for hero in &mut battle.heroes {
            hero.hp = 1000;
            hero.max_hp = 1000;
        }
        // Water Volley: SprayAttackSkill, damage_in_percent=25, spray_count=5.
        let skill = *SKILLS
            .iter()
            .find(|s| s.id == "pig_attack_drone_hasty_01")
            .unwrap();
        battle.execute_enemy_skill(0, 0, skill);
        // Exactly 5 hits of 25 damage = 125 total damage across the party.
        let total_lost: i32 = battle.heroes.iter().map(|h| 1000 - h.hp).sum();
        assert_eq!(total_lost, 125);
    }

    #[test]
    fn bonus_damage_and_random_target_hits_primary_with_goo_bonus_then_sprays_without_replacement() {
        let profile = Profile {
            unlocked: 3,
            ..Profile::default()
        };
        let mut battle = Battle::new_with_seed(&profile, 3, 99).unwrap();
        battle.enemies.truncate(1);
        battle.enemies[0].hp = 1000;
        battle.enemies[0].max_hp = 1000;
        battle.enemies[0].attack = 100;
        for hero in &mut battle.heroes {
            hero.hp = 1000;
            hero.max_hp = 1000;
        }
        // Apply Goo to heroes[0] so Hot Iron's bonus_damage_vs_goo=125% triggers on primary!
        battle.heroes[0]
            .effects
            .apply("goo", Source::pig(0), 2, EffectKind::Goo(25.));
        // Hot Iron: damage_in_percent=100, bonus_damage_vs_goo=125, spray_damage=50, spray_count=1.
        let skill = *SKILLS
            .iter()
            .find(|s| s.id == "pig_attack_drone_red")
            .unwrap();
        battle.execute_enemy_skill(0, 0, skill);
        // Primary heroes[0] takes 125 -> 875 HP; 1 other living bird takes 50 -> 950 HP.
        assert_eq!(battle.heroes[0].hp, 875);
        let other_lost: i32 = battle.heroes[1..].iter().map(|h| 1000 - h.hp).sum();
        assert_eq!(other_lost, 50);
    }
}
