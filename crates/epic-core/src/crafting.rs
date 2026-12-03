//! Native CraftingService cost lookup and atomic item crafting from
//! CraftingRecipeBalancingData and ResourceCostPerLevelBalancingData (41451/41452/41459.asm).
use crate::{equipment::EQUIPMENT, stats::EquipmentStats, Profile};

#[derive(Clone, Copy, Debug)]
pub struct CraftingRecipeDefinition {
    pub id: &'static str,
    pub result_id: &'static str,
    pub result_amount: i32,
    pub recipe_type: i32,
}

#[derive(Clone, Copy, Debug)]
pub struct CraftingCostRow {
    pub applied_item: &'static str,
    pub level: i32,
    pub materials: &'static [(&'static str, u32)],
}

#[derive(Clone, Copy, Debug)]
pub struct CraftingItemDefinition {
    pub id: &'static str,
    pub base_item_id: &'static str,
    pub value_of_base_item: i32,
}

include!("crafting_generated.rs");

pub fn recipe(id: &str) -> Option<&'static CraftingRecipeDefinition> {
    RECIPES.iter().find(|r| r.id == id)
}

/// Native CraftingService::GetQuality + QualityStrategy (41460.asm / 41461.asm).
/// Maps `forge_or_cauldron_level` (`1 = Standard`, `2 = Gold`, `3 = Crystal`)
/// to `DICE_WEIGHTS` and selects quality `0..=3` from `random_unit` in `[0.0, 1.0)`.
pub fn roll_quality(forge_or_cauldron_level: u32, random_unit: f64) -> u32 {
    let Some(weights) = forge_or_cauldron_level
        .checked_sub(1)
        .and_then(|idx| DICE_WEIGHTS.get(idx as usize))
    else {
        return 0;
    };
    let mut r = random_unit.clamp(0.0, 0.999_999_999);
    for (i, &w) in weights.iter().enumerate() {
        let p = (w / 100.0) as f64;
        if r < p {
            return i as u32;
        }
        r -= p;
    }
    0
}

/// Native CraftingService::GetScrapResultFactor (41468.asm, 0x54c110).
/// `2` (Gacha) -> 0.25, `3` (Set) -> 1.0, otherwise (Crafting) -> 0.2.
pub fn scrap_result_factor(item_source: i32) -> f32 {
    match item_source {
        2 => SCRAP_LOOT_RATE_GACHA,
        3 => SCRAP_LOOT_RATE_SET,
        _ => SCRAP_LOOT_RATE_CRAFTING,
    }
}

/// Native CraftingService::ExecuteRerollCost (41456.asm, 0x547cd6) + GameConstantsBalancingData.
/// Single reroll costs 1 friendship_essence; multi-reroll costs 10; hard mode doubles cost.
pub fn reroll_crafting_cost(multi: bool, hard_mode: bool) -> (&'static str, u32) {
    let base = if multi { 10 } else { 1 };
    let mult = if hard_mode { 2 } else { 1 };
    ("friendship_essence", base * mult)
}

fn best_cost_for(key: &str, level: i32) -> Option<&'static CraftingCostRow> {
    COSTS
        .iter()
        .filter(|c| c.applied_item == key && c.level <= level.max(1))
        .max_by_key(|c| c.level)
        .or_else(|| {
            COSTS
                .iter()
                .filter(|c| c.applied_item == key)
                .min_by_key(|c| c.level)
        })
}

pub fn cost_for_recipe(recipe_id: &str, level: i32) -> Option<&'static CraftingCostRow> {
    let def = recipe(recipe_id)?;
    best_cost_for(def.result_id, level).or_else(|| best_cost_for(recipe_id, level))
}

/// Resolves a crafting material through `CRAFTING_ITEMS` (`CraftingItemBalancingData`)
/// to its base tier-1 material and scaled count, matching `CraftingService::GenerateScrapLoot` (`41465.asm`).
pub fn base_material(id: &str, amount: u32) -> Option<(&'static str, u32)> {
    let item = CRAFTING_ITEMS.iter().find(|c| c.id == id)?;
    if item.base_item_id.is_empty() {
        return Some((item.id, amount));
    }
    let scale = item.value_of_base_item.max(1) as u32;
    Some((item.base_item_id, amount.saturating_mul(scale)))
}

