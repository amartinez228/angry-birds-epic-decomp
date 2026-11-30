//! Base campaign wheel delivery. Bonus-wheel substitution, rerolls, additional
//! story loot, resource subtype callbacks/caps and equipment perks are pending.
use crate::{
    equipment::EQUIPMENT,
    loot::{self, LootItem, LootRandom},
    stats::EquipmentStats,
    Profile, ENCOUNTERS,
};

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct VictoryRewards {
    pub table: &'static str,
    pub start: usize,
    pub slot_count: usize,
    pub stars: u8,
    pub level: i32,
    pub items: Vec<LootItem>,
    pub additional_items: Vec<LootItem>,
}

impl VictoryRewards {
    /// FinishBattlePlayerWin (40931.asm, 0x4fee54..0x4fee89) uses stars as
    /// amount and end-data level. All imported base roots have eight slots and
    /// no {levelrange} placeholder. Fail explicitly if future data differs.
    pub fn roll(
        stage: usize,
        stars: u8,
        level: i32,
        random: &mut impl LootRandom,
    ) -> Result<Self, &'static str> {
        Self::roll_with_bonus(
            stage,
            stars,
            level,
            loot::BattleLootContext::default(),
            None,
            random,
        )
    }

    pub fn roll_with_bonus(
        stage: usize,
        stars: u8,
        level: i32,
        context: loot::BattleLootContext,
        bonus: Option<loot::BonusLootEvent>,
        random: &mut impl LootRandom,
    ) -> Result<Self, &'static str> {
        if !(1..=3).contains(&stars) || level < 1 {
            return Err("Invalid victory stars or level");
        }
        let encounter = ENCOUNTERS.get(stage).ok_or("Unknown reward encounter")?;
        let battle = loot::BATTLE_LOOT
            .iter()
            .find(|row| row.id == encounter.battle_id)
            .ok_or("Missing battle rewards")?;
        let &[(id, _)] = battle.wheel else {
            return Err("Unsupported battle wheel roots");
        };
        if id.contains('{') {
            return Err("Wheel level-range substitution needs recovery");
        }
        let table = loot::TABLES
            .iter()
            .find(|row| row.id == id)
            .ok_or("Missing battle wheel")?;
        if !matches!(table.kind, 3 | 4) || table.entries.len() != 8 {
            return Err("Unsupported battle wheel");
        }
        // Native passes a newly built {tableName: 1} map; the configured root
        // map's amount does not replace the battle's performance star count.
        // FinishBattlePlayerWin (40931.asm:314) passes the wheel table through CheckForBonusLoot (40933.asm).
        let adjusted = loot::check_for_bonus_loot(context, bonus, table.entries);
        let rolled = loot::roll_with_wheel_table(table.kind, &adjusted, stars as i32, level, None, random)
            .map_err(|_| "Battle wheel evaluation failed")?;
        Ok(Self {
            table: id,
            start: rolled.wheel_index.ok_or("Missing selected wheel slot")?,
            slot_count: table.entries.len(),
            stars,
            level,
            items: rolled.items,
            additional_items: Vec::new(),
        })
    }

    pub fn roll_for_battle(
        stage: usize,
        stars: u8,
        level: i32,
        first_clear: bool,
        context: loot::BattleLootContext,
        bonus: Option<loot::BonusLootEvent>,
        random: &mut impl LootRandom,
    ) -> Result<Self, &'static str> {
        let mut receipt = Self::roll_with_bonus(stage, stars, level, context, bonus, random)?;
        if first_clear {
            let encounter = ENCOUNTERS.get(stage).ok_or("Unknown reward encounter")?;
            let battle = loot::BATTLE_LOOT
                .iter()
                .find(|row| row.id == encounter.battle_id)
                .ok_or("Missing battle rewards")?;
            for &(add_id, amount) in battle.additional {
                let rolled = loot::roll(add_id, amount, level, random)
                    .map_err(|_| "Additional battle loot evaluation failed")?;
                receipt.additional_items.extend(rolled);
            }
        }
        Ok(receipt)
    }

    pub fn roll_chronicle_cave(
        floor: usize,
        node: usize,
        stars: u8,
        level: i32,
        random: &mut impl LootRandom,
    ) -> Result<Self, &'static str> {
        if !(1..=3).contains(&stars) || level < 1 {
            return Err("Invalid cave stars or level");
        }
        let battles = crate::chronicle_cave::floor_battles(floor);
        let cave_battle = *battles.get(node).ok_or("Unknown Chronicle Cave battle")?;
        let table = loot::TABLES
            .iter()
            .find(|row| row.id == cave_battle.wheel_id)
            .ok_or("Missing Chronicle Cave battle wheel")?;
        let rolled = loot::roll_with_wheel_table(
            table.kind,
            table.entries,
            stars as i32,
            level,
            None,
            random,
        )
        .map_err(|_| "Chronicle Cave wheel evaluation failed")?;
        Ok(Self {
            table: cave_battle.wheel_id,
            start: rolled.wheel_index.unwrap_or(0),
            slot_count: table.entries.len(),
            stars,
            level,
            items: rolled.items,
            additional_items: Vec::new(),
        })
    }

    /// Resolves `battle_dungeon_levels_{levelrange}` (`00`..=`09` by player level decade)
    /// and rolls the 8-slot dungeon wheel with `BattleLootContext { is_dungeon: true, is_pvp: false }`.
    pub fn roll_dungeon(
        stars: u8,
        level: i32,
        bonus: Option<loot::BonusLootEvent>,
        random: &mut impl LootRandom,
    ) -> Result<Self, &'static str> {
        if !(1..=3).contains(&stars) || level < 1 {
            return Err("Invalid dungeon stars or level");
        }
        let bucket = ((level - 1) / 10).clamp(0, 9) as usize;
        const DUNGEON_WHEELS: [&str; 10] = [
            "battle_dungeon_levels_00",
            "battle_dungeon_levels_01",
            "battle_dungeon_levels_02",
            "battle_dungeon_levels_03",
            "battle_dungeon_levels_04",
            "battle_dungeon_levels_05",
            "battle_dungeon_levels_06",
            "battle_dungeon_levels_07",
            "battle_dungeon_levels_08",
            "battle_dungeon_levels_09",
        ];
        let id = DUNGEON_WHEELS[bucket];
        let table = loot::TABLES
            .iter()
            .find(|row| row.id == id)
            .ok_or("Missing dungeon wheel")?;
        let adjusted = loot::check_for_bonus_loot(
            loot::BattleLootContext {
                is_dungeon: true,
                is_pvp: false,
            },
            bonus,
            table.entries,
        );
        let rolled = loot::roll_with_wheel_table(
            table.kind,
            &adjusted,
            stars as i32,
            level,
            None,
            random,
        )
        .map_err(|_| "Dungeon wheel evaluation failed")?;
        Ok(Self {
            table: id,
            start: rolled.wheel_index.unwrap_or(0),
            slot_count: table.entries.len(),
            stars,
            level,
            items: rolled.items,
            additional_items: Vec::new(),
        })
    }

    pub fn selected(&self, slot: usize) -> bool {
        slot < self.slot_count
            && (0..self.stars as usize)
                .any(|offset| (self.start + offset) % self.slot_count == slot)
    }

    /// Apply a complete receipt atomically. Identical equipment drops stay
    /// separate owned instances and never replace a chosen loadout.
    pub(crate) fn deposit(&self, profile: &mut Profile) -> Result<u32, &'static str> {
        let items: Vec<LootItem> = self
            .items
            .iter()
            .chain(self.additional_items.iter())
            .cloned()
            .collect();
        deposit_items(&items, profile)
    }

    /// Withdraws only the wheel `items` (leaving `additional_items` story loot intact)
    /// so `Battle::reroll_victory_wheel` can replace the wheel roll atomically.
    pub(crate) fn withdraw(&self, profile: &mut Profile) -> Result<(), &'static str> {
        let mut updated = profile.clone();
        for item in &self.items {
            let amount = u32::try_from(item.value).map_err(|_| "Negative wheel reward")?;
            if amount == 0 {
                continue;
            }
            if item.id == "gold" {
                updated.gold = updated
                    .gold
                    .checked_sub(amount)
                    .ok_or("Insufficient gold to withdraw wheel reward")?;
            } else if item.id == "experience" {
                continue;
            } else if EQUIPMENT.iter().any(|row| row.id == item.id) {
                let state = EquipmentStats {
                    level: item.level,
                    quality: item.quality,
                    ancient: item.ancient,
                    enchantment_level: 0,
                };
                for _ in 0..amount {
                    updated.inventory.remove_unequipped_matching(&item.id, state)?;
                }
            } else if crate::mastery::ITEMS.iter().any(|row| row.id == item.id) {
                continue;
            } else {
                updated.resources.consume(&item.id, amount)?;
            }
        }
        *profile = updated;
        Ok(())
    }
}

