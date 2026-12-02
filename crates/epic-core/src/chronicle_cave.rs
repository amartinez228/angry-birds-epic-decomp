//! Recovered Chronicle Cave floors, hotspots, battles, and participant wave tables
//! from `analysis/unity/balancing.pb` (`ChronicleCave*BalancingData`).
use crate::loot::{self, LootItem, LootRandom};

#[derive(Clone, Copy, Debug)]
pub struct CaveFloorDefinition {
    pub index: u32,
    pub boss_id: &'static str,
    pub env_effect: &'static str,
    pub hotspots: &'static [&'static str],
}

#[derive(Clone, Copy, Debug)]
pub struct CaveHotspotDefinition {
    pub id: &'static str,
    pub hotspot_type: i32,
    pub battle_ids: &'static [&'static str],
    pub zone_id: &'static str,
}

#[derive(Clone, Copy, Debug)]
pub struct CaveBattleDefinition {
    pub id: &'static str,
    pub base_level: i32,
    pub waves: &'static [&'static str],
    pub wheel_id: &'static str,
    pub additional: &'static [(&'static str, i32)],
    pub background_id: &'static str,
    pub music_id: &'static str,
    pub power_level_id: &'static str,
    pub max_birds: i32,
}

#[derive(Clone, Copy, Debug)]
pub struct CaveWaveTable {
    pub id: &'static str,
    pub entries: &'static [(&'static str, f32)],
}

include!("chronicle_cave_generated.rs");

pub fn floor(index: usize) -> Option<&'static CaveFloorDefinition> {
    FLOORS.get(index)
}

pub fn hotspot(id: &str) -> Option<&'static CaveHotspotDefinition> {
    HOTSPOTS.iter().find(|h| h.id == id)
}

pub fn battle(id: &str) -> Option<&'static CaveBattleDefinition> {
    BATTLES.iter().find(|b| b.id == id)
}

pub fn wave_table(id: &str) -> Option<&'static CaveWaveTable> {
    WAVE_TABLES.iter().find(|w| w.id == id)
}

pub fn pig_index(id: &str) -> Option<usize> {
    if let Some(idx) = crate::PIGS.iter().position(|p| p.id == id) {
        return Some(idx);
    }
    CAVE_PIGS
        .iter()
        .position(|p| p.id == id)
        .map(|idx| crate::PIGS.len() + idx)
}

pub fn floor_battles(floor_index: usize) -> Vec<&'static CaveBattleDefinition> {
    let Some(f) = floor(floor_index) else {
        return Vec::new();
    };
    f.hotspots
        .iter()
        .filter_map(|hs_id| hotspot(hs_id))
        // Native HotspotType::Battle is1. Node links may retain placeholder
        // battle IDs, but they are entrance/exit traversal points.
        .filter(|hs| hs.hotspot_type == 1)
        .flat_map(|hs| hs.battle_ids.iter().copied())
        .filter_map(battle)
        .collect()
}

/// Draws `count` pigs from `wave_id` using the recovered `ChronicleCaveBattleParticipantTable`
/// probability weights.
pub fn roll_wave_pigs(
    wave_id: &str,
    count: usize,
    random: &mut impl LootRandom,
) -> Vec<&'static str> {
    let Some(table) = wave_table(wave_id) else {
        return Vec::new();
    };
    let total_weight: f32 = table
        .entries
        .iter()
        .map(|&(_, w)| w.max(0.0))
        .sum();
    if total_weight <= 0.0 || table.entries.is_empty() {
        return Vec::new();
    }
    let mut out = Vec::with_capacity(count);
    for _ in 0..count {
        let mut draw = random.value() * total_weight;
        let mut chosen = table.entries[0].0;
        for &(pig_id, weight) in table.entries {
            let w = weight.max(0.0);
            if draw <= w {
                chosen = pig_id;
                break;
            }
            draw -= w;
        }
        out.push(chosen);
    }
    out
}

pub fn roll_cave_wheel(
    battle_id: &str,
    stars: u8,
    level: i32,
    random: &mut impl LootRandom,
) -> Result<Vec<LootItem>, &'static str> {
    if !(1..=3).contains(&stars) || level < 1 {
        return Err("Invalid cave stars or level");
    }
    let b = battle(battle_id).ok_or("Unknown Chronicle Cave battle")?;
    if b.wheel_id.is_empty() {
        return Ok(Vec::new());
    }
    let table = loot::TABLES
        .iter()
        .find(|row| row.id == b.wheel_id)
        .ok_or("Missing Chronicle Cave loot wheel")?;
    let rolled = loot::roll_with_wheel_table(
        table.kind,
        table.entries,
        stars as i32,
        level,
        None,
        random,
    )
    .map_err(|_| "Chronicle Cave wheel evaluation failed")?;
    Ok(rolled.items)
}