pub type ScrapMaterials = Vec<(&'static str, u32)>;

/// Computes the base scrap materials returned for scrapping `equipment_id` at `level`
/// from `item_source` (`0` = Crafting -> 20%, `1` = Gacha -> 25%, `2` = Set -> 100%).
pub fn generate_scrap_materials(
    equipment_id: &str,
    level: i32,
    item_source: i32,
) -> ScrapMaterials {
    let Some(cost) = best_cost_for(equipment_id, level) else {
        return Vec::new();
    };
    let factor = scrap_result_factor(item_source);
    let mut out: Vec<(&'static str, u32)> = Vec::new();
    for &(mat_id, amount) in cost.materials {
        if mat_id == "gold" {
            continue;
        }
        let scaled = ((amount as f32) * factor).floor() as u32;
        if scaled == 0 {
            continue;
        }
        let Some((resolved_id, resolved_amt)) = base_material(mat_id, scaled) else {
            continue;
        };
        if resolved_amt == 0 {
            continue;
        }
        if let Some(existing) = out.iter_mut().find(|(id, _)| *id == resolved_id) {
            existing.1 = existing.1.saturating_add(resolved_amt);
        } else {
            out.push((resolved_id, resolved_amt));
        }
    }
    out
}

/// Lucky Coin cost to upgrade `forge_leveled` or `cauldron_leveled` from `current_level`
/// (`BuyableShopOfferBalancingData`: `1 -> 2` = `125`, `2 -> 3` = `700`).
pub fn station_upgrade_cost(current_level: i32) -> Option<u32> {
    match current_level {
        1 => Some(125),
        2 => Some(700),
        _ => None,
    }
}

impl Profile {
    pub fn station_level(&self, station_id: &str) -> i32 {
        self.resources
            .get(station_id)
            .map_or(1, |s| s.level.clamp(1, 3))
    }

    pub fn upgrade_station(&mut self, station_id: &str) -> Result<i32, &'static str> {
        if !matches!(station_id, "forge_leveled" | "cauldron_leveled") {
            return Err("Unknown crafting station");
        }
        let current = self.station_level(station_id);
        let cost = station_upgrade_cost(current).ok_or("Station already at max level")?;
        let mut updated = self.clone();
        updated.resources.consume("lucky_coin", cost)?;
        let next = current + 1;
        updated.resources.set_level(station_id, next)?;
        *self = updated;
        Ok(next)
    }

    pub fn craft_item_rolled(
        &mut self,
        recipe_id: &str,
        roll: f64,
    ) -> Result<(&'static str, u32), &'static str> {
        let def = recipe(recipe_id).ok_or("Unknown crafting recipe")?;
        let is_equipment = EQUIPMENT.iter().any(|e| e.id == def.result_id);
        let station = if is_equipment {
            "forge_leveled"
        } else {
            "cauldron_leveled"
        };
        let station_level = self.station_level(station) as u32;
        let quality = roll_quality(station_level, roll);
        let product = self.craft_item_with_quality(recipe_id, quality)?;
        Ok((product, quality))
    }

    pub fn can_craft(&self, recipe_id: &str) -> Result<bool, &'static str> {
        let Some(stack) = self.resources.get(recipe_id) else {
            return Ok(false);
        };
        if stack.value == 0 {
            return Ok(false);
        }
        let Some(cost) = cost_for_recipe(recipe_id, stack.level) else {
            return Ok(false);
        };
        for &(mat_id, amount) in cost.materials {
            if mat_id == "gold" {
                if self.gold < amount {
                    return Ok(false);
                }
            } else if self.resources.get(mat_id).is_none_or(|s| s.value < amount) {
                return Ok(false);
            }
        }
        Ok(true)
    }

    /// Atomically consumes recipe materials + gold and grants the crafted product
    /// (equipment into `self.inventory`, or consumables/materials into `self.resources`).
    pub fn craft_item(&mut self, recipe_id: &str) -> Result<&'static str, &'static str> {
        self.craft_item_with_quality(recipe_id, 1)
    }

    /// Crafts an item with an explicit rolled `quality` (`0..=3`, e.g. from `roll_quality`).
    pub fn craft_item_with_quality(
        &mut self,
        recipe_id: &str,
        quality: u32,
    ) -> Result<&'static str, &'static str> {
        let def = recipe(recipe_id).ok_or("Unknown crafting recipe")?;
        let stack = self
            .resources
            .get(recipe_id)
            .filter(|s| s.value > 0)
            .ok_or("Crafting recipe is not owned")?;
        let cost =
            cost_for_recipe(recipe_id, stack.level).ok_or("Missing crafting cost data")?;
        let mut updated = self.clone();
        for &(mat_id, amount) in cost.materials {
            if mat_id == "gold" {
                if updated.gold < amount {
                    return Err("Not enough gold for crafting");
                }
                updated.gold -= amount;
            } else {
                updated.resources.consume(mat_id, amount)?;
            }
        }
        let amount = u32::try_from(def.result_amount).map_err(|_| "Invalid recipe output")?;
        if EQUIPMENT.iter().any(|eq| eq.id == def.result_id) {
            for _ in 0..amount {
                updated.inventory.add(
                    def.result_id,
                    EquipmentStats {
                        level: stack.level.max(1),
                        quality: quality.min(3),
                        ancient: false,
                        enchantment_level: 0,
                    },
                )?;
            }
        } else {
            updated
                .resources
                .deposit(def.result_id, amount, stack.level.max(1))?;
        }
        *self = updated;
        Ok(def.result_id)
    }

    /// Rerolls an owned gear item's quality (`0..=3`) using `friendship_essence`
    /// (`41456.asm` / `41464.asm` / `41460.asm`).
    pub fn reroll_gear_quality(
        &mut self,
        index: usize,
        forge_level: u32,
        random_unit: f64,
    ) -> Result<u32, &'static str> {
        if index >= self.inventory.items().len() {
            return Err("Equipment is not owned");
        }
        let (cost_id, cost_amt) = reroll_crafting_cost(false, false);
        let new_quality = roll_quality(forge_level, random_unit);
        let mut updated = self.clone();
        updated.resources.consume(cost_id, cost_amt)?;
        updated.inventory.set_quality(index, new_quality)?;
        *self = updated;
        Ok(new_quality)
    }

    /// Enchants an owned gear item using the recovered `EnchantingBalancingData`
    /// gold and shard costs (`levelrange0..=10`).
    pub fn enchant_gear_balanced(&mut self, index: usize) -> Result<usize, &'static str> {
        let gear = self
            .inventory
            .items()
            .get(index)
            .ok_or("Equipment is not owned")?;
        let def = crate::equipment::EQUIPMENT[gear.definition];
        let is_set = !def.set_item_skill.is_empty();
        let (gold_cost, shard_cost) =
            enchanting_cost(gear.state.enchantment_level, gear.state.level, is_set)
                .ok_or("Maximum enchantment reached")?;
        if self.gold < gold_cost {
            return Err("Not enough gold to enchant");
        }
        let mut updated = self.clone();
        updated.gold -= gold_cost;
        if shard_cost > 0 {
            updated.resources.consume("shard", shard_cost)?;
        }
        let next = updated.inventory.increment_enchantment(index)?;
        *self = updated;
        Ok(next)
    }
}

