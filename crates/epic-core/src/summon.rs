//! Weighted pig summoning tables for `SummonCombatant` (`38778.asm` / `40919.asm`).
use crate::{effects::Effects, enemy::EnemyAi, Battle, Fighter, PIGS};

pub(crate) struct SummonEntry {
    pub pig_id: &'static str,
    pub weight: f32,
}

pub(crate) struct SummonTable {
    pub id: &'static str,
    pub entries: &'static [SummonEntry],
}

pub(crate) const SUMMON_TABLES: &[SummonTable] = &[
    SummonTable {
        id: "summon_ninja",
        entries: &[SummonEntry {
            pig_id: "pig_ninja_bowman",
            weight: 1.0,
        }],
    },
    SummonTable {
        id: "summon_pigmies_forest",
        entries: &[SummonEntry {
            pig_id: "pig_pigmies_forest",
            weight: 1.0,
        }],
    },
    SummonTable {
        id: "summon_pigmies_ice",
        entries: &[SummonEntry {
            pig_id: "pig_pigmies_ice",
            weight: 1.0,
        }],
    },
    SummonTable {
        id: "summon_pigmies_shooters",
        entries: &[SummonEntry {
            pig_id: "pig_pigmies_shooters",
            weight: 1.0,
        }],
    },
    SummonTable {
        id: "summon_pirate",
        entries: &[
            SummonEntry {
                pig_id: "pig_pirate_matey",
                weight: 5.0,
            },
            SummonEntry {
                pig_id: "pig_pirate_pirate",
                weight: 1.0,
            },
        ],
    },
    SummonTable {
        id: "summon_pirate_boss",
        entries: &[
            SummonEntry {
                pig_id: "pig_pirate_matey",
                weight: 5.0,
            },
            SummonEntry {
                pig_id: "pig_pirate_pirate",
                weight: 1.0,
            },
        ],
    },
    SummonTable {
        id: "summon_rogues",
        entries: &[SummonEntry {
            pig_id: "pig_minion_rogue",
            weight: 1.0,
        }],
    },
    SummonTable {
        id: "summon_turban",
        entries: &[SummonEntry {
            pig_id: "pig_minion_turban",
            weight: 1.0,
        }],
    },
    SummonTable {
        id: "summon_undead",
        entries: &[
            SummonEntry {
                pig_id: "pig_zombie_zombie",
                weight: 5.0,
            },
            SummonEntry {
                pig_id: "pig_zombie_stinky",
                weight: 2.0,
            },
            SummonEntry {
                pig_id: "pig_ghost_ghost",
                weight: 5.0,
            },
            SummonEntry {
                pig_id: "pig_ghost_willowhisp",
                weight: 3.0,
            },
            SummonEntry {
                pig_id: "pig_ghost_poltergeist",
                weight: 2.0,
            },
            SummonEntry {
                pig_id: "pig_ghost_shipkobold",
                weight: 2.0,
            },
        ],
    },
    SummonTable {
        id: "summon_undead_02",
        entries: &[
            SummonEntry {
                pig_id: "pig_zombie_zombie",
                weight: 1.0,
            },
            SummonEntry {
                pig_id: "pig_zombie_mummy",
                weight: 1.0,
            },
            SummonEntry {
                pig_id: "pig_zombie_stinky",
                weight: 1.0,
            },
        ],
    },
    SummonTable {
        id: "summon_undead_boss01",
        entries: &[
            SummonEntry {
                pig_id: "pig_ghost_ghost",
                weight: 1.0,
            },
            SummonEntry {
                pig_id: "pig_ghost_shipkobold",
                weight: 1.0,
            },
        ],
    },
    SummonTable {
        id: "summon_undead_boss02",
        entries: &[
            SummonEntry {
                pig_id: "pig_ghost_ghost",
                weight: 1.0,
            },
            SummonEntry {
                pig_id: "pig_ghost_shipkobold",
                weight: 1.0,
            },
        ],
    },
];