pub(crate) fn deposit_items(items: &[LootItem], profile: &mut Profile) -> Result<u32, &'static str> {
    let mut updated = profile.clone();
    let mut gold = 0u32;
    for item in items {
        let amount = u32::try_from(item.value).map_err(|_| "Negative wheel reward")?;
        if amount == 0 {
            continue;
        }
        if item.id == "gold" {
            gold = gold.checked_add(amount).ok_or("Wheel gold overflow")?;
            updated.gold = updated.gold.checked_add(amount).ok_or("Gold wallet full")?;
        } else if item.id == "experience" {
            continue;
        } else if EQUIPMENT.iter().any(|row| row.id == item.id) {
            let available = 4096usize.saturating_sub(updated.inventory.items().len());
            if amount as usize > available {
                return Err("Equipment inventory is full");
            }
            for _ in 0..amount {
                updated.inventory.add(
                    &item.id,
                    EquipmentStats {
                        level: item.level,
                        quality: item.quality,
                        ancient: item.ancient,
                        enchantment_level: 0,
                    },
                )?;
            }
        } else if crate::mastery::ITEMS.iter().any(|row| row.id == item.id) {
            if item.id != "mastery_current" {
                let _ = updated.apply_mastery_item(&item.id, item.value);
            }
        } else if let Some(hat_idx) = crate::HATS.iter().position(|h| h.id == item.id) {
            updated.owned[hat_idx] = true;
        } else if crate::arena_events::banner_item(&item.id).is_some() {
            let bonus = 25u32.saturating_mul(amount);
            gold = gold.checked_add(bonus).ok_or("Wheel gold overflow")?;
            updated.gold = updated.gold.checked_add(bonus).ok_or("Gold wallet full")?;
        } else {
            updated.resources.deposit(&item.id, amount, item.level)?;
        }
    }
    *profile = updated;
    Ok(gold)
}