/// Returns `(gold_cost, shard_cost)` from `EnchantingBalancingData` for the next
/// enchantment rank above `enchantment_level`.
pub fn enchanting_cost(
    enchantment_level: usize,
    item_level: i32,
    is_set: bool,
) -> Option<(u32, u32)> {
    if enchantment_level + 1 >= crate::stats::ENCHANTMENT_BONUSES.len() {
        return None;
    }
    let lr = ((item_level.max(1) - 1) / 10).clamp(0, 10) as u32;
    let &(.., gold, shard) = ENCHANTING_COSTS
        .iter()
        .find(|&&(lvl, r, _, _)| lvl == enchantment_level as u32 && r == lr)?;
    Some((gold, if is_set { shard } else { 0 }))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn imported_recipes_and_costs_are_present() {
        assert_eq!(RECIPES.len(), 148);
        assert_eq!(COSTS.len(), 528);
        assert_eq!(ENCHANTING_COSTS.len(), 121);
        assert_eq!(enchanting_cost(0, 1, false), Some((10, 0)));
        assert_eq!(enchanting_cost(0, 1, true), Some((10, 1)));
        assert!(cost_for_recipe("recipe_potion_healing_00", 1).is_some());
        assert!(cost_for_recipe("recipe_weapon_red_sword_intro", 1).is_some());
    }

    #[test]
    fn balanced_enchanting_uses_gold_and_shards_for_set_items() {
        let mut profile = Profile {
            gold: 100,
            ..Default::default()
        };
        let rank = profile.enchant_gear_balanced(0).unwrap();
        assert_eq!(rank, 1);
        assert_eq!(profile.gold, 90);
    }

    #[test]
    fn craft_consumable_and_equipment_recipes_atomically() {
        let mut profile = Profile {
            gold: 100,
            resources: crate::resources::Resources::default(),
            ..Default::default()
        };
        profile
            .resources
            .deposit("recipe_potion_healing_00", 1, 1)
            .unwrap();
        assert!(!profile.can_craft("recipe_potion_healing_00").unwrap());
        assert!(profile.craft_item("recipe_potion_healing_00").is_err());
        assert_eq!(profile.gold, 100);

        profile
            .resources
            .deposit("ingredient_banana", 3, 1)
            .unwrap();
        profile
            .resources
            .deposit("ingredient_water", 2, 1)
            .unwrap();
        profile.resources.deposit("ingredient_vial", 2, 1).unwrap();
        assert!(profile.can_craft("recipe_potion_healing_00").unwrap());
        let product = profile.craft_item("recipe_potion_healing_00").unwrap();
        assert_eq!(product, "potion_healing_00");
        assert_eq!(profile.gold, 90);
        assert_eq!(
            profile.resources.get("potion_healing_00").unwrap().value,
            1
        );
        assert!(profile.resources.get("ingredient_banana").is_none());

        // Equipment recipe adds a new owned Gear instance into inventory.
        profile
            .resources
            .deposit("recipe_weapon_red_sword_intro", 1, 1)
            .unwrap();
        profile.resources.deposit("resource_stone", 5, 1).unwrap();
        profile.resources.deposit("resource_wood", 1, 1).unwrap();
        profile.resources.deposit("resource_flotsam", 1, 1).unwrap();
        let before_items = profile.inventory.items().len();
        let sword = profile
            .craft_item("recipe_weapon_red_sword_intro")
            .unwrap();
        assert_eq!(sword, "bird_weapon_red_sword_introwheel");
        assert_eq!(profile.inventory.items().len(), before_items + 1);
        assert_eq!(profile.gold, 80);
    }

    #[test]
    fn quality_strategy_matches_native_41460_41461_dice_weights() {
        assert_eq!(DICE_WEIGHTS[0], [17.0, 33.0, 33.0, 17.0]);
        assert_eq!(DICE_WEIGHTS[1], [0.0, 17.0, 50.0, 33.0]);
        assert_eq!(DICE_WEIGHTS[2], [0.0, 0.0, 50.0, 50.0]);

        // Standard (level 1): [0.17, 0.33, 0.33, 0.17]
        assert_eq!(roll_quality(1, 0.0), 0);
        assert_eq!(roll_quality(1, 0.20), 1);
        assert_eq!(roll_quality(1, 0.60), 2);
        assert_eq!(roll_quality(1, 0.90), 3);

        // Gold (level 2): [0.0, 0.17, 0.50, 0.33]
        assert_eq!(roll_quality(2, 0.10), 1);
        assert_eq!(roll_quality(2, 0.50), 2);
        assert_eq!(roll_quality(2, 0.80), 3);

        // Crystal (level 3): [0.0, 0.0, 0.50, 0.50]
        assert_eq!(roll_quality(3, 0.10), 2);
        assert_eq!(roll_quality(3, 0.60), 3);
        assert_eq!(roll_quality(4, 0.50), 0);
    }

    #[test]
    fn scrap_factor_and_reroll_quality_match_41468_and_41456() {
        assert!((scrap_result_factor(0) - 0.2).abs() < 1e-6);
        assert!((scrap_result_factor(2) - 0.25).abs() < 1e-6);
        assert!((scrap_result_factor(3) - 1.0).abs() < 1e-6);
        assert_eq!(reroll_crafting_cost(false, false), ("friendship_essence", 1));
        assert_eq!(reroll_crafting_cost(true, false), ("friendship_essence", 10));
        assert_eq!(reroll_crafting_cost(true, true), ("friendship_essence", 20));

        let mut profile = Profile::default();
        let start_fe = profile.resources.get("friendship_essence").unwrap().value;
        let q = profile.reroll_gear_quality(0, 3, 0.75).unwrap();
        assert_eq!(q, 3);
        assert_eq!(profile.inventory.items()[0].state.quality, 3);
        assert_eq!(
            profile.resources.get("friendship_essence").unwrap().value,
            start_fe - 1
        );
    }

    #[test]
    fn generate_scrap_materials_matches_41465_and_41468() {
        // Tier-3 crafting item resolves to its base tier-1 material * value_of_base_item.
        let tier3 = CRAFTING_ITEMS
            .iter()
            .find(|c| !c.base_item_id.is_empty() && c.value_of_base_item > 1)
            .expect("expected scaled crafting item in CRAFTING_ITEMS");
        assert_eq!(
            base_material(tier3.id, 3),
            Some((tier3.base_item_id, 3 * tier3.value_of_base_item as u32))
        );

        // Set item source (3 => 1.0x) returns non-empty base materials for a leveled weapon.
        let sample_cost = COSTS
            .iter()
            .find(|c| {
                c.materials
                    .iter()
                    .any(|&(m, amt)| m != "gold" && amt >= 5 && base_material(m, amt).is_some())
            })
            .expect("expected crafting cost row with scrapable material");
        let set_scrap = generate_scrap_materials(sample_cost.applied_item, sample_cost.level, 3);
        assert!(!set_scrap.is_empty());

        // Crafting source (0 => 0.20x) never exceeds set source (3 => 1.0x).
        let craft_scrap = generate_scrap_materials(sample_cost.applied_item, sample_cost.level, 0);
        let sum_set: u32 = set_scrap.iter().map(|&(_, a)| a).sum();
        let sum_craft: u32 = craft_scrap.iter().map(|&(_, a)| a).sum();
        assert!(sum_craft <= sum_set);
    }

    #[test]
    fn forge_and_cauldron_upgrades_cost_lucky_coins_and_shift_dice_tier() {
        let mut profile = Profile::default();
        assert_eq!(profile.station_level("forge_leveled"), 1);
        assert_eq!(profile.station_level("cauldron_leveled"), 1);
        assert_eq!(
            profile.upgrade_station("forge_leveled"),
            Err("Insufficient consumable quantity")
        );

        let start_lc = profile.resources.get("lucky_coin").map_or(0, |s| s.value);
        profile.resources.deposit("lucky_coin", 825, 1).unwrap();
        assert_eq!(profile.upgrade_station("forge_leveled"), Ok(2));
        assert_eq!(profile.station_level("forge_leveled"), 2);
        assert_eq!(profile.upgrade_station("forge_leveled"), Ok(3));
        assert_eq!(profile.station_level("forge_leveled"), 3);
        assert_eq!(
            profile.upgrade_station("forge_leveled"),
            Err("Station already at max level")
        );
        assert_eq!(
            profile.resources.get("lucky_coin").map_or(0, |s| s.value),
            start_lc
        );
        assert_eq!(Profile::decode(&profile.encode()), Ok(profile.clone()));

        // At Crystal Forge (level 3 => dice_tier 2), roll 0.0 yields quality 2 (never 0 or 1).
        profile.resources.deposit("resource_wood", 50, 1).unwrap();
        let (_, quality) = profile
            .craft_item_rolled("recipe_weapon_red_lance_01", 0.0)
            .unwrap();
        assert_eq!(quality, 2);
    }
}
