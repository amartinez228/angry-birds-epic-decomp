//! Recovered Arena/PvP objectives, Banner items (flags/frames/emblems),
//! and Event Mini-Campaigns from `analysis/unity/balancing.pb`.

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct PvpObjectiveDefinition {
    pub id: &'static str,
    pub requirement: &'static str,
    pub difficulty: &'static str,
    pub amount: i32,
    pub reward_points: i32,
}

#[derive(Clone, Copy, Debug, PartialEq)]
pub struct BannerItemDefinition {
    pub id: &'static str,
    pub item_type: i32,
    pub skill_id: &'static str,
    pub base_stat: i32,
    pub stat_per_level: f32,
    pub set_item_skill: &'static str,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct MiniCampaignDefinition {
    pub id: &'static str,
    pub hotspots: &'static [&'static str],
    pub collection_group: &'static str,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct EventBattleDefinition {
    pub hotspot_id: &'static str,
    pub battle_id: &'static str,
    pub background_asset_id: &'static str,
    pub music_id: &'static str,
    pub max_birds: usize,
    pub environmental_effects: &'static [(u8, &'static str)],
    pub waves: &'static [&'static [(&'static str, i32, i32)]],
}

pub type HotspotGate = (&'static str, &'static [(u8, u8, &'static str)]);

include!("arena_events_generated.rs");

pub fn hotspot_gate(hotspot_id: &str) -> &'static [(u8, u8, &'static str)] {
    HOTSPOT_GATES
        .iter()
        .find(|&&(id, _)| id == hotspot_id)
        .map_or(&[], |&(_, reqs)| reqs)
}

impl crate::Profile {
    /// Checks `HotspotBalancingData` `EnterRequirements` (`key_yellow`, `key_blue`, `key_red`,
    /// `unlock_pvp`, etc.) and `VisibleRequirements` (cross-branch solved hotspots).
    pub fn hotspot_requirements_met(&self, hotspot_id: &str) -> bool {
        hotspot_gate(hotspot_id)
            .iter()
            .all(|&(_field, req_type, req_name)| match req_type {
                2 => self.resources.get(req_name).is_some_and(|s| s.value > 0),
                15 => crate::ENCOUNTERS
                    .iter()
                    .position(|e| e.id == req_name)
                    .is_some_and(|idx| self.stars[idx] > 0),
                _ => true,
            })
    }
}

pub fn banner_item(id: &str) -> Option<&'static BannerItemDefinition> {
    BANNER_ITEMS.iter().find(|b| b.id == id)
}

pub fn pvp_objective(id: &str) -> Option<&'static PvpObjectiveDefinition> {
    PVP_OBJECTIVES.iter().find(|o| o.id == id)
}

pub fn mini_campaign(id: &str) -> Option<&'static MiniCampaignDefinition> {
    MINI_CAMPAIGNS.iter().find(|c| c.id == id)
}

pub fn event_battle(hotspot_id: &str) -> Option<&'static EventBattleDefinition> {
    EVENT_BATTLES.iter().find(|b| b.hotspot_id == hotspot_id)
}

pub fn pig_index(id: &str) -> Option<usize> {
    if let Some(idx) = crate::schedules::pig_index(id) {
        return Some(idx);
    }
    let base =
        crate::PIGS.len() + crate::chronicle_cave::CAVE_PIGS.len() + crate::schedules::DUNGEON_PIGS.len();
    EVENT_PIGS
        .iter()
        .position(|p| p.id == id)
        .map(|idx| base + idx)
}

pub fn spawn_event_wave(
    hotspot_id: &str,
    wave_index: usize,
    player_level: i32,
) -> Result<Vec<crate::Fighter>, &'static str> {
    let def = event_battle(hotspot_id).ok_or("Unknown Event Mini-Campaign battle")?;
    let wave = def.waves.get(wave_index).ok_or("Invalid event wave")?;
    let level = player_level.max(1);
    let pwr = crate::schedules::power_level(level);
    let hp_mult = 1.0 + pwr.hp_percent / 100.0;
    let atk_mult = 1.0 + pwr.attack_percent / 100.0;
    let enemies: Vec<crate::Fighter> = wave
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
    if enemies.is_empty() {
        return Err("Event wave yielded no pigs");
    }
    Ok(enemies)
}