pub const ENV_SUMMON_TABLES: &[(u32, &[SummonEntry])] = &[
    (1, &[SummonEntry { pig_id: "pig_bomb_dud", weight: 1.0 }]),
    (2, &[SummonEntry { pig_id: "pig_bomb_royal", weight: 1.0 }]),
    (3, &[SummonEntry { pig_id: "pig_bomb_heal", weight: 1.0 }]),
    (4, &[SummonEntry { pig_id: "pig_ghost_spirit", weight: 1.0 }]),
    (5, &[SummonEntry { pig_id: "pig_bomb_royal_01", weight: 1.0 }]),
    (6, &[SummonEntry { pig_id: "pig_bomb_heal_02", weight: 1.0 }]),
    (7, &[SummonEntry { pig_id: "pig_bomb_royal", weight: 1.0 }, SummonEntry { pig_id: "pig_bomb_heal_02", weight: 1.0 }]),
    (8, &[SummonEntry { pig_id: "pig_bomb_royal", weight: 1.0 }, SummonEntry { pig_id: "pig_bomb_heal_02", weight: 1.0 }, SummonEntry { pig_id: "pig_bomb_dud", weight: 100.0 }]),
    (9, &[SummonEntry { pig_id: "pig_ninja_black", weight: 1.0 }, SummonEntry { pig_id: "pig_ninja_bowman", weight: 1.0 }, SummonEntry { pig_id: "pig_ninja_red", weight: 1.0 }, SummonEntry { pig_id: "pig_bomb_ninja", weight: 100.0 }]),
    (10, &[SummonEntry { pig_id: "pig_bomb_royal", weight: 1.0 }, SummonEntry { pig_id: "pig_bomb_royal_02", weight: 1.0 }]),
    (11, &[SummonEntry { pig_id: "pig_bomb_royal_02_fat", weight: 1.0 }]),
    (20, &[SummonEntry { pig_id: "pig_minion_stickpig", weight: 1.0 }, SummonEntry { pig_id: "pig_minion_rogue", weight: 1.0 }, SummonEntry { pig_id: "pig_minion_guard", weight: 1.0 }, SummonEntry { pig_id: "pig_minion_turban", weight: 1.0 }, SummonEntry { pig_id: "pig_minion_snowpig", weight: 1.0 }, SummonEntry { pig_id: "pig_minion_snowpig_small", weight: 1.0 }, SummonEntry { pig_id: "pig_pigmies_forest_small", weight: 1.0 }]),
    (21, &[SummonEntry { pig_id: "pig_minion_phat_loot", weight: 1.0 }, SummonEntry { pig_id: "pig_minion_elf", weight: 1.0 }]),
    (22, &[SummonEntry { pig_id: "pig_drone_red_fiery", weight: 1.0 }, SummonEntry { pig_id: "pig_drone_yellow_hasty", weight: 1.0 }, SummonEntry { pig_id: "pig_drone_white_crafty", weight: 1.0 }, SummonEntry { pig_id: "pig_drone_black_sneaky", weight: 1.0 }, SummonEntry { pig_id: "pig_drone_blue_frosty", weight: 1.0 }]),
    (23, &[SummonEntry { pig_id: "pig_bomb_firecrackers", weight: 1.0 }]),
    (24, &[SummonEntry { pig_id: "pig_drone_tinker", weight: 2.0 }, SummonEntry { pig_id: "pig_drone_red_hunter", weight: 1.0 }, SummonEntry { pig_id: "pig_drone_white_hunter", weight: 1.0 }, SummonEntry { pig_id: "pig_drone_black_hunter", weight: 1.0 }]),
    (25, &[SummonEntry { pig_id: "pig_tentacle_a", weight: 1.0 }, SummonEntry { pig_id: "pig_tentacle_b", weight: 1.0 }]),
    (26, &[SummonEntry { pig_id: "pig_tentacle_a_hard", weight: 1.0 }, SummonEntry { pig_id: "pig_tentacle_b_hard", weight: 1.0 }]),
];

impl Battle {
    /// Spawns up to `count` weighted pigs from the matching `summon_*` table,
    /// capped at 6 living enemies on the field (`40919.asm`).
    pub(crate) fn execute_summon_combatant(
        &mut self,
        caster: usize,
        skill: crate::SkillDefinition,
    ) {
        let Some(&(table_id, raw_count)) = skill
            .parameters
            .iter()
            .find(|(k, _)| k.starts_with("summon_"))
        else {
            return;
        };
        let count = (raw_count.max(0.) as usize).max(1);
        self.execute_summon_table_id(caster, table_id, count);
    }

    pub(crate) fn execute_summon_table_id(
        &mut self,
        caster: usize,
        table_id: &str,
        count: usize,
    ) {
        let Some(table) = SUMMON_TABLES.iter().find(|t| t.id == table_id) else {
            return;
        };
        let level = self.enemies[caster].level;
        self.spawn_from_entries(level, table.entries, count);
    }

    pub(crate) fn execute_summon_table_index(
        &mut self,
        caster: usize,
        table_index: u32,
        count: usize,
    ) {
        let Some(&(_, entries)) = ENV_SUMMON_TABLES.iter().find(|&&(id, _)| id == table_index)
        else {
            return;
        };
        let level = self.enemies.get(caster).map_or(1, |e| e.level);
        self.spawn_from_entries(level, entries, count.max(1));
    }

    fn spawn_from_entries(&mut self, level: i32, entries: &[SummonEntry], count: usize) {
        let total_weight: f32 = entries.iter().map(|e| e.weight.max(0.)).sum();
        if total_weight <= 0. {
            return;
        }

        for _ in 0..count {
            let living = self.enemies.iter().filter(|e| e.alive()).count();
            if living >= 6 {
                break;
            }
            let sample = (self.random_index(1_000_000) as f32 / 1_000_000.) * total_weight;
            let mut acc = sample;
            let mut chosen = entries[0].pig_id;
            for entry in entries {
                acc -= entry.weight.max(0.);
                if acc <= 0. {
                    chosen = entry.pig_id;
                    break;
                }
            }
            if let Some(pig_idx) = PIGS.iter().position(|p| p.id == chosen) {
                let pig = PIGS[pig_idx];
                let stats = pig.character_stats(level);
                let max_hp = (stats.health as i32).max(1);
                self.enemies.push(Fighter {
                    summed_heal_per_turn: 0.,
                    gear: None,
                    mastery_rank: 0,
                    knocked_out: false,
                    level,
                    loot_rewarded: true,
                    name: pig.name.into(),
                    bird: None,
                    hat: 0,
                    pig: Some(pig_idx),
                    hp: max_hp,
                    max_hp,
                    attack: (stats.attack as i32).max(0),
                    base_hp_f32: stats.health,
                    base_attack_f32: stats.attack,
                    acted: false,
                    death_passives_triggered: false,
                    effects: Effects::default(),
                    ai: EnemyAi::default(),
                });
            }
        }
    }
}
