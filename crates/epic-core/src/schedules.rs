//! Recovered weekly dungeon schedule (Monday-Sunday), 100-level PowerLevelBalancingData,
//! and 31-day standard DailyLoginGiftsBalancingData.

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct DailyDungeon {
    pub weekday: &'static str,
    pub hotspot_id: &'static str,
    pub battle_id: &'static str,
    pub zone_id: &'static str,
    pub background_asset_id: &'static str,
    pub music_id: &'static str,
}

#[derive(Clone, Copy, Debug, PartialEq)]
pub struct PowerLevelRow {
    pub level: i32,
    pub hp_percent: f32,
    pub attack_percent: f32,
    pub expected_power: i32,
}

include!("schedules_generated.rs");

pub fn dungeon_for_weekday(weekday: usize) -> &'static DailyDungeon {
    &DAILY_DUNGEONS[weekday % 7]
}

pub fn power_level(level: i32) -> &'static PowerLevelRow {
    let idx = (level.clamp(1, POWER_LEVELS.len() as i32) - 1) as usize;
    &POWER_LEVELS[idx]
}

pub fn pig_type_power_factor(asset_id: &str) -> f32 {
    PIG_TYPE_POWER_LEVELS
        .iter()
        .find(|&&(id, _)| id == asset_id)
        .map_or(1.0, |&(_, pct)| pct / 100.0)
}

pub fn daily_login_reward(day: usize) -> (&'static str, u32) {
    let idx = day.saturating_sub(1) % DAILY_LOGIN_STANDARD.len();
    DAILY_LOGIN_STANDARD[idx]
}

impl crate::Profile {
    /// Deposits the `DailyLoginGiftsBalancingData` (`standard`) reward for `day` (`1..=31`).
    pub fn claim_daily_login(&mut self, day: usize) -> Result<(&'static str, u32), &'static str> {
        let (item_id, amount) = daily_login_reward(day);
        if item_id == "gold" {
            self.gold = self.gold.checked_add(amount).ok_or("Gold wallet full")?;
        } else {
            self.resources
                .deposit(item_id, amount, self.level().max(1) as i32)?;
        }
        Ok((item_id, amount))
    }
}

pub fn pig_index(id: &str) -> Option<usize> {
    if let Some(idx) = crate::chronicle_cave::pig_index(id) {
        return Some(idx);
    }
    DUNGEON_PIGS
        .iter()
        .position(|p| p.id == id)
        .map(|idx| crate::PIGS.len() + crate::chronicle_cave::CAVE_PIGS.len() + idx)
}

impl crate::Battle {
    /// Spawns the weekly Daily Dungeon battle for `weekday` (`0` = Monday .. `6` = Sunday),
    /// scaled to the player's current level via `PowerLevelBalancingData`.
    pub fn new_daily_dungeon(
        profile: &crate::Profile,
        weekday: usize,
        seed: u64,
    ) -> Result<Self, &'static str> {
        let day = weekday % 7;
        let wave = DUNGEON_WAVES[day];
        let mut battle = Self::new_with_party(profile, 0, 3, seed)?;
        battle.dungeon = Some(day);
        battle.waves = 1;
        let level = profile.level().max(1) as i32;
        let pwr = power_level(level);
        let hp_mult = 1.0 + pwr.hp_percent / 100.0;
        let atk_mult = 1.0 + pwr.attack_percent / 100.0;
        battle.enemies = wave
            .iter()
            .flat_map(|&(pid, amount, lvl_diff)| {
                let idx = pig_index(pid);
                (0..amount.max(1)).filter_map(move |_| {
                    let idx = idx?;
                    let pig = crate::pig_def(idx);
                    let stats = pig.character_stats((level + lvl_diff).max(1));
                    let hp_f32 = (stats.health * hp_mult).max(1.0);
                    let atk_f32 = (stats.attack * atk_mult).max(0.0);
                    let max_hp = (hp_f32.round_ties_even() as i32).max(1);
                    Some(crate::Fighter {
                        summed_heal_per_turn: 0.,
                        gear: None,
                        mastery_rank: 0,
                        knocked_out: false,
                        level: (level + lvl_diff).max(1),
                        loot_rewarded: false,
                        name: pig.name.into(),
                        bird: None,
                        hat: 0,
                        pig: Some(idx),
                        hp: max_hp,
                        max_hp,
                        attack: (atk_f32.round_ties_even() as i32).max(0),
                        base_hp_f32: hp_f32,
                        base_attack_f32: atk_f32,
                        acted: false,
                        death_passives_triggered: false,
                        effects: crate::effects::Effects::default(),
                        ai: crate::enemy::EnemyAi::default(),
                    })
                })
            })
            .collect();
        if battle.enemies.is_empty() {
            return Err("Daily dungeon wave yielded no pigs");
        }
        battle.apply_pig_passives();
        Ok(battle)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn weekday_dungeons_and_power_levels_match_balancing() {
        assert_eq!(DAILY_DUNGEONS.len(), 7);
        assert_eq!(dungeon_for_weekday(0).weekday, "monday");
        assert_eq!(dungeon_for_weekday(6).weekday, "sunday");
        assert_eq!(dungeon_for_weekday(7).weekday, "monday");

        assert_eq!(POWER_LEVELS.len(), 100);
        assert_eq!(PIG_TYPE_POWER_LEVELS.len(), 40);
        assert!((pig_type_power_factor("MinionPig") - 1.0).abs() < 1e-6);
        assert!((pig_type_power_factor("PigBrute") - 0.6).abs() < 1e-6);
        assert_eq!(power_level(1).level, 1);
        assert_eq!(power_level(1).expected_power, 13);
        assert_eq!(power_level(100).level, 100);

        assert_eq!(DAILY_LOGIN_STANDARD.len(), 31);
        assert_eq!(daily_login_reward(1), ("gold", 15));
        assert_eq!(daily_login_reward(31).0, "gold");

        let mut profile = crate::Profile::default();
        let before_gold = profile.gold;
        assert_eq!(profile.claim_daily_login(1).unwrap(), ("gold", 15));
        assert_eq!(profile.gold, before_gold + 15);
    }

    #[test]
    fn battle_new_daily_dungeon_spawns_and_claims_dungeon_wheel() {
        let mut profile = crate::Profile::default();
        for day in 0..7 {
            let mut battle = crate::Battle::new_daily_dungeon(&profile, day, 123).unwrap();
            assert!(!battle.enemies.is_empty());
            for enemy in &mut battle.enemies {
                enemy.hp = 0;
            }
            battle.resolve();
            assert_eq!(battle.outcome, crate::Outcome::Won);
            battle.claim(&mut profile).unwrap();
            assert_eq!(
                battle.victory_rewards().unwrap().table,
                "battle_dungeon_levels_00"
            );
        }
    }
}