#[derive(Clone, Debug)]
pub(crate) struct ArenaSetup {
    pub level: u32,
    pub flag: &'static str,
    pub frame: &'static str,
    pub emblem: &'static str,
}

impl crate::Battle {
    /// Spawns an Event Mini-Campaign battle by hotspot ID, scaled to the player's
    /// current level via `PowerLevelBalancingData`.
    pub fn new_event_battle(
        profile: &crate::Profile,
        hotspot_id: &str,
        seed: u64,
    ) -> Result<Self, &'static str> {
        let def = event_battle(hotspot_id).ok_or("Unknown Event Mini-Campaign battle")?;
        let mut battle = Self::new_with_party(profile, 0, def.max_birds.max(1), seed)?;
        battle.event_hotspot = Some(def.hotspot_id);
        battle.waves = def.waves.len().max(1) as u32;
        if battle.heroes.len() > def.max_birds {
            battle.heroes.truncate(def.max_birds);
        }
        battle.enemies = spawn_event_wave(def.hotspot_id, 0, profile.level() as i32)?;
        battle.apply_pig_passives();
        for &(faction, skill_id) in def.environmental_effects {
            if let Some(skill) = crate::SKILLS.iter().find(|s| s.id == skill_id).copied() {
                let (side, count) = if faction == 0 {
                    (crate::effects::Side::Birds, battle.heroes.len())
                } else {
                    (crate::effects::Side::Pigs, battle.enemies.len())
                };
                for idx in 0..count {
                    battle.apply_passive_skill(side, idx, skill);
                }
            }
        }
        Ok(battle)
    }

    /// Spawns an Arena/PvP battle against an opponent squad and Banner built from
    /// recovered `BannerItemBalancingData` flags, frames, and emblems.
    pub fn new_arena_pvp(
        profile: &crate::Profile,
        opponent_level: u32,
        banner_flag: &str,
        banner_frame: &str,
        banner_emblem: &str,
        seed: u64,
    ) -> Result<Self, &'static str> {
        let mut battle = Self::new_with_party(profile, 0, 3, seed)?;
        battle.arena = true;
        battle.waves = 1;
        let lvl = opponent_level.max(1) as i32;
        let pwr = crate::schedules::power_level(lvl);
        let hp_mult = 1.0 + pwr.hp_percent / 100.0;
        let atk_mult = 1.0 + pwr.attack_percent / 100.0;
        let flag = banner_item(banner_flag).ok_or("Unknown banner flag")?;
        let frame = banner_item(banner_frame).ok_or("Unknown banner frame")?;
        let emblem = banner_item(banner_emblem).ok_or("Unknown banner emblem")?;
        battle.arena_setup = Some(ArenaSetup {
            level: opponent_level,
            flag: flag.id,
            frame: frame.id,
            emblem: emblem.id,
        });
        let banner_hp =
            (flag.health_at_level(lvl) + frame.health_at_level(lvl) + emblem.health_at_level(lvl))
                .max(100);
        let mut enemies = vec![crate::Fighter {
            summed_heal_per_turn: 0.,
            gear: None,
            mastery_rank: 0,
            knocked_out: false,
            level: lvl,
            loot_rewarded: false,
            name: "Arena Banner".into(),
            bird: None,
            hat: 0,
            pig: Some(0),
            hp: banner_hp,
            max_hp: banner_hp,
            attack: 0,
            base_hp_f32: banner_hp as f32,
            base_attack_f32: 0.0,
            acted: false,
            death_passives_triggered: false,
            effects: crate::effects::Effects::default(),
            ai: crate::enemy::EnemyAi::default(),
        }];
        let squad = ["pig_knight", "pig_mage", "pig_rogue"];
        for (slot, pid) in squad.iter().enumerate() {
            let idx = pig_index(pid).unwrap_or(slot % crate::PIGS.len());
            let pig = crate::pig_def(idx);
            let stats = pig.character_stats(lvl);
            let hp_f32 = (stats.health * hp_mult).max(1.0);
            let atk_f32 = (stats.attack * atk_mult).max(0.0);
            let max_hp = (hp_f32.round_ties_even() as i32).max(1);
            enemies.push(crate::Fighter {
                summed_heal_per_turn: 0.,
                gear: None,
                mastery_rank: 0,
                knocked_out: false,
                level: lvl,
                loot_rewarded: false,
                name: format!("Rival {}", pig.name),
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
            });
        }
        battle.enemies = enemies;
        battle.apply_pig_passives();
        for skill_id in [flag.skill_id, frame.skill_id, emblem.skill_id] {
            if !skill_id.is_empty() {
                if let Some(skill) = crate::SKILLS.iter().find(|s| s.id == skill_id).copied() {
                    battle.apply_passive_skill(crate::effects::Side::Pigs, 0, skill);
                }
            }
        }
        Ok(battle)
    }
}