impl Profile {
    /// Evaluates a chest/gacha `LootTableBalancingData` table (e.g. `loot_chest_gold` or
    /// `loot_goldenpig_dailychest_chest`) and atomically deposits its drops.
    pub fn open_chest(
        &mut self,
        table_id: &str,
        seed: u64,
    ) -> Result<Vec<LootItem>, &'static str> {
        let mut rng = crate::loot::SeededLoot::new(seed);
        let items = loot::roll(table_id, 1, self.level().max(1) as i32, &mut rng)
            .map_err(|_| "Failed to roll chest loot table")?;
        deposit_items(&items, self)?;
        Ok(items)
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::{loot::SeededLoot, Battle, Outcome};

    fn won(profile: &Profile) -> Battle {
        let mut battle = Battle::new_with_seed(profile, 0, 7).unwrap();
        for enemy in &mut battle.enemies {
            enemy.hp = 0;
        }
        battle.resolve();
        assert_eq!(battle.outcome, Outcome::Won);
        battle
    }

    #[test]
    fn tutorial_three_stars_deliver_original_sword_vial_and_seashell_once() {
        let mut profile = Profile::default();
        let mut battle = won(&profile);
        assert_eq!(battle.claim(&mut profile), Ok(200));
        let receipt = battle.victory_rewards().unwrap();
        assert_eq!(
            (receipt.table, receipt.start, receipt.stars, receipt.level),
            ("battle_southbeach_01", 0, 3, 1)
        );
        assert!((0..3).all(|slot| receipt.selected(slot)));
        assert!(!receipt.selected(3));
        assert_eq!(profile.inventory.items().len(), 11);
        let gear = profile.inventory.items()[10];
        assert_eq!(
            EQUIPMENT[gear.definition].id,
            "bird_weapon_red_sword_introwheel"
        );
        assert_eq!(profile.inventory.hands(0), Some([0, 1]));
        assert_eq!(profile.resources.get("ingredient_vial").unwrap().value, 9);
        assert_eq!(profile.resources.get("resource_seashell").unwrap().value, 5);
        let claimed = profile.clone();
        assert!(battle.claim(&mut profile).is_err());
        assert_eq!(profile, claimed);
        assert_eq!(Profile::decode(&profile.encode()), Ok(claimed));
    }