impl crate::Battle {
    /// Spawns a live Chronicle Cave encounter for `floor` (`0..26`) and `node` (`0..`).
    /// Each wave draws participants from `ChronicleCaveBattleParticipantTableBalancingData`
    /// and scaled by `PowerLevelBalancingData` for the cave battle's `base_level`.
    pub fn new_chronicle_cave(
        profile: &crate::Profile,
        floor: usize,
        node: usize,
        seed: u64,
    ) -> Result<Self, &'static str> {
        let battles = floor_battles(floor);
        let cave_battle = *battles.get(node).ok_or("Unknown Chronicle Cave battle node")?;
        if cave_battle.waves.is_empty() {
            return Err("Chronicle Cave battle has no waves");
        }
        // Validate later waves before creating a live battle so progression
        // cannot silently fall back to the tutorial encounter or drop pigs.
        for &wave_id in cave_battle.waves {
            let table = wave_table(wave_id).ok_or("Missing Chronicle Cave wave table")?;
            if table.entries.is_empty()
                || !table.entries.iter().any(|&(_, weight)| weight > 0.)
                || table.entries.iter().any(|&(id, weight)|
                    !weight.is_finite() || weight < 0. || pig_index(id).is_none())
            {
                return Err("Invalid Chronicle Cave participant table");
            }
        }
        let mut battle =
            Self::new_with_party(profile, 0, cave_battle.max_birds.max(1) as usize, seed)?;
        battle.cave = Some((floor, node));
        battle.waves = cave_battle.waves.len() as u32;
        battle.spawn_cave_wave()?;
        Ok(battle)
    }

    pub(crate) fn spawn_cave_wave(&mut self) -> Result<(), &'static str> {
        let (floor, node) = self.cave.ok_or("Not a Chronicle Cave battle")?;
        let battles = floor_battles(floor);
        let cave_battle = *battles.get(node).ok_or("Unknown Chronicle Cave battle node")?;
        let wave_id = *cave_battle.waves.get(self.wave as usize - 1)
            .ok_or("Unknown Chronicle Cave wave")?;
        let pig_ids = roll_wave_pigs(wave_id, 3, &mut self.cave_random);
        if pig_ids.is_empty() {
            return Err("Chronicle Cave wave yielded no pigs");
        }
        let pwr = crate::schedules::power_level(cave_battle.base_level);
        let hp_mult = 1.0 + pwr.hp_percent / 100.0;
        let atk_mult = 1.0 + pwr.attack_percent / 100.0;
        self.enemies = pig_ids
            .into_iter()
            .map(|pid| {
                let idx = pig_index(pid).ok_or("Unknown Chronicle Cave pig")?;
                let pig = crate::pig_def(idx);
                let stats = pig.character_stats(cave_battle.base_level.max(1));
                let hp_f32 = (stats.health * hp_mult).max(1.0);
                let atk_f32 = (stats.attack * atk_mult).max(0.0);
                let max_hp = (hp_f32.round_ties_even() as i32).max(1);
                Ok(crate::Fighter {
                    summed_heal_per_turn: 0.,
                    gear: None,
                    mastery_rank: 0,
                    knocked_out: false,
                    level: cave_battle.base_level.max(1),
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
            .collect::<Result<Vec<_>, &'static str>>()?;
        if self.enemies.is_empty() {
            return Err("Chronicle Cave pigs could not be resolved");
        }
        self.apply_pig_passives();
        if let Some(env_id) = crate::chronicle_cave::floor(floor)
            .map(|f| f.env_effect)
            .filter(|id| !id.is_empty())
        {
            if let Some(skill) = crate::SKILLS.iter().find(|s| s.id == env_id).copied() {
                let (side, count) = match skill.template {
                    "ReduceDamageReceivedDelayed"
                    | "ReflectDelayed"
                    | "IncreaseDamageDelayed"
                    | "ImmunityToPurge"
                    | "ImmunityToTaunt"
                    | "SummonCombatantDelayed" => (crate::effects::Side::Pigs, self.enemies.len()),
                    _ if self.wave == 1 => (crate::effects::Side::Birds, self.heroes.len()),
                    _ => (crate::effects::Side::Birds, 0),
                };
                for idx in 0..count {
                    self.apply_passive_skill(side, idx, skill);
                }
            }
        }
        Ok(())
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::loot::SeededLoot;

    #[test]
    fn cave_selection_excludes_traversal_nodes_with_placeholder_battle_ids() {
        let mut count = 0;
        for floor in FLOORS {
            let expected: Vec<_> = floor.hotspots.iter()
                .filter_map(|id| hotspot(id))
                .filter(|node| node.hotspot_type == 1)
                .flat_map(|node| node.battle_ids.iter().copied()).collect();
            let actual: Vec<_> = floor_battles(floor.index as usize).iter().map(|b| b.id).collect();
            assert_eq!(actual, expected);
            count += actual.len();
        }
        assert_eq!(count, 520);
        assert_eq!(HOTSPOTS.iter().filter(|h| h.hotspot_type == 3).map(|h| h.battle_ids.len()).sum::<usize>(), 51);
        assert!(floor_battles(FLOORS.len()).is_empty());
    }

    #[test]
    fn every_cave_wave_uses_its_table_and_continues_the_seeded_draws() {
        let profile = crate::Profile::default();
        for floor_index in 0..FLOORS.len() {
            for (node, definition) in floor_battles(floor_index).iter().enumerate() {
                let seed = 0xCAFE_0000 + (floor_index * 1000 + node) as u64;
                let mut battle = crate::Battle::new_chronicle_cave(&profile, floor_index, node, seed).unwrap();
                let mut expected_rng = SeededLoot::new(seed ^ 0x4341_5645_5f50_4947);
                assert_eq!(battle.waves as usize, definition.waves.len());
                for (index, &table) in definition.waves.iter().enumerate() {
                    if index > 0 {
                        battle.wave += 1;
                        battle.spawn_wave();
                    }
                    let expected = roll_wave_pigs(table, 3, &mut expected_rng);
                    let actual: Vec<_> = battle.enemies.iter().map(|enemy| crate::pig_def(enemy.pig.unwrap()).id).collect();
                    assert_eq!(actual, expected, "{} wave{}", definition.id, index + 1);
                    assert!(battle.enemies.iter().all(|e| e.level == definition.base_level.max(1) && !e.loot_rewarded && !e.acted));
                }
            }
        }
    }

    #[test]
    fn clearing_a_cave_wave_keeps_the_party_and_wins_only_after_the_last() {
        let definitions = floor_battles(0);
        let node = definitions.iter().position(|b| b.waves.len() > 1).unwrap();
        let mut battle = crate::Battle::new_chronicle_cave(&crate::Profile::default(), 0, node, 77).unwrap();
        battle.heroes[0].hp = 1;
        battle.rage = 43;
        let expected_hp: Vec<_> = battle.heroes.iter().map(|h| h.hp).collect();
        let mut cloned = battle.clone();
        for wave in 1..=battle.waves {
            assert_eq!(battle.wave, wave);
            assert_eq!(battle.outcome, crate::Outcome::Active);
            for fighter in &mut battle.enemies { fighter.hp = 0; }
            for fighter in &mut cloned.enemies { fighter.hp = 0; }
            battle.resolve();
            cloned.resolve();
            assert_eq!(battle.heroes.iter().map(|h| h.hp).collect::<Vec<_>>(), expected_hp);
            assert_eq!(battle.rage, 43);
            assert_eq!(battle.enemies.iter().map(|e| e.pig).collect::<Vec<_>>(), cloned.enemies.iter().map(|e| e.pig).collect::<Vec<_>>());
            assert_eq!(battle.outcome, if wave == battle.waves { crate::Outcome::Won } else { crate::Outcome::Active });
        }
    }

    #[test]
    fn chronicle_cave_tables_are_complete_and_linked() {
        assert_eq!(FLOORS.len(), 26);
        assert_eq!(HOTSPOTS.len(), 312);
        assert_eq!(BATTLES.len(), 524);
        assert_eq!(WAVE_TABLES.len(), 1895);

        for f in FLOORS {
            assert_eq!(f.hotspots.len(), 12);
            for &hs_id in f.hotspots {
                assert!(hotspot(hs_id).is_some(), "missing hotspot {hs_id}");
            }
        }
        for b in BATTLES {
            if b.id.starts_with("battle_cc_") {
                for &w_id in b.waves {
                    assert!(wave_table(w_id).is_some(), "missing wave table {w_id}");
                }
            }
            if !b.wheel_id.is_empty() {
                assert!(
                    loot::TABLES.iter().any(|t| t.id == b.wheel_id),
                    "missing cave wheel {}",
                    b.wheel_id
                );
            }
        }
    }

    #[test]
    fn cave_floor_zero_resolves_battles_waves_and_wheels() {
        let battles = floor_battles(0);
        assert!(battles.len() >= 10);
        let mut rng = SeededLoot::new(42);
        let pigs = roll_wave_pigs(battles[0].waves[0], 3, &mut rng);
        assert_eq!(pigs.len(), 3);
        let loot = roll_cave_wheel(battles[0].id, 3, 20, &mut rng).unwrap();
        assert!(!loot.is_empty());
    }

    #[test]
    fn battle_new_chronicle_cave_spawns_cave_pigs_and_runs_combat() {
        let profile = crate::Profile::default();
        let mut battle = crate::Battle::new_chronicle_cave(&profile, 0, 1, 77).unwrap();
        assert_eq!(battle.enemies.len(), 3);
        for enemy in &battle.enemies {
            let idx = enemy.pig.unwrap();
            assert!(!crate::pig_def(idx).id.is_empty());
        }
        battle.act(0, crate::Action::Attack(0)).unwrap();
    }
}