impl BannerItemDefinition {
    pub fn health_at_level(&self, level: i32) -> i32 {
        let lvl = level.max(1) - 1;
        (self.base_stat as f32 + self.stat_per_level * lvl as f32).round_ties_even() as i32
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn arena_and_event_tables_load_and_link_skills() {
        assert_eq!(PVP_OBJECTIVES.len(), 111);
        assert_eq!(BANNER_ITEMS.len(), 484);
        assert_eq!(MINI_CAMPAIGNS.len(), 11);

        let emblem = banner_item("banner_emblem_00").unwrap();
        assert_eq!(emblem.skill_id, "banner_emblem_resilience");
        assert!(emblem.health_at_level(1) >= 75);
        assert!(emblem.health_at_level(10) > emblem.health_at_level(1));

        for item in BANNER_ITEMS {
            if !item.skill_id.is_empty() {
                assert!(
                    crate::SKILLS.iter().any(|s| s.id == item.skill_id),
                    "missing banner skill {}",
                    item.skill_id
                );
            }
        }
    }

    #[test]
    fn event_mini_campaign_and_arena_pvp_battles_spawn_and_claim() {
        let mut profile = crate::Profile::default();
        assert_eq!(EVENT_BATTLES.len(), 229);
        for eb in EVENT_BATTLES {
            let b = crate::Battle::new_event_battle(&profile, eb.hotspot_id, 42).unwrap();
            assert!(!b.enemies.is_empty());
        }

        let mut ev =
            crate::Battle::new_event_battle(&profile, "hotspot_01_jungle_battle", 99).unwrap();
        for enemy in &mut ev.enemies {
            enemy.hp = 0;
        }
        ev.resolve();
        assert_eq!(ev.outcome, crate::Outcome::Won);
        ev.claim(&mut profile).unwrap();

        let mut pvp = crate::Battle::new_arena_pvp(
            &profile,
            5,
            "banner_flag_set_01",
            "banner_tip_l1_q1_s1",
            "banner_emblem_00",
            77,
        )
        .unwrap();
        assert!(pvp.arena);
        assert_eq!(pvp.heroes.len(), 3);
        assert_eq!(pvp.enemies.len(), 4);
        assert_eq!(pvp.enemies[0].name, "Arena Banner");
        pvp.heroes[0].hp = 0;
        pvp.heroes[0].knocked_out = true;
        pvp.round = 3;
        pvp.revive_pvp_knockouts();
        assert!(pvp.heroes[0].alive() && !pvp.heroes[0].knocked_out);

        // Destroying only the Arena Banner immediately wins Arena PvP.
        pvp.enemies[0].hp = 0;
        pvp.resolve();
        assert_eq!(pvp.outcome, crate::Outcome::Won);
        pvp.claim(&mut profile).unwrap();

        assert_eq!(HOTSPOT_GATES.len(), 89);
        assert!(!profile.hotspot_requirements_met("hotspot_018_01_piggate_yellow"));
        profile.resources.deposit("key_yellow", 1, 1).unwrap();
        assert!(profile.hotspot_requirements_met("hotspot_018_01_piggate_yellow"));
        assert!(!profile.hotspot_requirements_met("hotspot_006_01_battleground"));
        profile.stars[37] = 1;
        assert!(profile.hotspot_requirements_met("hotspot_006_01_battleground"));
    }
}