    #[test]
    fn failure_keeps_entire_profile_and_victory_claimable_then_retries_same_roll() {
        let mut profile = Profile::default();
        profile
            .resources
            .deposit("ingredient_vial", u32::MAX - 8, 1)
            .unwrap();
        let mut battle = won(&profile);
        let before = profile.clone();
        assert!(battle.claim(&mut profile).is_err());
        assert_eq!(profile, before); // Includes gold, XP, stars and partial gear.
        assert_eq!(battle.outcome, Outcome::Won);
        assert!(battle.victory_rewards().is_none());
        profile.resources = crate::resources::Resources::starting();
        let mut retry = battle.clone();
        let mut other = profile.clone();
        assert_eq!(battle.claim(&mut profile), retry.claim(&mut other));
        assert_eq!(profile, other);
        assert_eq!(battle.victory_rewards(), retry.victory_rewards());
    }

    #[test]
    fn lost_and_active_battles_cannot_claim_and_replays_award_a_new_victory() {
        let mut profile = Profile::default();
        let mut battle = Battle::new(&profile, 0).unwrap();
        let before = profile.clone();
        assert!(battle.claim(&mut profile).is_err());
        battle.outcome = Outcome::Lost;
        assert!(battle.claim(&mut profile).is_err());
        assert_eq!(profile, before);
        won(&profile).claim(&mut profile).unwrap();
        won(&profile).claim(&mut profile).unwrap();
        assert_eq!(profile.inventory.items().len(), 12);
        assert_eq!(profile.stars[0], 3);
        assert_eq!(profile.resources.get("ingredient_vial").unwrap().value, 10);
    }

    #[test]
    fn victory_uses_level_after_xp_and_preserves_combat_rng_and_loadout_stats() {
        let mut profile = Profile::default();
        profile.experience.grant(34);
        let mut battle = won(&profile);
        let random = battle.rng_state;
        battle.claim(&mut profile).unwrap();
        assert_eq!(profile.level(), 2);
        assert_eq!(battle.victory_rewards().unwrap().level, 2);
        assert_eq!(profile.inventory.items()[10].state.level, 2);
        assert_eq!(battle.rng_state, random);
        assert_eq!(profile.inventory.hands(0), Some([0, 1]));
        assert_eq!(
            profile.bird_stats(0),
            profile.bird_stats_for_hat(0, battle.heroes[0].hat)
        );
    }

    #[test]
    fn full_gear_inventory_and_wallet_never_partially_pay_a_victory() {
        let mut profile = Profile::default();
        let id = EQUIPMENT[profile.inventory.items()[0].definition].id;
        while profile.inventory.items().len() < 4096 {
            profile
                .inventory
                .add(id, EquipmentStats::default())
                .unwrap();
        }
        let before = profile.clone();
        let mut battle = won(&profile);
        assert_eq!(
            battle.claim(&mut profile),
            Err("Equipment inventory is full")
        );
        assert_eq!(profile, before);
        assert_eq!(battle.outcome, Outcome::Won);
        let mut profile = Profile {
            gold: u32::MAX,
            ..Default::default()
        };
        let before = profile.clone();
        let mut battle = won(&profile);
        assert_eq!(battle.claim(&mut profile), Err("Gold wallet full"));
        assert_eq!(profile, before);
        assert_eq!(battle.outcome, Outcome::Won);
    }

    #[test]
    fn every_campaign_slot_and_star_count_resolves_and_deposits_known_items() {
        struct Slot(i32);
        impl LootRandom for Slot {
            fn value(&mut self) -> f32 {
                0.
            }
            fn range(&mut self, min: i32, max: i32) -> i32 {
                if min == 0 && max == 8 {
                    self.0
                } else {
                    min
                }
            }
        }
        for stage in 0..ENCOUNTERS.len() {
            for stars in 1..=3 {
                for start in 0..8 {
                    let rewards = VictoryRewards::roll(stage, stars, 1, &mut Slot(start)).unwrap();
                    let mut profile = Profile::default();
                    rewards.deposit(&mut profile).unwrap();
                    assert_eq!(
                        (0..8).filter(|&slot| rewards.selected(slot)).count(),
                        stars as usize
                    );
                }
            }
        }
        let mut rng = SeededLoot::new(3);
        assert!(VictoryRewards::roll(0, 0, 1, &mut rng).is_err());
        assert!(VictoryRewards::roll(0, 4, 1, &mut rng).is_err());
        assert!(VictoryRewards::roll(0, 1, 0, &mut rng).is_err());
        assert!(VictoryRewards::roll(usize::MAX, 1, 1, &mut rng).is_err());
    }

    #[test]
    fn bonus_loot_scales_dungeon_wheel_rewards_and_deposits_atomically() {
        let base = VictoryRewards::roll(0, 3, 1, &mut SeededLoot::new(7)).unwrap();
        let boosted = VictoryRewards::roll_with_bonus(
            0,
            3,
            1,
            loot::BattleLootContext {
                is_dungeon: true,
                is_pvp: false,
            },
            Some(loot::BonusLootEvent {
                bonus_type: 1,
                bonus_factor: 100.0,
            }),
            &mut SeededLoot::new(7),
        )
        .unwrap();
        assert_eq!(base.start, boosted.start);
        let base_total: i32 = base.items.iter().map(|i| i.value).sum();
        let boosted_total: i32 = boosted.items.iter().map(|i| i.value).sum();
        assert!(boosted_total > base_total);

        let mut profile = Profile::default();
        boosted.deposit(&mut profile).unwrap();
        assert_eq!(Profile::decode(&profile.encode()), Ok(profile));
    }

    #[test]
    fn first_clear_delivers_additional_story_loot_once_and_replays_skip_it() {
        let mut profile = Profile::default();
        assert!(profile.resources.get("unlock_rage").is_none());

        let mut first = won(&profile);
        first.claim(&mut profile).unwrap();
        assert_eq!(profile.resources.get("unlock_rage").unwrap().value, 1);
        assert!(
            !first
                .victory_rewards()
                .unwrap()
                .additional_items
                .is_empty()
        );

        let mut replay = won(&profile);
        replay.claim(&mut profile).unwrap();
        assert_eq!(profile.resources.get("unlock_rage").unwrap().value, 1);
        assert!(
            replay
                .victory_rewards()
                .unwrap()
                .additional_items
                .is_empty()
        );
    }

    #[test]
    fn reroll_victory_wheel_costs_one_fe_and_replaces_wheel_loot_atomically() {
        let mut profile = Profile::default();
        let start_fe = profile.resources.get("friendship_essence").unwrap().value;
        let mut battle = won(&profile);
        battle.claim(&mut profile).unwrap();
        let first_gear_count = profile.inventory.items().len();
        assert_eq!(first_gear_count, 11);

        battle.reroll_victory_wheel(&mut profile).unwrap();
        assert_eq!(
            profile.resources.get("friendship_essence").unwrap().value,
            start_fe - 1
        );
        // Story unlock remains intact and old wheel items were replaced, not duplicated.
        assert_eq!(profile.resources.get("unlock_rage").unwrap().value, 1);
        assert_eq!(profile.inventory.items().len(), 11);
        assert_eq!(Profile::decode(&profile.encode()), Ok(profile));
    }

    #[test]
    fn dungeon_wheel_routes_levelrange_00_through_09_and_deposits() {
        let mut rng = SeededLoot::new(99);
        let low = VictoryRewards::roll_dungeon(3, 5, None, &mut rng).unwrap();
        assert_eq!(low.table, "battle_dungeon_levels_00");
        assert!(!low.items.is_empty());

        let high = VictoryRewards::roll_dungeon(3, 95, None, &mut rng).unwrap();
        assert_eq!(high.table, "battle_dungeon_levels_09");
        assert!(!high.items.is_empty());

        let mut profile = Profile::default();
        high.deposit(&mut profile).unwrap();
    }

    #[test]
    fn chest_opening_and_story_recruitment_milestones_work() {
        let mut profile = Profile::default();
        assert_eq!(profile.recruited_birds(), [true, false, false, false, false]);
        profile.unlocked = 51;
        assert_eq!(profile.recruited_birds(), [true, true, true, true, true]);

        let gold_drops = profile.open_chest("loot_chest_gold", 42).unwrap();
        assert!(!gold_drops.is_empty());
        let daily_drops = profile
            .open_chest("loot_goldenpig_dailychest_chest", 77)
            .unwrap();
        assert!(!daily_drops.is_empty());
    }
}
