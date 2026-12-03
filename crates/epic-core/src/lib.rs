//! Deterministic, renderer-independent reconstruction prototype.
//! Catalog, class links, skill coefficients and skin bonuses are recovered data.
//! Original base-stat formulas are in stats; XP/inventory progression, enemy
//! difficulty, status timing and incomplete templates remain provisional.

mod attack_damage;
pub mod arena_events;
mod chain_spray;
mod class_actions;
pub mod collateral;
pub mod combat_events;
mod combat_math;
mod rage;
pub mod effects;
pub mod equipment;
pub mod inventory;
pub mod metadata;
mod support_healing;
use effects::{EffectKind, Effects, PeriodicApplyKind, Side, Source};
#[cfg(test)]
mod campaign_sweep_tests;
#[cfg(test)]
mod retry_tests;
#[cfg(test)]
mod class_attack_tests;
pub mod defeat_rewards;
pub mod enemy;
pub mod loot;
pub mod mastery;
pub mod progression;
pub mod chronicle_cave;
pub mod crafting;
pub mod resources;
pub mod retaliation;
pub mod revival;
mod revive_on_death;
pub mod schedules;
pub mod scoring;
pub mod stats;
mod summon;
pub mod victory_rewards;
use retaliation::Retaliation;

pub use campaign::pig_def;
pub const BIRD_NAMES: [&str; 5] = ["Red", "Chuck", "Matilda", "Bomb", "The Blues"];
pub mod campaign;
pub use campaign::{ENCOUNTERS, PIGS, STAGE_NAMES};

#[derive(Clone, Copy, Debug)]
pub struct SkillDefinition {
    pub id: &'static str,
    pub name: &'static str,
    pub template: &'static str,
    /// Original signed duration; -1 denotes a persistent/passive effect.
    pub duration: i32,
    pub parameters: &'static [(&'static str, f32)],
    /// Original SkillTargetTypes and PigTargetingBehavior numeric values.
    pub target_type: u32,
    pub targeting: u32,
    pub target_self: bool,
}
impl SkillDefinition {
    pub fn has_parameter(&self, name: &str) -> bool {
        self.parameters.iter().any(|(key, _)| *key == name)
    }
    pub fn parameter(&self, name: &str, default: f32) -> f32 {
        self.parameters
            .iter()
            .find(|(key, _)| *key == name)
            .map(|(_, value)| *value)
            .unwrap_or(default)
    }
}
#[derive(Clone, Copy, Debug)]
pub struct Hat {
    pub id: &'static str,
    pub name: &'static str,
    pub bird: usize,
    pub price: u32,
    pub class_id: &'static str,
    pub asset_id: &'static str,
    pub bonus_hp_percent: f32,
    pub bonus_damage_percent: f32,
    pub attack: usize,
    pub support: usize,
    pub passive_skill_id: &'static str,
}
include!("catalog_generated.rs");

// The original prototype's exact ordering, for lossless v1 ownership migration.
const LEGACY_HATS: [&str; 30] = [
    "skin_knight",
    "skin_guardian",
    "skin_samurai",
    "skin_avenger",
    "skin_paladin",
    "skin_stoneguard",
    "skin_mage",
    "skin_lightningbird",
    "skin_rainbird",
    "skin_wizard",
    "skin_thunderbird",
    "skin_illusionist",
    "skin_cleric",
    "skin_druid",
    "skin_princess",
    "skin_bard",
    "skin_priest",
    "skin_witch",
    "skin_pirate",
    "skin_cannoneer",
    "skin_berserk",
    "skin_captn",
    "skin_seadog",
    "skin_winterfighter",
    "skin_tricksters",
    "skin_rogues",
    "skin_marksmen",
    "skin_skulkers",
    "skin_treasurehunters",
    "skin_spies",
];
fn hat_index(id: &str) -> Result<usize, &'static str> {
    HATS.iter()
        .position(|hat| hat.id == id)
        .ok_or("Unknown saved hat ID")
}
fn percent(value: i32, multiplier: f32) -> i32 {
    (value as f32 * multiplier / 100.).round() as i32
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Profile {
    pub gold: u32,
    /// Original per-level residual XP and player level (save version 4+).
    pub experience: progression::Experience,
    /// Original full-party revive entitlement, persisted since save version 5.
    pub first_revive_used: bool,
    pub stars: [u8; ENCOUNTERS.len()],
    pub mastery: [mastery::Progress; mastery::CLASSES.len()],
    pub inventory: inventory::Inventory,
    pub resources: resources::Resources,
    /// Highest unlocked stage, always inside STAGE_NAMES.
    pub unlocked: usize,
    pub owned: [bool; HATS.len()],
    pub equipped: [usize; 5],
    pub party: [usize; 3],
}

impl Default for Profile {
    fn default() -> Self {
        let mut owned = [false; HATS.len()];
        for i in STARTER_HATS {
            owned[i] = true;
        }
        Self {
            gold: 500,
            experience: progression::Experience::default(),
            first_revive_used: false,
            stars: [0; ENCOUNTERS.len()],
            mastery: [mastery::Progress::default(); mastery::CLASSES.len()],
            inventory: inventory::Inventory::default(),
            resources: resources::Resources::starting(),
            unlocked: 0,
            owned,
            equipped: STARTER_HATS,
            party: [0, 1, 2],
        }
    }
}

impl Profile {
    pub fn level(&self) -> u32 {
        self.experience.level
    }

    /// Story recruitment milestones from `BattleBalancingData` (`addbird_*` first-clear grants):
    /// Red (start), Chuck (`ENCOUNTERS[4]`), Matilda (`ENCOUNTERS[29]`), Bomb (`ENCOUNTERS[37]`),
    /// Blues (`ENCOUNTERS[50]`).
    pub fn recruited_birds(&self) -> [bool; 5] {
        [
            true,
            self.stars.get(4).is_some_and(|&s| s > 0) || self.unlocked > 4,
            self.stars.get(29).is_some_and(|&s| s > 0) || self.unlocked > 29,
            self.stars.get(37).is_some_and(|&s| s > 0) || self.unlocked > 37,
            self.stars.get(50).is_some_and(|&s| s > 0) || self.unlocked > 50,
        ]
    }

    pub fn has_key(&self, key_id: &str) -> bool {
        self.resources.get(key_id).is_some_and(|s| s.value > 0)
    }

    pub fn bird_stats(&self, bird: usize) -> Option<stats::BaseStats> {
        self.bird_stats_for_hat(bird, *self.equipped.get(bird)?)
    }

    pub(crate) fn bird_stats_for_hat(
        &self,
        bird: usize,
        hat_index: usize,
    ) -> Option<stats::BaseStats> {
        let hands = self.inventory.hands(bird)?;
        self.bird_stats_with_gear(
            bird,
            hat_index,
            [
                *self.inventory.items().get(hands[0])?,
                *self.inventory.items().get(hands[1])?,
            ],
        )
    }

    pub(crate) fn bird_stats_with_gear(
        &self,
        bird: usize,
        hat_index: usize,
        gear: [inventory::Gear; 2],
    ) -> Option<stats::BaseStats> {
        let definition = stats::BIRDS.get(bird)?;
        let hat = HATS.get(hat_index)?;
        if hat.bird != bird {
            return None;
        }
        definition.base_stats(
            self.level() as i32,
            gear[0].main_stat(),
            gear[1].main_stat(),
            self.mastery_for_hat(hat_index)?.rank as usize,
            hat,
        )
    }

    /// Every catalog entry uses earned gold. No premium/event/time requirements.
    pub fn buy_and_equip(&mut self, index: usize) -> Result<(), &'static str> {
        let hat = HATS.get(index).ok_or("Unknown hat")?;
        if !self.owned[index] {
            self.gold = self
                .gold
                .checked_sub(hat.price)
                .ok_or("Earn more gold in battle")?;
            self.owned[index] = true;
        }
        self.equipped[hat.bird] = index;
        Ok(())
    }

    pub fn set_party(&mut self, slot: usize, bird: usize) -> Result<(), &'static str> {
        if slot >= 3 || bird >= 5 {
            return Err("Unknown party slot or bird");
        }
        if let Some(other) = self.party.iter().position(|&value| value == bird) {
            self.party.swap(slot, other);
        } else {
            self.party[slot] = bird;
        }
        Ok(())
    }

    pub fn encode(&self) -> String {
        format!(
            "EPIC_RUST_9\n{}\n{}\n{}\n{}\n{}\n{}\n{}\n{}\n{}\n{}\n{}\n{}\n{}\n",
            self.gold,
            self.experience.points,
            self.experience.level,
            ENCOUNTERS[self.unlocked].id,
            self.owned
                .iter()
                .enumerate()
                .filter(|(_, owned)| **owned)
                .map(|(i, _)| HATS[i].id)
                .collect::<Vec<_>>()
                .join(","),
            self.equipped
                .iter()
                .map(|&i| HATS[i].id)
                .collect::<Vec<_>>()
                .join(","),
            self.party
                .iter()
                .map(|v| v.to_string())
                .collect::<Vec<_>>()
                .join(","),
            u8::from(self.first_revive_used),
            self.encode_stars(),
            self.encode_mastery(),
            self.inventory.encode_items(),
            self.inventory.encode_hands(),
            self.resources.encode()
        )
    }

    pub fn decode(text: &str) -> Result<Self, &'static str> {
        let lines: Vec<_> = text.lines().collect();
        let version = lines.first().copied().ok_or("Empty save")?;
        let resourced = version == "EPIC_RUST_9";
        let inventoried = resourced || version == "EPIC_RUST_8";
        let mastered = inventoried || version == "EPIC_RUST_7";
        let collected = mastered || version == "EPIC_RUST_6";
        let revival = collected || version == "EPIC_RUST_5";
        let modern = revival || version == "EPIC_RUST_4";
        if lines.len()
            != if resourced {
                14
            } else if inventoried {
                13
            } else if mastered {
                11
            } else if collected {
                10
            } else if revival {
                9
            } else if modern {
                8
            } else {
                7
            }
            || ![
                "EPIC_RUST_1",
                "EPIC_RUST_2",
                "EPIC_RUST_3",
                "EPIC_RUST_4",
                "EPIC_RUST_5",
                "EPIC_RUST_6",
                "EPIC_RUST_7",
                "EPIC_RUST_8",
                "EPIC_RUST_9",
            ]
            .contains(&version)
        {
            return Err("Unrecognized save format");
        }
        let number = |s: &str| s.parse::<u32>().map_err(|_| "Invalid save number");
        let gold = number(lines[1])?;
        let stars = if collected {
            Self::decode_stars(lines[9])?
        } else {
            [0; ENCOUNTERS.len()]
        };
        let first_revive_used = if revival {
            match lines[8] {
                "0" => false,
                "1" => true,
                _ => return Err("Invalid first-revive flag"),
            }
        } else {
            false
        };
        let xp = number(lines[2])?;
        let experience = if modern {
            let level = number(lines[3])?;
            if !(1..=progression::MAX_LEVEL).contains(&level) {
                return Err("Invalid player level");
            }
            progression::Experience { level, points: xp }
        } else {
            progression::Experience::from_legacy(xp)
        };
        let shift = usize::from(modern);
        let unlocked = if modern || version == "EPIC_RUST_3" {
            ENCOUNTERS
                .iter()
                .position(|e| e.id == lines[3 + shift])
                .ok_or("Unknown saved encounter ID")?
        } else {
            number(lines[3])? as usize
        };
        if unlocked >= STAGE_NAMES.len() {
            return Err("Invalid unlocked stage");
        }
        let mut owned = [false; HATS.len()];
        let equipment: Vec<usize> = if lines[0] == "EPIC_RUST_1" {
            if lines[4 + shift].len() != LEGACY_HATS.len() {
                return Err("Invalid legacy hat flags");
            }
            for (i, flag) in lines[4 + shift].bytes().enumerate() {
                match flag {
                    b'0' => {}
                    b'1' => owned[hat_index(LEGACY_HATS[i])?] = true,
                    _ => return Err("Invalid legacy hat flag"),
                }
            }
            lines[5 + shift]
                .split(',')
                .map(|v| {
                    let old = number(v)? as usize;
                    hat_index(LEGACY_HATS.get(old).ok_or("Invalid legacy hat index")?)
                })
                .collect::<Result<_, _>>()?
        } else {
            if !lines[4 + shift].is_empty() {
                for id in lines[4 + shift].split(',') {
                    owned[hat_index(id)?] = true;
                }
            }
            lines[5 + shift]
                .split(',')
                .map(hat_index)
                .collect::<Result<_, _>>()?
        };
        let party: Vec<_> = lines[6 + shift]
            .split(',')
            .map(number)
            .collect::<Result<_, _>>()?;
        if equipment.len() != 5 || party.len() != 3 {
            return Err("Invalid equipment or party");
        }
        let mut equipped = [0; 5];
        for (bird, &index) in equipment.iter().enumerate() {
            if HATS[index].bird != bird || !owned[index] {
                return Err("Equipped hat is invalid or unowned");
            }
            equipped[bird] = index;
        }
        let party = [party[0] as usize, party[1] as usize, party[2] as usize];
        if party.iter().any(|&v| v >= 5)
            || party[0] == party[1]
            || party[1] == party[2]
            || party[0] == party[2]
        {
            return Err("Invalid party");
        }
        let mastery = if mastered {
            Self::decode_mastery(lines[10], &owned)?
        } else {
            [mastery::Progress::default(); mastery::CLASSES.len()]
        };
        Ok(Self {
            gold,
            first_revive_used,
            stars,
            mastery,
            inventory: if inventoried {
                inventory::Inventory::decode(lines[11], lines[12])?
            } else {
                inventory::Inventory::default()
            },
            resources: if resourced {
                resources::Resources::decode(lines[13])?
            } else {
                resources::Resources::starting()
            },
            experience,
            unlocked,
            owned,
            equipped,
            party,
        })
    }
}

#[derive(Clone, Debug)]
pub struct Fighter {
    /// Native HealDamage accumulates this float until HealCurrentTurn drains it.
    summed_heal_per_turn: f32,
    /// Bird equipment captured at battle entry, including each owned copy's
    /// level. Pig loadouts continue to resolve from their recovered definition.
    pub gear: Option<[inventory::Gear; 2]>,
    pub level: i32,
    pub mastery_rank: u32,
    /// Bird knockout remains separate from health (a stat refresh can refill HP).
    pub knocked_out: bool,
    pub(crate) loot_rewarded: bool,
    pub name: String,
    pub bird: Option<usize>,
    pub hat: usize,
    pub pig: Option<usize>,
    pub hp: i32,
    pub max_hp: i32,
    pub attack: i32,
    pub(crate) base_hp_f32: f32,
    pub(crate) base_attack_f32: f32,
    pub acted: bool,
    pub(crate) death_passives_triggered: bool,
    pub effects: Effects,
    pub ai: enemy::EnemyAi,
}

impl Fighter {
    pub fn alive(&self) -> bool {
        self.hp > 0 && !self.knocked_out
    }
    pub fn can_act(&self) -> bool {
        self.alive() && !self.acted && !self.effects.is_stunned()
    }
    pub fn attack_value(&self) -> i32 {
        percent(self.attack, self.effects.attack_percent()).max(0)
    }
    fn effective_base_attack(&self) -> f32 {
        if self.attack == (self.base_attack_f32.round_ties_even() as i32).max(0) {
            self.base_attack_f32
        } else {
            self.attack as f32
        }
    }
    fn effective_max_hp(&self) -> f32 {
        if self.max_hp == (self.base_hp_f32.round_ties_even() as i32).max(1)
            || self.max_hp == (self.base_hp_f32 as i32).max(1)
        {
            self.base_hp_f32
        } else {
            self.max_hp as f32
        }
    }
    fn attack_float_value(&self) -> f32 {
        let base = (self.effective_base_attack() * (self.effects.attack_percent() / 100.)).max(0.);
        base * self.effects.health_threshold_damage_multiplier(self.hp_ratio())
            * self.effects.damage_by_health_delta_multiplier(self.hp_ratio())
            * self.effects.vengeful_multiplier(self.hp_ratio())
    }
    fn hp_ratio(&self) -> f32 {
        let max_hp = self.effective_max_hp();
        if max_hp <= 0. {
            0.
        } else {
            (self.hp as f32 / max_hp).clamp(0., 1.)
        }
    }
    fn damage(&mut self, amount: i32) -> i32 {
        let amount = self.damage_amount(amount as f32);
        self.receive_normalized_damage(amount)
    }
    fn receive_normalized_damage(&mut self, amount: i32) -> i32 {
        match self.prepare_normalized_damage(amount) {
            Some(amount) => self.apply_lethal_damage(amount),
            None => 0,
        }
    }
    fn prepare_normalized_damage(&mut self, amount: i32) -> Option<i32> {
        if self.effects.ignores_damage(amount) {
            return None;
        }
        if let Some(heal_pct) = self.effects.immune_and_heal_percent() {
            if amount > 0 {
                self.heal_percent(amount, heal_pct);
            }
            return None;
        }
        Some(if let Some(cap_pct) = self.effects.max_hp_damage_cap_percent() {
            let cap = percent(self.max_hp, cap_pct).max(1);
            amount.min(cap)
        } else {
            amount
        })
    }
    /// Shared tail of the native damage services: the lethal `OnAllHealthLost`(21)
    /// handler (ReviveOnDeath), CurrentHealth subtraction and post-death Undead
    /// arming. `receive_normalized_damage` adds the pre-damage guards; native
    /// self-damage does not evaluate those guards.
    fn apply_lethal_damage(&mut self, amount: i32) -> i32 {
        let amount = self.revive_on_lethal_damage(amount);
        let removed = self.hp.min(amount);
        self.hp -= removed;
        if self.hp <= 0 {
            if self.bird.is_some() {
                self.knocked_out = true;
            } else if self.ai.undead_revive.is_none() {
                if let Some((turns, pct)) = self.effects.undead_revive() {
                    self.ai.undead_revive = Some((turns, pct));
                }
            }
        }
        removed
    }
    /// Native `SelfDestructAndHeal+<DoAction>c__Iterator0.MoveNext` (38765):
    /// queues the caster's CurrentHealth through `ReceiveDamage` (34649), then
    /// resolves it with `DealDamageFromCurrentTurn` (40965) using
    /// ignoreRage=false, ignoreZeroDamage=true, ignoreOnDeathEffect=false and
    /// ignorePerks=false, before hiding the caster's view (`SetActive(false)`).
    ///
    /// `ReceiveDamage` only evaluates `DoNotGetKilledByBird`(77) effects on
    /// `OnReceiveDamageImmediately`(24); no recovered skill produces that effect
    /// type, so the queued float stays at CurrentHealth. `NormalizeDamage` is
    /// plain `Mathf.RoundToInt`, and the service does not re-apply the
    /// IgnoreDamage/immunity/damage-cap guards that the attack pipeline uses.
    /// The lethal path still dispatches `OnAllHealthLost`(21), so ReviveOnDeath
    /// and Undead arming run. Receive-damage rage is omitted: every shipped
    /// self-destruct skill belongs to the pig faction, which has no campaign
    /// rage meter.
    pub(crate) fn self_destruct_self_damage(&mut self) -> i32 {
        if self.hp <= 0 {
            return 0;
        }
        let queued = self.hp as f32;
        self.apply_lethal_damage(combat_math::normalize(queued))
    }
    fn damage_amount(&self, amount: f32) -> i32 {
        let amount = amount * ((100. + self.effects.vulnerability()) / 100.);
        let amount = amount * ((100. - self.effects.protection()) / 100.);
        combat_math::normalize(amount).max(0)
    }
    fn heal(&mut self, amount: i32) {
        self.queue_healing(amount as f32);
        self.resolve_healing();
    }
    fn heal_percent(&mut self, base: i32, percentage: f32) -> i32 {
        self.queue_healing((base as f32 * percentage) / 100.);
        self.resolve_healing()
    }
    fn apply_max_health_boost(
        &mut self,
        skill_id: &'static str,
        source: Source,
        turns: i32,
        pct: f32,
    ) {
        let old_bonus = self.effects.max_health_bonus();
        let base_max_hp = (self.max_hp - old_bonus).max(1);
        let new_bonus = percent(base_max_hp, pct);
        self.effects
            .apply(skill_id, source, turns, EffectKind::MaxHealthBonus(new_bonus));
        let total_bonus = self.effects.max_health_bonus();
        let delta = total_bonus - old_bonus;
        self.max_hp = (base_max_hp + total_bonus).max(1);
        if delta > 0 {
            self.hp = (self.hp + delta).min(self.max_hp);
        } else {
            self.hp = self.hp.min(self.max_hp);
        }
    }
    fn sync_max_health_after_removal(&mut self, old_bonus: i32) {
        let new_bonus = self.effects.max_health_bonus();
        if new_bonus != old_bonus {
            self.max_hp = (self.max_hp - (old_bonus - new_bonus)).max(1);
            self.hp = self.hp.min(self.max_hp);
        }
    }
    pub(crate) fn advance_effects(&mut self, side: Side) -> Vec<(f32, bool)> {
        let old_bonus = self.effects.max_health_bonus();
        let delayed = self.effects.advance_source_turn_with_delayed(side);
        self.sync_max_health_after_removal(old_bonus);
        delayed
    }
    pub(crate) fn purge_effects(&mut self) {
        if self.effects.is_immune_to_purge() {
            return;
        }
        let old_bonus = self.effects.max_health_bonus();
        self.effects.purge();
        self.sync_max_health_after_removal(old_bonus);
    }
    fn queue_healing(&mut self, amount: f32) {
        self.summed_heal_per_turn += amount;
    }
    fn resolve_healing(&mut self) -> i32 {
        self.resolve_healing_with_standard_effects(true)
    }
    fn resolve_healing_with_standard_effects(&mut self, standard_effects: bool) -> i32 {
        let mut normalized = combat_math::normalize(self.summed_heal_per_turn);
        self.summed_heal_per_turn = 0.;
        if normalized > 0 {
            if standard_effects {
                normalized = combat_math::normalize(self.effects.reduce_healing(normalized as f32));
            }
            self.hp = self.hp.saturating_add(normalized).min(self.max_hp);
        }
        normalized
    }
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Outcome {
    Active,
    Won,
    Lost,
    Claimed,
}
#[derive(Clone, Copy, Debug)]
pub enum Action {
    Attack(usize),
    Support(usize),
    Pepper,
}

#[derive(Clone, Debug)]
pub struct Battle {
    pub heroes: Vec<Fighter>,
    pub enemies: Vec<Fighter>,
    pub stage: usize,
    pub cave: Option<(usize, usize)>,
    pub dungeon: Option<usize>,
    pub event_hotspot: Option<&'static str>,
    pub arena: bool,
    arena_setup: Option<arena_events::ArenaSetup>,
    pub round: u32,
    pub wave: u32,
    pub waves: u32,
    pub rage: u32,
    rage_exact: f32,
    rage_initial_health: i32,
    pub stolen_gold: u32,
    pub consumables_blocked: bool,
    pub xp_multiplier: f32,
    pub bonus_energy: i32,
    pub outcome: Outcome,
    pub log: Vec<String>,
    rng_state: u64,
    presentation_events: Option<Vec<combat_events::CombatEvent>>,
    defeat_rewards: defeat_rewards::DefeatRewards,
    scoring: scoring::Ledger,
    victory_rewards: Option<victory_rewards::VictoryRewards>,
    wheel_random: loot::SeededLoot,
    cave_random: loot::SeededLoot,
}

impl Battle {
    /// Rebuild the selected campaign or extra-mode encounter with the current
    /// player profile. Mode-specific constructors reset transient combat state.
    pub fn retry(&self, profile: &Profile, seed: u64) -> Result<Self, &'static str> {
        if let Some((floor, node)) = self.cave {
            return Self::new_chronicle_cave(profile, floor, node, seed);
        }
        if let Some(day) = self.dungeon {
            return Self::new_daily_dungeon(profile, day, seed);
        }
        if let Some(hotspot) = self.event_hotspot {
            return Self::new_event_battle(profile, hotspot, seed);
        }
        if self.arena {
            let setup = self.arena_setup.as_ref().ok_or("Missing Arena retry configuration")?;
            return Self::new_arena_pvp(profile, setup.level, setup.flag, setup.frame, setup.emblem, seed);
        }
        Self::new_with_seed(profile, self.stage, seed)
    }

    pub fn new(profile: &Profile, stage: usize) -> Result<Self, &'static str> {
        Self::new_with_seed(profile, stage, stage as u64 ^ 0x4550494352555354)
    }

    /// Spawns a replay battle scaled by `PowerLevelBalancingData` and `PigTypePowerLevelBalancingData`
    /// when the stage has already been cleared (`profile.stars[stage] > 0`).
    pub fn new_scaled_replay(profile: &Profile, stage: usize, seed: u64) -> Result<Self, &'static str> {
        let mut battle = Self::new_with_seed(profile, stage, seed)?;
        if profile.stars.get(stage).copied().unwrap_or(0) > 0 {
            let lvl = profile.level().max(1) as i32;
            let pwr = schedules::power_level(lvl);
            let hp_mult = 1.0 + pwr.hp_percent / 100.0;
            let atk_mult = 1.0 + pwr.attack_percent / 100.0;
            for enemy in &mut battle.enemies {
                let factor = enemy
                    .pig
                    .map(|idx| schedules::pig_type_power_factor(pig_def(idx).asset_id))
                    .unwrap_or(1.0);
                let base_hp = enemy.base_hp_f32 * hp_mult * factor;
                let base_atk = enemy.base_attack_f32 * atk_mult * factor;
                enemy.base_hp_f32 = base_hp.max(1.0);
                enemy.base_attack_f32 = base_atk.max(0.0);
                enemy.max_hp = (enemy.base_hp_f32.round_ties_even() as i32).max(1);
                enemy.hp = enemy.max_hp;
                enemy.attack = (enemy.base_attack_f32.round_ties_even() as i32).max(0);
            }
        }
        Ok(battle)
    }

    pub fn new_with_seed(profile: &Profile, stage: usize, seed: u64) -> Result<Self, &'static str> {
        let max_birds = ENCOUNTERS
            .get(stage)
            .ok_or("Stage is locked")?
            .max_birds;
        Self::new_with_party(profile, stage, max_birds, seed)
    }

    /// Builds a battle with an explicit party size. Extra modes (Chronicle Cave,
    /// dungeons, events and Arena) carry their own participant limits and must
    /// not inherit the tutorial encounter's single-bird `max_birds`.
    pub(crate) fn new_with_party(
        profile: &Profile,
        stage: usize,
        max_birds: usize,
        seed: u64,
    ) -> Result<Self, &'static str> {
        if stage >= STAGE_NAMES.len() || stage > profile.unlocked {
            return Err("Stage is locked");
        }
        let heroes: Vec<Fighter> = profile
            .party
            .iter()
            .take(max_birds)
            .map(|&bird| {
                let hat = profile.equipped[bird];
                let stats = profile.bird_stats(bird).expect("Valid party bird stats");
                // The current combat engine stores whole-number HP/attack.
                // Preserve native float getter results in the stats module;
                // exact native damage/HP precision remains separate work.
                let max_hp = (stats.health.round_ties_even() as i32).max(1);
                Fighter {
                    summed_heal_per_turn: 0.,
                    gear: Some(
                        profile
                            .inventory
                            .hands(bird)
                            .unwrap()
                            .map(|index| profile.inventory.items()[index]),
                    ),
                    mastery_rank: profile
                        .mastery_for_hat(hat)
                        .expect("Original party class")
                        .rank,
                    knocked_out: false,
                    level: profile.level() as i32,
                    loot_rewarded: false,
                    name: BIRD_NAMES[bird].into(),
                    bird: Some(bird),
                    hat,
                    pig: None,
                    hp: max_hp,
                    max_hp,
                    attack: (stats.attack.round_ties_even() as i32).max(0),
                    base_hp_f32: stats.health,
                    base_attack_f32: stats.attack,
                    acted: false,
                    death_passives_triggered: false,
                    effects: Effects::default(),
                    ai: enemy::EnemyAi::default(),
                }
            })
            .collect();
        let rage_initial_health = heroes.iter().map(|hero| hero.base_hp_f32 as i32).sum();
        let mut battle = Self {
            heroes,
            enemies: vec![],
            stage,
            cave: None,
            dungeon: None,
            event_hotspot: None,
            arena: false,
            arena_setup: None,
            round: 1,
            wave: 1,
            waves: ENCOUNTERS[stage].waves.len() as u32,
            rage: 0,
            rage_exact: 0.,
            rage_initial_health,
            stolen_gold: 0,
            consumables_blocked: false,
            xp_multiplier: 1.0,
            bonus_energy: 0,
            outcome: Outcome::Active,
            rng_state: seed,
            presentation_events: None,
            defeat_rewards: defeat_rewards::DefeatRewards::new(seed ^ 0x4c4f4f545f455049),
            scoring: scoring::Ledger::default(),
            victory_rewards: None,
            wheel_random: loot::SeededLoot::new(seed ^ 0x574845454c5f4550),
            cave_random: loot::SeededLoot::new(seed ^ 0x4341_5645_5f50_4947),
            log: vec![format!(
                "{}: choose a bird, then a target.",
                STAGE_NAMES[stage]
            )],
        };
        if profile.resources.get("permanent_golden_chili").is_some_and(|item| item.value > 0) {
            battle.set_rage(100.);
        }
        battle.apply_hero_passives();
        battle.spawn_wave();
        Ok(battle)
    }

    fn spawn_wave(&mut self) {
        self.scoring.wave_turn = 0;
        self.consumables_blocked = false;
        if self.cave.is_some() {
            self.spawn_cave_wave().expect("Validated Chronicle Cave wave");
            return;
        }
        if let Some(hotspot_id) = self.event_hotspot {
            let level = self.heroes.iter().map(|h| h.level).max().unwrap_or(1);
            if let Ok(enemies) =
                arena_events::spawn_event_wave(hotspot_id, self.wave as usize - 1, level)
            {
                self.enemies = enemies;
                self.apply_pig_passives();
                return;
            }
        }
        let encounter = ENCOUNTERS[self.stage];
        self.enemies = encounter.waves[self.wave as usize - 1]
            .spawns
            .iter()
            .flat_map(|spawn| {
                let pig = PIGS[spawn.pig];
                let level = (encounter.base_level as i32 + spawn.level_difference).max(1);
                let stats = pig.character_stats(level);
                let max_hp = (stats.health as i32).max(1);
                (0..spawn.amount).map(move |_| Fighter {
                    summed_heal_per_turn: 0.,
                    gear: None,
                    mastery_rank: 0,
                    knocked_out: false,
                    level,
                    loot_rewarded: false,
                    name: pig.name.into(),
                    bird: None,
                    hat: 0,
                    pig: Some(spawn.pig),
                    hp: max_hp,
                    max_hp,
                    attack: (stats.attack as i32).max(0),
                    base_hp_f32: stats.health,
                    base_attack_f32: stats.attack,
                    acted: false,
                    death_passives_triggered: false,
                    effects: Effects::default(),
                    ai: enemy::EnemyAi::default(),
                })
            })
            .collect();
        self.apply_pig_passives();
    }

    fn apply_hero_passives(&mut self) {
        for i in 0..self.heroes.len() {
            let hat_passive = HATS[self.heroes[i].hat].passive_skill_id;
            if !hat_passive.is_empty() {
                if let Some(skill) = SKILLS.iter().find(|s| s.id == hat_passive).copied() {
                    self.apply_passive_skill(Side::Birds, i, skill);
                }
            }
            if let Some([main, off]) = self.heroes[i].gear {
                let main_eq = crate::equipment::EQUIPMENT[main.definition];
                let off_eq = crate::equipment::EQUIPMENT[off.definition];
                if !main_eq.set_item_skill.is_empty()
                    && main_eq.corresponding_set_item_id == off_eq.id
                {
                    if let Some(skill) = SKILLS
                        .iter()
                        .find(|s| s.id == main_eq.set_item_skill)
                        .copied()
                    {
                        self.apply_passive_skill(Side::Birds, i, skill);
                    }
                }
            }
        }
    }

    /// Applies decoded `perk_wire_hex` perks (`PerkType 1..=8`) from equipped gear onto heroes.
    pub fn apply_equipment_perks(&mut self) {
        for i in 0..self.heroes.len() {
            let Some([main, off]) = self.heroes[i].gear else {
                continue;
            };
            let source = Source::bird(i);
            for gear in [main, off] {
                let eq = crate::equipment::EQUIPMENT[gear.definition];
                let Some((perk_type, f1, f2)) = eq.perk() else {
                    continue;
                };
                match perk_type {
                    1 => {
                        self.heroes[i].effects.apply(
                            eq.id,
                            source,
                            -1,
                            EffectKind::CritChance {
                                chance: f1,
                                extra_damage: f2,
                            },
                        );
                    }
                    2 => {
                        self.heroes[i].effects.apply(
                            eq.id,
                            source,
                            -1,
                            EffectKind::StunOnAttack {
                                chance: f1,
                                duration: f2.round().max(1.) as i32,
                            },
                        );
                    }
                    3 => {
                        self.heroes[i].effects.apply(
                            eq.id,
                            source,
                            -1,
                            EffectKind::ChainAura {
                                chance: f1,
                                damage_percent: f2,
                            },
                        );
                    }
                    4 => {
                        self.heroes[i].effects.apply(
                            eq.id,
                            source,
                            -1,
                            EffectKind::HealOnDealDamage(f2),
                        );
                    }
                    5 => {
                        self.heroes[i].effects.apply(
                            eq.id,
                            source,
                            -1,
                            EffectKind::DispelOnAttack { chance: f1 },
                        );
                    }
                    6 => {
                        self.heroes[i].effects.apply(
                            eq.id,
                            source,
                            -1,
                            EffectKind::Protection(f2),
                        );
                    }
                    7 => {
                        self.heroes[i].effects.apply(
                            eq.id,
                            source,
                            -1,
                            EffectKind::AttackBonus(f2),
                        );
                    }
                    8 => {
                        self.heroes[i].apply_max_health_boost(eq.id, source, -1, f2);
                    }
                    _ => {}
                }
            }
        }
    }

    fn apply_pig_passives(&mut self) {
        for i in 0..self.enemies.len() {
            let Some(pig_idx) = self.enemies[i].pig else {
                continue;
            };
            let passive_id = pig_def(pig_idx).passive_skill_id;
            if passive_id.is_empty() {
                continue;
            }
            let Some(skill) = SKILLS.iter().find(|s| s.id == passive_id).copied() else {
                continue;
            };
            self.apply_passive_skill(Side::Pigs, i, skill);
        }
    }

    fn apply_passive_skill(&mut self, side: Side, i: usize, skill: SkillDefinition) {
        let player_level = self.heroes.first().map_or(1, |h| h.level.max(1));
        let ref_damage = 100. + (player_level as f32) * 25.;
        let source = match side {
            Side::Birds => Source::bird(i),
            Side::Pigs => Source::pig(i),
        };
        let (allies, foes) = match side {
            Side::Birds => (&mut self.heroes, &mut self.enemies),
            Side::Pigs => (&mut self.enemies, &mut self.heroes),
        };
        {
            match skill.template {
                "IgnoreDamage" => {
                    let threshold =
                        (ref_damage * skill.parameter("refdamage_percent", 0.) / 100.) as i32;
                    let ignore_higher = skill.parameter("lower_or_higher", 1.) > 0.;
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::IgnoreDamage {
                            threshold,
                            ignore_higher,
                        },
                    );
                }
                "ImmunityToCurses" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::ImmuneToCurses,
                    );
                }
                "IncreaseDamage" => {
                    let pct = skill.parameter("increase_in_percent", 0.);
                    let all = skill.has_parameter("all");
                    for (j, ally) in allies.iter_mut().enumerate() {
                        if j == i || all {
                            ally.effects.apply(
                                skill.id,
                                source,
                                -1,
                                EffectKind::AttackBonus(pct),
                            );
                        }
                    }
                }
                "IncreaseHealingReceivedPassive" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::HealingBonus(skill.parameter("increase_in_percent", 0.)),
                    );
                }
                "ModifyDamageByDefeatedPigs" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::DamagePerDefeatedPig(skill.parameter("percent_per_pig", 0.)),
                    );
                }
                "ModifyDamageByRageMeter" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::DamageByRage {
                            percent_per_delta: skill.parameter("percent_per_delta", 0.),
                            higher: skill.parameter("lower_or_higher", 1.) > 0.,
                            min_max_value: skill.parameter("min_max_value", 0.),
                        },
                    );
                }
                "FullPockets" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::FullPockets {
                            min_amount: skill.parameter("min_amount", 1.).max(0.) as u32,
                            max_amount: skill.parameter("max_amount", 1.).max(0.) as u32,
                        },
                    );
                }
                "SelfDestructOnDamageReceived" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::SelfDestructOnHit(skill.parameter("damage_in_percent", 0.)),
                    );
                }
                "Undead" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::Undead {
                            revive_turns: skill.parameter("revive_duration", 2.).max(1.) as u32,
                            revive_health_percent: skill.parameter("revive_health_percent", 100.),
                        },
                    );
                }
                "RevengeAllyDeath" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::RevengeAllyDeath {
                            damage_percent: skill.parameter("damage_in_percent", 0.),
                        },
                    );
                }
                "IncreaseDamageOnDeath" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::IncreaseDamageOnDeath {
                            percent: skill.parameter("damage_increase", 0.),
                        },
                    );
                }
                "IncreaseHealthonDeath" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::IncreaseHealthonDeath {
                            percent: skill.parameter("health_increase", 0.),
                        },
                    );
                }
                "PassiveReflect" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::PassiveReflect {
                            damage_percent: skill.parameter("damage_in_percent", 0.),
                            target_all: skill.parameter("target_all", 0.) >= 1.0,
                        },
                    );
                }
                "BlockConsumables" => {
                    self.consumables_blocked = true;
                }
                "AOEDamageAfterAttack" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::AoeAfterAttack {
                            chance: skill.parameter("chance", 100.),
                            damage_percent: skill.parameter("damage_in_percent", 0.),
                        },
                    );
                }
                "ModifyDamageByHealthTreshold" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::DamageByHealthThreshold {
                            damage_increase: skill.parameter("damage_increase", 0.),
                            hp_threshold: skill.parameter("hp_treshold", 0.),
                            repeat: skill.parameter("repeat_treshold", 0.) == 1.,
                        },
                    );
                }
                "PassiveBonusAgainstBirds" => {
                    for (param, target_bird) in [
                        ("bonus_damage_vs_red", 0),
                        ("bonus_damage_vs_yellow", 1),
                        ("bonus_damage_vs_white", 2),
                        ("bonus_damage_vs_black", 3),
                        ("bonus_damage_vs_blues", 4),
                    ] {
                        if skill.has_parameter(param) {
                            allies[i].effects.apply(
                                skill.id,
                                source,
                                -1,
                                EffectKind::BonusAgainstBird {
                                    target_bird,
                                    multiplier_percent: skill.parameter(param, 100.),
                                },
                            );
                        }
                    }
                }
                "PassiveEvasion" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::EvadeChance(skill.parameter("chance", 0.)),
                    );
                }
                "IncreaseRageIncome" => {
                    let pct = skill.parameter("rage_in_percent", 0.);
                    for hero in match side {
                        Side::Birds => allies.iter_mut(),
                        Side::Pigs => foes.iter_mut(),
                    } {
                        hero.effects
                            .apply(skill.id, source, -1, EffectKind::RageIncomeModifier(pct));
                    }
                }
                "ReduceRageReceivedPermanent" => {
                    let pct = skill.parameter("reduction_in_percent", 0.);
                    for hero in match side {
                        Side::Birds => allies.iter_mut(),
                        Side::Pigs => foes.iter_mut(),
                    } {
                        hero.effects
                            .apply(skill.id, source, -1, EffectKind::RageIncomeReduction(pct));
                    }
                }
                "PassiveResilienceAura" => {
                    let per_ally = skill.parameter(
                        "reduction_per_bird_alive",
                        skill.parameter("reduction_per_tentacle_alive", 0.),
                    );
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::ResilienceAura {
                            reduction_per_ally: per_ally,
                        },
                    );
                }
                "PassiveBirdShelterAura" => {
                    let chance = skill.parameter("chance_to_block", 0.);
                    for (param, target_bird) in [
                        ("red_block", 0),
                        ("yellow_block", 1),
                        ("white_block", 2),
                        ("black_block", 3),
                        ("blue_block", 4),
                    ] {
                        if skill.has_parameter(param) {
                            allies[i].effects.apply(
                                skill.id,
                                source,
                                -1,
                                EffectKind::BirdShelterAura {
                                    target_bird,
                                    chance_to_block: chance,
                                },
                            );
                        }
                    }
                }
                "PassiveVampiricAura" => {
                    let pct = skill.parameter("heal_percent_of_damage", 0.);
                    let all = skill.has_parameter("all");
                    for (j, ally) in allies.iter_mut().enumerate() {
                        if j == i || all {
                            ally.effects.apply(
                                skill.id,
                                source,
                                -1,
                                EffectKind::HealOnDealDamage(pct),
                            );
                        }
                    }
                }
                "PassiveStunAura" => {
                    let chance = skill.parameter("chance_to_stun", 0.);
                    let duration = skill.parameter("stun_duration", 1.) as i32;
                    let self_only = skill.has_parameter("self");
                    for (j, ally) in allies.iter_mut().enumerate() {
                        if j == i || !self_only {
                            ally.effects.apply(
                                skill.id,
                                source,
                                -1,
                                EffectKind::StunOnAttack { chance, duration },
                            );
                        }
                    }
                }
                "PassiveIncreaseStatsAura" | "PassiveIncreaseStatsAuraSet" => {
                    let dmg_pct = skill.parameter("increase_damage_in_percent", 0.);
                    let hp_pct = skill.parameter("increase_health_in_percent", 0.);
                    for ally in allies.iter_mut() {
                        if dmg_pct != 0. {
                            ally.effects.apply(
                                skill.id,
                                source,
                                -1,
                                EffectKind::AttackBonus(dmg_pct),
                            );
                        }
                        if hp_pct != 0. {
                            ally.apply_max_health_boost(skill.id, source, -1, hp_pct);
                        }
                    }
                }
                "DamageOverTime" => {
                    let delay = skill.parameter("delay_in_turns", 1.).max(1.) as u32;
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::PeriodicHazard {
                            fixed_damage: skill.parameter("fixed_damage", 0.).max(0.) as i32,
                            delay_turns: delay,
                            countdown: delay,
                            random_target: skill.parameter("choose_random_combatant", 0.) == 1.,
                            stun_chance: 0.,
                            stun_duration: 0,
                        },
                    );
                }
                "DamageAndStun" => {
                    let delay = skill.parameter("delay_in_turns", 1.).max(1.) as u32;
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::PeriodicHazard {
                            fixed_damage: skill.parameter("fixed_damage", 0.).max(0.) as i32,
                            delay_turns: delay,
                            countdown: delay,
                            random_target: skill.parameter("choose_random_combatant", 0.) == 1.,
                            stun_chance: skill.parameter("stun_chance", 0.),
                            stun_duration: skill.parameter("stun_duration", 1.) as i32,
                        },
                    );
                }
                "HealOverTime" => {
                    let delay = skill.parameter("delay_in_turns", 1.).max(1.) as u32;
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::PeriodicHot {
                            fixed_heal: skill.parameter("fixed_heal", 0.).max(0.) as i32,
                            percent: skill.parameter("percentage", 0.),
                            delay_turns: delay,
                            countdown: delay,
                            all: skill.has_parameter("all"),
                        },
                    );
                }
                "SummonCombatantDelayed" => {
                    let delay = skill.parameter("delay_in_turns", 1.).max(1.) as u32;
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::DelayedSummon {
                            table_index: skill.parameter("table_index", 1.).max(0.) as u32,
                            amount: skill.parameter("amount", 1.).max(1.) as usize,
                            delay_turns: delay,
                            countdown: delay,
                        },
                    );
                }
                "ImmunityToPurge" => {
                    allies[i]
                        .effects
                        .apply(skill.id, source, -1, EffectKind::ImmunityToPurge);
                }
                "ImmunityToTaunt" => {
                    allies[i]
                        .effects
                        .apply(skill.id, source, -1, EffectKind::ImmunityToTaunt);
                }
                "ChanceToResistCurse" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::ChanceToResistCurse(skill.parameter("resist_chance", 0.)),
                    );
                }
                "FillRageOnKnockout" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::FillRageOnKnockout(skill.parameter("fill_rage", 0.)),
                    );
                }
                "HealOnDeath" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::HealOnDeath(skill.parameter("health_in_percent", 0.)),
                    );
                }
                "RevengeOwnDeath" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::RevengeOwnDeath {
                            damage_percent: skill.parameter("damage_in_percent", 0.),
                            all: skill.has_parameter("all"),
                        },
                    );
                }
                "EggSurpriseOnDeath" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::EggSurpriseOnDeath {
                            damage_percent: skill.parameter("damage_in_percent", 0.),
                            stun_chance: skill.parameter("stun_chance", 0.),
                            stun_duration: skill.parameter("stun_duration", 1.) as i32,
                            purge_chance: skill.parameter("purge_chance", 0.),
                        },
                    );
                }
                "SpawnPigsOnDeath" => {
                    if let Some(&(table_id, amount)) = skill
                        .parameters
                        .iter()
                        .find(|(k, _)| k.starts_with("summon_"))
                    {
                        allies[i].effects.apply(
                            skill.id,
                            source,
                            -1,
                            EffectKind::SpawnPigsOnDeath {
                                table_id,
                                amount: amount.max(1.) as usize,
                            },
                        );
                    }
                }
                "TriggerApocalypse" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::TriggerApocalypse,
                    );
                }
                "Demonic" => {
                    allies[i]
                        .effects
                        .apply(skill.id, source, -1, EffectKind::Demonic);
                }
                "IncreaseHealingReceived" | "IncreaseHealingReceivedPermanent" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::HealingBonus(skill.parameter("increase_in_percent", 0.)),
                    );
                }
                "ReduceHealingReceivedPermanent" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::HealingReduction(skill.parameter("reduction_in_percent", 0.)),
                    );
                }
                "IncreaseDamageAndHealthPermanent" => {
                    let atk = skill.parameter("attack_in_percent", 0.);
                    let hp = skill.parameter("health_in_percent", 0.);
                    if atk != 0. {
                        allies[i].effects.apply(
                            skill.id,
                            source,
                            -1,
                            EffectKind::AttackBonus(atk),
                        );
                    }
                    if hp != 0. {
                        allies[i]
                            .apply_max_health_boost(skill.id, source, -1, hp);
                    }
                }
                "IncreaseDamageAndHealthPerTurn" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::AmplifyPerTurn {
                            increase_percent: skill.parameter("increase_in_percent", 0.),
                            remaining_turns: skill.parameter("max_turns", 1.).max(0.) as u32,
                        },
                    );
                }
                "LeechBlessingsForHealth" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::LeechBlessingsForHealth {
                            chance: skill.parameter("chance", 100.),
                            health_percent: skill.parameter("health_in_percent", 0.),
                            remove_effects: skill.has_parameter("remove_effects"),
                            heal_all: skill.has_parameter("heal_all"),
                        },
                    );
                }
                "ReduceDebuffedDamage" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::ReduceDebuffedDamage {
                            chance: skill.parameter("chance", 100.),
                            reduction_percent: skill.parameter("reduction_in_percent", 0.),
                        },
                    );
                }
                "PassiveBonusAgainstSpecificDebuff" => {
                    for (param, bit) in [
                        ("bonus_damage_vs_wet", 1u8 << 0),
                        ("bonus_damage_vs_goo", 1u8 << 1),
                        ("bonus_damage_vs_stun", 1u8 << 2),
                        ("bonus_damage_vs_pumpkin", 1u8 << 3),
                        ("bonus_damage_vs_ink", 1u8 << 4),
                        ("bonus_damage_vs_paint", 1u8 << 4),
                        ("bonus_damage_vs_chocolate", 1u8 << 1),
                        ("bonus_damage_vs_spotlight", 1u8 << 0),
                    ] {
                        if skill.has_parameter(param) {
                            allies[i].effects.apply(
                                skill.id,
                                source,
                                -1,
                                EffectKind::BonusAgainstSpecificDebuff {
                                    debuff_mask: bit,
                                    bonus_percent: skill.parameter(param, 0.),
                                },
                            );
                        }
                    }
                }
                "DamageOverTimeScaled" | "DamageOverTimeScaledDummy" => {
                    let delay = skill.parameter("delay_in_turns", 1.).max(1.) as u32;
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::PeriodicScaledHazard {
                            damage_percent: skill.parameter("damage_in_percent", 0.),
                            delay_turns: delay,
                            countdown: delay,
                        },
                    );
                }
                "IncreaseDamageDelayed" => {
                    let delay = skill.parameter("delay_in_turns", 1.).max(1.) as u32;
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::PeriodicApply {
                            apply_kind: PeriodicApplyKind::AttackBonus(
                                skill.parameter("increase_in_percent", 0.),
                            ),
                            delay_turns: delay,
                            countdown: delay,
                            effect_duration: skill.parameter("duration", 1.) as i32,
                            random_target: false,
                        },
                    );
                }
                "ApplyDelayedStun" => {
                    let delay = skill.parameter("delay_in_turns", 1.).max(1.) as u32;
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::PeriodicApply {
                            apply_kind: PeriodicApplyKind::Stun {
                                chance: skill.parameter("stun_chance", 100.),
                            },
                            delay_turns: delay,
                            countdown: delay,
                            effect_duration: skill.parameter("stun_duration", 1.) as i32,
                            random_target: skill.parameter("choose_random_combatant", 0.) == 1.,
                        },
                    );
                }
                "ReduceDamageReceivedDelayed" => {
                    let delay = skill.parameter("delay_in_turns", 1.).max(1.) as u32;
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::PeriodicApply {
                            apply_kind: PeriodicApplyKind::Protection(
                                skill.parameter("reduction_in_percent", 0.),
                            ),
                            delay_turns: delay,
                            countdown: delay,
                            effect_duration: skill.parameter("duration", 1.) as i32,
                            random_target: false,
                        },
                    );
                }
                "ReflectDelayed" => {
                    let delay = skill.parameter("delay_in_turns", 1.).max(1.) as u32;
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::PeriodicApply {
                            apply_kind: PeriodicApplyKind::Reflect(
                                skill.parameter("damage_in_percent", 0.),
                            ),
                            delay_turns: delay,
                            countdown: delay,
                            effect_duration: skill.parameter("duration", 1.) as i32,
                            random_target: false,
                        },
                    );
                }
                "BurnCursesOnAttack" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::BurnCursesOnAttack {
                            chance: skill.parameter("chance", 100.),
                            bonus_percent: skill.parameter("bonus_damage_in_percent", 0.),
                            remove_effects: skill.has_parameter("remove_effects"),
                        },
                    );
                }
                "DamageWhenStunned" => {
                    let atk = allies[i].attack_float_value();
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::DamageWhenStunned {
                            damage_percent: skill.parameter("damage_in_percent", 0.),
                            source_attack: atk,
                        },
                    );
                }
                "StealHeal" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::StealHealPassive {
                            chance: skill.parameter("chance", 100.),
                            intensity: skill.parameter("intensity", 1.),
                        },
                    );
                }
                "ExecuteOnAttack" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::ExecuteOnAttack {
                            life_percent: skill.parameter("life_percent_to_activate", 50.),
                            damage_percent: skill.parameter("damage_in_percent", 0.),
                            chance: skill.parameter("chance", 100.),
                        },
                    );
                }
                "ModifyDamageByHealthDelta" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::DamageByHealthDelta {
                            percent_per_delta: skill.parameter("percent_per_delta", 0.),
                            lower_or_higher: skill.parameter("lower_or_higher", -1.),
                            min_max_value: skill.parameter("min_max_value", 100.),
                        },
                    );
                }
                "SufferStunOnAttack" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::SufferStunOnAttack {
                            chance: skill.parameter("chance", 100.),
                            duration: skill.parameter("duration", 1.) as i32,
                        },
                    );
                }
                "DotCritChance" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::DotCritChance {
                            chance: skill.parameter("chance", 0.),
                            bonus_percent: skill.parameter("bonus_percent", 0.),
                        },
                    );
                }
                "CriticalHealing" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::CriticalHealing {
                            chance: skill.parameter("chance", 0.),
                            increase_healing: skill.parameter("increase_healing", 0.),
                        },
                    );
                }
                "IncreaseDamagePerBuff" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::IncreaseDamagePerBuff {
                            chance: skill.parameter("chance", 100.),
                            damage_increase: skill.parameter("damage_increase", 0.),
                            remove_buffs: skill.parameter("remove_buffs", 0.) >= 1.,
                        },
                    );
                }
                "ReduceDamageTaken" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::ReduceDamageTaken {
                            chance: skill.parameter("chance", 100.),
                            reduction_percent: skill.parameter("reduction_in_percent", 0.),
                        },
                    );
                }
                "ChanceToResetCharge" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::ChanceToResetCharge {
                            chance: skill.parameter("chance", 0.),
                            reduce_charge: skill.parameter("reduce_charge", 1.).max(0.) as u32,
                            all: skill.has_parameter("all"),
                        },
                    );
                }
                "IncreaseRageReceived" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::RageIncomeModifier(skill.parameter("increase_in_percent", 0.)),
                    );
                }
                "ModifyCritDamage" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::ModifyCritDamage(skill.parameter("damage_in_percent", 0.)),
                    );
                }
                "ChanceToDodge" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::ChanceToDodge {
                            chance: skill.parameter("chance", 0.),
                            reduction_percent: skill.parameter("damage_reduction_percent", 100.),
                        },
                    );
                }
                "HealGroupPerTurn" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::PeriodicHot {
                            fixed_heal: 0,
                            percent: skill.parameter("heal_in_percent", 0.),
                            delay_turns: 1,
                            countdown: 1,
                            all: true,
                        },
                    );
                }
                "DealDamageOnDefeat" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::DealDamageOnDefeat(skill.parameter("damage_in_percent", 0.)),
                    );
                }
                "AddPrincePorky" => {
                    allies[i]
                        .effects
                        .apply(skill.id, source, -1, EffectKind::AddPrincePorky);
                }
                "KillUndead" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::KillUndead(skill.parameter("chance", 0.)),
                    );
                }
                "BlockDamageToMaxHPSkill" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::CapDamageToMaxHp(skill.parameter("max_damage_of_hp", 100.)),
                    );
                }
                "ModifyBedtimeSkill" => {
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::ModifyBedtime(skill.parameter("duration_change", 0.) as i32),
                    );
                }
                "PassiveIncreaseHealingAura" => {
                    let v = skill.parameter("increase_healing", 0.);
                    for ally in allies.iter_mut() {
                        ally.effects
                            .apply(skill.id, source, -1, EffectKind::HealingBonus(v));
                    }
                }
                "PassiveIncreaseRageAura" => {
                    let v = skill.parameter("increase_rage_in_percent", 0.);
                    allies[i]
                        .effects
                        .apply(skill.id, source, -1, EffectKind::RageIncomeModifier(v));
                }
                "PassiveReduceDamageAura" => {
                    let v = skill.parameter("reduction_in_percent", 0.);
                    for ally in allies.iter_mut() {
                        ally.effects
                            .apply(skill.id, source, -1, EffectKind::Protection(v));
                    }
                }
                "PassiveChanceSelfHeal" => {
                    let delay = skill.parameter("delay_in_turns", 1.).max(1.) as u32;
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::PeriodicChanceSelfHeal {
                            heal_percent: skill.parameter("heal_in_percent", 0.),
                            chance: skill.parameter("chance", 100.),
                            delay_turns: delay,
                            countdown: delay,
                        },
                    );
                }
                "PassiveHealBanner" => {
                    let v = skill.parameter("heal_percent_of_damage", 0.);
                    for ally in allies.iter_mut() {
                        ally.effects
                            .apply(skill.id, source, -1, EffectKind::HealOnDealDamage(v));
                    }
                }
                "PassiveStunAttacker" => {
                    let c = skill.parameter("stun_chance", 0.);
                    let d = skill.parameter("stun_duration", 1.) as i32;
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::StunAttacker {
                            chance: c,
                            duration: d,
                        },
                    );
                }
                "PassiveChainAura" => {
                    let c = skill.parameter("chance_to_chain", 0.);
                    let d = skill.parameter("damage_in_percent", 0.);
                    for ally in allies.iter_mut() {
                        ally.effects.apply(
                            skill.id,
                            source,
                            -1,
                            EffectKind::ChainAura {
                                chance: c,
                                damage_percent: d,
                            },
                        );
                    }
                }
                "PassiveCritAura" => {
                    let c = skill.parameter("improve_critchance_by_percentage", 0.);
                    let d = skill.parameter("crit_damage_percentage", 0.);
                    for ally in allies.iter_mut() {
                        ally.effects.apply(
                            skill.id,
                            source,
                            -1,
                            EffectKind::CritChance {
                                chance: c,
                                extra_damage: d,
                            },
                        );
                    }
                }
                "PassiveDispelAura" => {
                    let c = skill.parameter("chance_to_dispel", 0.);
                    for ally in allies.iter_mut() {
                        ally.effects
                            .apply(skill.id, source, -1, EffectKind::DispelOnAttack { chance: c });
                    }
                }
                "PassiveRageShieldAura" => {
                    let r = skill.parameter("rage_damage_reduction", 0.);
                    for ally in allies.iter_mut() {
                        ally.effects
                            .apply(skill.id, source, -1, EffectKind::RageShield(r));
                    }
                }
                "PassiveReduceHealingAura" => {
                    let r = skill.parameter("healing_reduction", 0.);
                    for hero in foes.iter_mut() {
                        hero.effects
                            .apply(skill.id, source, -1, EffectKind::HealingReduction(r));
                    }
                }
                "PassiveResistDispelAura" => {
                    let c = skill.parameter("resist_chance", 0.);
                    for ally in allies.iter_mut() {
                        ally.effects
                            .apply(skill.id, source, -1, EffectKind::ResistDispel(c));
                    }
                }
                "PassiveVengefulAura" => {
                    let r = skill.parameter("life_to_damage_ratio", 0.);
                    for ally in allies.iter_mut() {
                        ally.effects
                            .apply(skill.id, source, -1, EffectKind::VengefulAura(r));
                    }
                }
                "PassiveResurrectAura" => {
                    let c = skill.parameter("chance_to_revive", 0.);
                    let p = skill.parameter("revive_percentage", 50.);
                    for ally in allies.iter_mut() {
                        ally.effects.apply(
                            skill.id,
                            source,
                            -1,
                            EffectKind::ResurrectAura {
                                chance: c,
                                revive_percent: p,
                            },
                        );
                    }
                }
                "PassiveTimejumpAura" => {
                    let c = skill.parameter("chance_to_trigger", 0.);
                    for ally in allies.iter_mut() {
                        ally.effects
                            .apply(skill.id, source, -1, EffectKind::TimejumpAura(c));
                    }
                }
                "PassiveBoostAfterAttack" => {
                    let chance = skill.parameter("chance", 100.);
                    let damage_increase = skill.parameter("damage_increase", 0.);
                    let duration = skill.parameter("duration", 1.) as i32;
                    for ally in allies.iter_mut() {
                        ally.effects.apply(
                            skill.id,
                            source,
                            -1,
                            EffectKind::BoostAfterAttack {
                                chance,
                                damage_increase,
                                duration,
                            },
                        );
                    }
                }
                "ChanceToDamageBanner" => {
                    let chance = skill.parameter("chance", 0.);
                    let damage_percent = skill.parameter("damage_in_percent", 0.);
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::ChanceToDamageBanner {
                            chance,
                            damage_percent,
                        },
                    );
                }
                "BonusTurnAfterAttack" => {
                    let c = skill.parameter("chance", 0.);
                    allies[i]
                        .effects
                        .apply(skill.id, source, -1, EffectKind::TimejumpAura(c));
                }
                "HealAllyAfterRage" => {
                    let percent_max_hp = skill.parameter("percentage_of_maxhp", 0.);
                    let percent_banner = skill.parameter("percentage_on_banner", 0.);
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::HealAllyAfterRage {
                            percent_max_hp,
                            percent_banner,
                        },
                    );
                }
                "HealAfterAttack" => {
                    let chance = skill.parameter("chance", 0.);
                    let heal_percent = skill.parameter("heal_in_percent", 0.);
                    let all = skill.parameter("all", 0.) > 0.;
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::HealAfterAttack {
                            chance,
                            heal_percent,
                            all,
                        },
                    );
                }
                "DropCoinsAfterAttack" => {
                    let chance = skill.parameter("chance", 0.);
                    let min_amount = skill.parameter("min_amount", 1.).max(0.) as u32;
                    let max_amount = skill.parameter("max_amount", 1.).max(0.) as u32;
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::DropCoinsAfterAttack {
                            chance,
                            min_amount,
                            max_amount,
                        },
                    );
                }
                "BonusDamageToBanner" => {
                    let bonus_damage = skill.parameter("bonus_damage", 0.);
                    let life_percent_to_activate =
                        skill.parameter("life_percent_to_activate", 100.);
                    let chance = skill.parameter("chance", 100.);
                    let all = skill.parameter("all", 0.) > 0.;
                    let kind = EffectKind::BonusDamageToBanner {
                        bonus_damage,
                        life_percent_to_activate,
                        chance,
                    };
                    if all {
                        for ally in allies.iter_mut() {
                            ally.effects.apply(skill.id, source, -1, kind);
                        }
                    } else {
                        allies[i].effects.apply(skill.id, source, -1, kind);
                    }
                }
                "AttackEnemyAfterRage" => {
                    let strongest = skill.parameter("strongest", 0.) > 0.;
                    let damage_percent = skill.parameter("damage_in_percent", 0.);
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::AttackEnemyAfterRage {
                            strongest,
                            damage_percent,
                        },
                    );
                }
                "PassiveLeakLife" => {
                    let pct = skill.parameter("heal_percent_of_damage", 0.);
                    let all = skill.parameter("effect_all", 0.) > 0.;
                    if all {
                        for ally in allies.iter_mut() {
                            ally.effects
                                .apply(skill.id, source, -1, EffectKind::HealOnDealDamage(pct));
                        }
                    } else {
                        allies[i].effects.apply(
                            skill.id,
                            source,
                            -1,
                            EffectKind::HealOnDealDamage(pct),
                        );
                    }
                }
                "PassiveRageReduce" => {
                    let r = skill.parameter("ragereduce", 0.);
                    for hero in foes.iter_mut() {
                        hero.effects
                            .apply(skill.id, source, -1, EffectKind::RageIncomeModifier(-r));
                    }
                }
                "PassiveMocking" => {
                    let chance = skill.parameter("chance_each_turn", 0.);
                    let duration = skill.parameter("duration", 1.) as i32;
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::PeriodicTaunt { chance, duration },
                    );
                }
                "PassivePurify" => {
                    let chance = skill.parameter("chance_each_turn", 0.);
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::PeriodicPurify { chance },
                    );
                }
                "PassiveEnfeeble" => {
                    let reduction = skill.parameter("reduce_damage_in_percent", 0.);
                    let duration = skill.parameter("duration", 1.) as i32;
                    for ally in allies.iter_mut() {
                        ally.effects.apply(
                            skill.id,
                            source,
                            -1,
                            EffectKind::WeakenAttacker {
                                reduction,
                                duration,
                            },
                        );
                    }
                }
                "PassiveMagneticAura" => {
                    let chance = skill.parameter("chance_to_redirect", 0.);
                    for (idx, ally) in allies.iter_mut().enumerate() {
                        if idx != i {
                            ally.effects.apply(
                                skill.id,
                                source,
                                -1,
                                EffectKind::ProtectAlly {
                                    protector: source,
                                    chance,
                                },
                            );
                        }
                    }
                }
                "PassiveRageBlockAttacker" => {
                    let chance = skill.parameter("block_chance", 0.);
                    let duration = skill.parameter("block_duration", 1.) as i32;
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::RageBlockAttacker { chance, duration },
                    );
                }
                "PassiveUnderdogAura" => {
                    let dmg = skill.parameter("increase_damage_in_percent", 0.);
                    let hp = skill.parameter("increase_health_in_percent", 0.);
                    let outnumbered = allies.len() < foes.len();
                    for ally in allies.iter_mut() {
                        ally.effects.apply(
                            skill.id,
                            source,
                            -1,
                            EffectKind::UnderdogAura {
                                damage_percent: dmg,
                                health_percent: hp,
                            },
                        );
                        if outnumbered {
                            if dmg != 0. {
                                ally.effects
                                    .apply(skill.id, source, -1, EffectKind::AttackBonus(dmg));
                            }
                            if hp != 0. {
                                ally.apply_max_health_boost(skill.id, source, -1, hp);
                            }
                        }
                    }
                }
                "PassiveIncreaseBirdDamageOnLowHP" => {
                    let dmg = skill.parameter("damage_increase", 0.);
                    let threshold = skill.parameter("hp_treshold", 25.);
                    let heal = skill.parameter("heal_increase", 0.);
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::DamageByHealthThreshold {
                            damage_increase: dmg,
                            hp_threshold: threshold,
                            repeat: false,
                        },
                    );
                    if heal != 0. {
                        allies[i].effects.apply(
                            skill.id,
                            source,
                            -1,
                            EffectKind::LowHpHealBoost {
                                heal_increase: heal,
                                hp_threshold: threshold,
                            },
                        );
                    }
                }
                "PassiveTakeDamageFromBird" => {
                    let chance = skill.parameter("chance", 0.);
                    for (idx, ally) in allies.iter_mut().enumerate() {
                        if idx != i {
                            ally.effects.apply(
                                skill.id,
                                source,
                                -1,
                                EffectKind::ProtectAlly {
                                    protector: source,
                                    chance,
                                },
                            );
                        }
                    }
                }
                "PassiveReduceRespawn" => {
                    let reduce_turns = skill.parameter("reduce_charge_turns", 1.).max(0.) as u32;
                    let chance = skill.parameter("chance", 0.);
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::ReduceRespawn {
                            reduce_turns,
                            chance,
                        },
                    );
                }
                "PassiveFinishTarget" => {
                    let health_threshold = skill.parameter("health_treshold", 30.);
                    let chance = skill.parameter("chance", 0.);
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::FinishTarget {
                            health_threshold,
                            chance,
                        },
                    );
                }
                "PassiveImmuneAfterRevive" => {
                    let duration = skill.parameter("duration", 1.) as i32;
                    let chance = skill.parameter("chance", 100.);
                    let immune_to_debuffs = skill.parameter("immune_to_debuffs", 0.) > 0.;
                    let damage_reduction = skill.parameter("damage_reduction", 100.);
                    for ally in allies.iter_mut() {
                        ally.effects.apply(
                            skill.id,
                            source,
                            -1,
                            EffectKind::ImmuneAfterRevive {
                                duration,
                                chance,
                                immune_to_debuffs,
                                damage_reduction,
                            },
                        );
                    }
                }
                "PassiveShieldAfterAttack" => {
                    let chance = skill.parameter("chance", 100.);
                    let damage_reduction = skill.parameter("damage_reduction", 0.);
                    let duration = skill.parameter("duration", 1.) as i32;
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::ShieldAfterAttack {
                            chance,
                            damage_reduction,
                            duration,
                        },
                    );
                }
                "BirdShieldAfterCoinloss" => {
                    let chance = skill.parameter("chance", 100.);
                    let damage_reduction = skill.parameter("damage_reduction", 0.);
                    let duration = skill.parameter("duration", 1.) as i32;
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::ShieldAfterCoinloss {
                            chance,
                            damage_reduction,
                            duration,
                        },
                    );
                }
                "RevengeOwnRageUse" => {
                    let dmg = skill.parameter("damage_in_percent", 0.);
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::RevengeOwnRageUse(dmg),
                    );
                }
                "PassiveReduceCharge" => {
                    let reduce_turns = skill.parameter("reduce_charge_turns", 1.).max(0.) as u32;
                    let chance = skill.parameter("chance", 100.);
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::ReduceCharge {
                            reduce_turns,
                            chance,
                        },
                    );
                }
                "PassiveChanceToTauntAll" => {
                    let chance = skill.parameter("chance", 0.);
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::PeriodicTaunt {
                            chance,
                            duration: 1,
                        },
                    );
                }
                "PassiveHealWeakestAlly" => {
                    let chance = skill.parameter("chance", 0.);
                    let heal_percent = skill.parameter("heal_ally", 0.);
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::PeriodicHealWeakest {
                            chance,
                            heal_percent,
                        },
                    );
                }
                "PassiveSpreadCurses" => {
                    let chance = skill.parameter("chance", 0.);
                    let all = skill.parameter("all", 0.) > 0.;
                    allies[i].effects.apply(
                        skill.id,
                        source,
                        -1,
                        EffectKind::SpreadCursesOnAttack { chance, all },
                    );
                }
                _ => {}
            }
        }
    }

    fn say(&mut self, message: String) {
        self.log.push(message);
        if self.log.len() > 5 {
            self.log.remove(0);
        }
    }

    fn strike(&mut self, hero: usize, target: usize) -> Result<(), &'static str> {
        let attack = SKILLS[HATS[self.heroes[hero].hat].attack];
        self.strike_with_options(hero, target, attack, 100., false)
    }

    fn strike_scaled(
        &mut self,
        hero: usize,
        target: usize,
        scale_percent: f32,
        share_effect: bool,
    ) -> Result<(), &'static str> {
        let attack = SKILLS[HATS[self.heroes[hero].hat].attack];
        self.strike_with_options(hero, target, attack, scale_percent, share_effect)
    }

    #[cfg(test)]
    fn strike_with(
        &mut self,
        hero: usize,
        target: usize,
        attack: SkillDefinition,
    ) -> Result<(), &'static str> {
        self.strike_with_options(hero, target, attack, 100., false)
    }

    fn strike_with_options(
        &mut self,
        hero: usize,
        target: usize,
        attack: SkillDefinition,
        scale_percent: f32,
        share_effect: bool,
    ) -> Result<(), &'static str> {
        let actor = &self.heroes[hero];
        let name = actor.name.clone();
        let power = percent(actor.attack_value(), scale_percent);
        let primary_power = actor.attack_float_value() * (scale_percent / 100.);
        let source_hp_ratio = actor.hp_ratio();
        if !self.enemies.get(target).is_some_and(Fighter::alive) {
            return Err("Choose a living pig");
        }
        self.trace_skill(
            Source::bird(hero),
            HATS[self.heroes[hero].hat].attack,
            combat_events::SkillKind::Attack,
            Some(Source::pig(target)),
            attack.parameter("all", 0.) > 0.,
        );
        if attack.template == "SprayAttackSkill" {
            let total = self.execute_spray_attack(Source::bird(hero), attack, primary_power);
            self.say(format!("{name}: {} deals {total} damage.", attack.name));
            self.trace_state();
            return Ok(());
        }
        let hits = attack.parameter("attack_count", 1.) as u32;
        let mut collateral_targets = Vec::new();
        let mut primary_damage = 0;
        let all = attack.parameter("all", 0.) > 0.;
        let mut total = 0;
        let mut first_rage_target = true;
        for i in 0..self.enemies.len() {
            if (i != target && !all) || !self.enemies[i].alive() {
                continue;
            }
            let mut normalized_damage = 0;
            for _ in 0..hits {
                if !self.heroes[hero].alive() || !self.enemies[i].alive() {
                    break;
                }
                total += self.collateral_before_hit(
                    Source::bird(hero),
                    Source::pig(i),
                    attack,
                    &mut collateral_targets,
                );
                let mut damage_per_hit =
                    attack.damage_against(primary_power, source_hp_ratio, &self.enemies[i].effects);
                damage_per_hit *= self.heroes[hero]
                    .effects
                    .specific_debuff_bonus_multiplier(&self.enemies[i].effects);
                if attack.template == "SimpleAttackWithDamageBonusFromRage" {
                    let bonus = attack.parameter("bonus_damage", 0.);
                    let rage = if attack.has_parameter("rage_missing") {
                        100. - self.current_rage()
                    } else {
                        self.current_rage()
                    };
                    damage_per_hit += primary_power * (bonus / 100.) * (rage / 100.);
                }
                let crit_bonus = self.heroes[hero].effects.crit_damage_bonus();
                for (chance, extra_damage) in self.heroes[hero].effects.crit_chances() {
                    if self.roll_percent(chance) {
                        damage_per_hit *= 1. + (extra_damage + crit_bonus) / 100.;
                    }
                }
                if attack.template == "AttackWithCritChanceSkill"
                    && self.roll_percent(attack.parameter("chance", 0.))
                {
                    damage_per_hit *=
                        1. + attack.parameter("extra_damage_in_percent", 0.) / 100.;
                }
                let mut purge_after_hit = false;
                if attack.template == "BurnBuffsOnAttack"
                    && self.roll_percent(attack.parameter("chance", 0.))
                {
                    let buffs = self.enemies[i].effects.blessing_count();
                    let bonus = attack.parameter("bonus_damage_in_percent", 0.);
                    if buffs > 0 && bonus > 0. {
                        damage_per_hit *= 1. + (buffs as f32) * (bonus / 100.);
                        purge_after_hit = attack.parameter("remove_effects", 0.) == 1.;
                    }
                }
                let mut cleanse_after_hit = false;
                let burn_curses = self.heroes[hero].effects.burn_curses_on_attack();
                let target_curses = self.enemies[i].effects.curse_count();
                if target_curses > 0 {
                    for (chance, bonus_pct, remove_effects) in burn_curses {
                        if self.roll_percent(chance) {
                            damage_per_hit *= 1. + (target_curses as f32) * (bonus_pct / 100.);
                            if remove_effects {
                                cleanse_after_hit = true;
                            }
                        }
                    }
                }
                let target_hp_ratio = self.enemies[i].hp_ratio();
                for (life_pct, dmg_pct, chance) in self.heroes[hero].effects.execute_on_attack() {
                    if target_hp_ratio <= life_pct / 100. && self.roll_percent(chance) {
                        damage_per_hit += primary_power * (dmg_pct / 100.);
                    }
                }
                let own_buffs = self.heroes[hero].effects.blessing_count();
                let mut purge_own_buffs = false;
                if own_buffs > 0 {
                    for (chance, inc, remove) in self.heroes[hero].effects.increase_damage_per_buff()
                    {
                        if self.roll_percent(chance) {
                            damage_per_hit *= 1. + (own_buffs as f32) * (inc / 100.);
                            if remove {
                                purge_own_buffs = true;
                            }
                        }
                    }
                }
                if purge_own_buffs {
                    self.heroes[hero].purge_effects();
                }
                let actual_defender = self.resolve_protect_target(Source::pig(i));
                let target_idx = actual_defender.index;
                let missed = self.attack_missed(Source::bird(hero), actual_defender);
                let normalized_hit = if missed {
                    0
                } else {
                    let eff_hit = self.apply_aura_incoming_modifiers(
                        Source::bird(hero),
                        actual_defender,
                        damage_per_hit,
                    );
                    self.enemies[target_idx].damage_amount(eff_hit)
                };
                normalized_damage += normalized_hit;
                // Shared native attack coroutine grants before damage resolution,
                // including zero/missed hits; firstTarget is shared by all hits.
                self.attack_rage(hero, &mut first_rage_target);
                let damage = self.enemies[target_idx].receive_normalized_damage(normalized_hit);
                if purge_after_hit && !missed {
                    self.enemies[target_idx].purge_effects();
                }
                if cleanse_after_hit && !missed {
                    self.enemies[target_idx].effects.cleanse();
                }
                primary_damage += damage;
                total += damage;
                total += self.trigger_volley(actual_defender, damage);
                total += self.trigger_aoe_curse(actual_defender, damage);
                if !missed {
                    let reaction = self.enemies[target_idx].effects.retaliation_damage(damage);
                    self.heroes[hero].damage(reaction);
                    self.trigger_on_hit_blessings(Source::bird(hero), actual_defender);
                    self.trigger_attacker_stun_auras(Source::bird(hero), actual_defender);
                }
                self.healing_attack_hit(Source::bird(hero), attack, normalized_hit);
                self.apply_leech_heal(Source::bird(hero), damage);
                if !missed {
                    self.trigger_leech_blessings_for_health(Source::bird(hero), actual_defender);
                    for (chance, reduce_turns, all_enemies) in
                        self.heroes[hero].effects.reset_charge_on_attack()
                    {
                        if self.roll_percent(chance) {
                            if all_enemies {
                                for e in &mut self.enemies {
                                    if e.alive() {
                                        e.ai.increase_charge_turns(reduce_turns);
                                    }
                                }
                            } else if self.enemies[target_idx].alive() {
                                self.enemies[target_idx]
                                    .ai
                                    .increase_charge_turns(reduce_turns);
                            }
                        }
                    }
                    if !self.enemies[target_idx].alive() {
                        for c in self.heroes[hero].effects.kill_undead_chances() {
                            if self.roll_percent(c) {
                                self.enemies[target_idx].ai.undead_revive = None;
                            }
                        }
                    }
                    for c in self.heroes[hero].effects.dispel_on_attack_chances() {
                        if self.enemies[target_idx].alive() && self.roll_percent(c) {
                            self.enemies[target_idx].purge_effects();
                        }
                    }
                    for (c, pct) in self.heroes[hero].effects.chain_auras() {
                        if self.roll_percent(c) {
                            let others: Vec<usize> = self
                                .enemies
                                .iter()
                                .enumerate()
                                .filter(|(idx, e)| *idx != target_idx && e.alive())
                                .map(|(idx, _)| idx)
                                .collect();
                            if !others.is_empty() {
                                let chain_idx = others[self.random_index(others.len())];
                                let hit = self.enemies[chain_idx]
                                    .damage_amount(primary_power * (pct / 100.));
                                total += self.enemies[chain_idx].receive_normalized_damage(hit);
                            }
                        }
                    }
                    for (c, pct) in self.heroes[hero].effects.chance_to_damage_banner() {
                        if self.roll_percent(c) {
                            let banner_idx = self
                                .enemies
                                .iter()
                                .position(|e| {
                                    e.alive() && e.name.to_ascii_lowercase().contains("banner")
                                })
                                .or_else(|| self.enemies[target_idx].alive().then_some(target_idx));
                            if let Some(b_idx) = banner_idx {
                                let hit = self.enemies[b_idx]
                                    .damage_amount(primary_power * (pct / 100.));
                                total += self.enemies[b_idx].receive_normalized_damage(hit);
                            }
                        }
                    }
                    if self.enemies[target_idx].alive()
                        && self.enemies[target_idx]
                            .name
                            .to_ascii_lowercase()
                            .contains("banner")
                    {
                        let target_hp_pct = self.enemies[target_idx].hp_ratio() * 100.;
                        for (bonus_dmg, threshold, c) in
                            self.heroes[hero].effects.bonus_damage_to_banner()
                        {
                            if target_hp_pct <= threshold && self.roll_percent(c) {
                                let hit = self.enemies[target_idx]
                                    .damage_amount(primary_power * (bonus_dmg / 100.));
                                total += self.enemies[target_idx].receive_normalized_damage(hit);
                            }
                        }
                    }
                    for (c, heal_pct, heal_all) in self.heroes[hero].effects.heal_after_attack() {
                        if self.roll_percent(c) {
                            if heal_all {
                                for ally in &mut self.heroes {
                                    if ally.alive() {
                                        ally.heal_percent(ally.max_hp, heal_pct);
                                    }
                                }
                            } else if self.heroes[hero].alive() {
                                let max_hp = self.heroes[hero].max_hp;
                                self.heroes[hero].heal_percent(max_hp, heal_pct);
                            }
                        }
                    }
                    for (c, min_amt, max_amt) in self.heroes[hero].effects.drop_coins_after_attack()
                    {
                        if self.roll_percent(c) {
                            let lo = min_amt.min(max_amt);
                            let hi = min_amt.max(max_amt);
                            let gained = if lo == hi {
                                lo
                            } else {
                                lo + (self.random_index((hi - lo + 1) as usize) as u32)
                            };
                            self.stolen_gold = self.stolen_gold.saturating_add(gained);
                        }
                    }
                    for (skill_id, c, dmg_inc, dur) in
                        self.heroes[hero].effects.boost_after_attack()
                    {
                        if self.roll_percent(c) {
                            self.heroes[hero].effects.apply(
                                skill_id,
                                Source::bird(hero),
                                dur,
                                EffectKind::AttackBonus(dmg_inc),
                            );
                        }
                    }
                    if self.enemies[target_idx].alive() {
                        let hp_pct = self.enemies[target_idx].hp_ratio() * 100.;
                        for (threshold, c) in self.heroes[hero].effects.finish_target() {
                            if hp_pct <= threshold && self.roll_percent(c) {
                                let rem = self.enemies[target_idx].hp;
                                total += self.enemies[target_idx].receive_normalized_damage(rem);
                                break;
                            }
                        }
                    }
                    for (skill_id, c, red, dur) in self.heroes[hero].effects.shield_after_attack()
                    {
                        if self.roll_percent(c) {
                            self.heroes[hero].effects.apply(
                                skill_id,
                                Source::bird(hero),
                                dur,
                                EffectKind::Protection(red),
                            );
                        }
                    }
                    for (c, spread_all) in self.heroes[hero].effects.spread_curses_on_attack() {
                        if self.roll_percent(c) {
                            let curses: Vec<_> = self.enemies[target_idx]
                                .effects
                                .entries()
                                .iter()
                                .filter(|e| e.kind.is_curse())
                                .copied()
                                .collect();
                            if !curses.is_empty() {
                                let others: Vec<usize> = self
                                    .enemies
                                    .iter()
                                    .enumerate()
                                    .filter(|(idx, e)| *idx != target_idx && e.alive())
                                    .map(|(idx, _)| idx)
                                    .collect();
                                if !others.is_empty() {
                                    let chosen: Vec<usize> = if spread_all {
                                        others
                                    } else {
                                        vec![others[self.random_index(others.len())]]
                                    };
                                    for o_idx in chosen {
                                        for curse in &curses {
                                            self.enemies[o_idx].effects.apply(
                                                curse.skill_id,
                                                Source::bird(hero),
                                                curse.turns,
                                                curse.kind,
                                            );
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                if attack.template == "AttackAndStealCoins" && !missed {
                    let coins = attack.parameter("coins", 0.).max(0.) as u32;
                    self.stolen_gold = self.stolen_gold.saturating_add(coins);
                }
                if damage > 0 {
                    if let Some((min_amt, max_amt)) =
                        self.enemies[target_idx].effects.full_pockets()
                    {
                        let lo = min_amt.min(max_amt);
                        let hi = min_amt.max(max_amt);
                        let gained = if lo == hi {
                            lo
                        } else {
                            lo + (self.random_index((hi - lo + 1) as usize) as u32)
                        };
                        self.stolen_gold = self.stolen_gold.saturating_add(gained);
                    }
                    if let Some(explode_pct) =
                        self.enemies[target_idx].effects.self_destruct_on_hit_percent()
                    {
                        let blast = percent(self.enemies[target_idx].attack_value(), explode_pct);
                        self.heroes[hero].damage(blast);
                        self.enemies[target_idx].hp = 0;
                    }
                }
                total += self.collateral_hit(Source::bird(hero), actual_defender, attack);
            }
            total += self.secondary_attack_finish(
                Source::bird(hero),
                Source::pig(i),
                attack,
                primary_power,
            );
            if !self.enemies[i].alive() {
                continue;
            }
            let source = Source::bird(hero);
            let effect_targets: Vec<usize> = if share_effect && !all {
                (0..self.enemies.len())
                    .filter(|&j| self.enemies[j].alive())
                    .collect()
            } else {
                vec![i]
            };
            for &eff_idx in &effect_targets {
                let target_pig = Source::pig(eff_idx);
                if attack.template == "AttackAndApplyDotSkill"
                    && self.roll_percent(attack.parameter("dot_chance", 100.))
                {
                    self.apply_target_effect(
                        target_pig,
                        attack.id,
                        source,
                        attack.duration,
                        EffectKind::Poison(percent(
                            power,
                            attack.parameter("dot_damage_in_percent", 0.),
                        )),
                    );
                }
                if attack.template == "SimpleAttackWithTauntSkill" {
                    self.apply_target_effect(
                        target_pig,
                        attack.id,
                        source,
                        attack.duration,
                        EffectKind::Taunt(hero),
                    );
                }
                if attack.template == "AttackWithDamageDebuffSkill"
                    && self.roll_percent(attack.parameter("chance", 100.))
                {
                    self.apply_target_effect(
                        target_pig,
                        attack.id,
                        source,
                        attack.duration,
                        EffectKind::Weakness(attack.parameter("reduction_in_percent", 0.)),
                    );
                }
                if attack.template == "AttackWithIncreaseDamageReceived"
                    && (!attack.has_parameter("effect_only_target") || eff_idx == target || share_effect)
                    && self.roll_percent(attack.parameter("chance", 100.))
                {
                    self.apply_target_effect(
                        target_pig,
                        attack.id,
                        source,
                        attack.duration,
                        EffectKind::Vulnerability(attack.parameter("increase_in_percent", 0.)),
                    );
                }
                // ApplyWetOnTargets: deals damage, applies Wet, and optionally
                // applies Vulnerability (increase_in_percent). Native template.
                if attack.template == "ApplyWetOnTargets" {
                    self.apply_target_effect(
                        target_pig,
                        attack.id,
                        source,
                        attack.duration,
                        EffectKind::Wet,
                    );
                    if attack.has_parameter("increase_in_percent") {
                        self.apply_target_effect(
                            target_pig,
                            attack.id,
                            source,
                            attack.duration,
                            EffectKind::Vulnerability(attack.parameter("increase_in_percent", 0.)),
                        );
                    }
                }
                // ApplyGooOnTargets: deals damage, applies Goo (attacker damage
                // reduction). reduce_damage_in_percent is the goo weakness value.
                if attack.template == "ApplyGooOnTargets" {
                    self.apply_target_effect(
                        target_pig,
                        attack.id,
                        source,
                        attack.duration,
                        EffectKind::Goo(attack.parameter("reduce_damage_in_percent", 0.)),
                    );
                }
                // AttackAndApplyAoeCurse: spreads damage_spread% of subsequent
                // damage taken to all other living allies of the cursed target.
                if attack.template == "AttackAndApplyAoeCurse" {
                    self.apply_target_effect(
                        target_pig,
                        attack.id,
                        source,
                        attack.duration,
                        EffectKind::AoeCurse(attack.parameter("damage_spread", 0.)),
                    );
                }
                // AttackAndApplyHealOnAttackSkill: curses target so attackers heal
                // health_in_percent% of their max_hp on each hit.
                if attack.template == "AttackAndApplyHealOnAttackSkill"
                    && self.roll_percent(attack.parameter("chance", 100.))
                {
                    self.apply_target_effect(
                        target_pig,
                        attack.id,
                        source,
                        attack.duration,
                        EffectKind::HealAttackerOnHit(attack.parameter("health_in_percent", 0.)),
                    );
                }
                // AttackAndApplyDotAndHealSkill: applies periodic damage + caster heal.
                if attack.template == "AttackAndApplyDotAndHealSkill"
                    && self.roll_percent(attack.parameter("dot_chance", 100.))
                {
                    let damage_base = if attack.parameter("use_total_of_damage", 0.) == 1. {
                        Some(normalized_damage as f32)
                    } else {
                        None
                    };
                    self.apply_target_effect(
                        target_pig,
                        attack.id,
                        source,
                        attack.duration,
                        EffectKind::DotAndHeal {
                            damage_base,
                            dot_damage_percent: attack.parameter("dot_damage_in_percent", 0.),
                            dot_heal_percent: attack.parameter("dot_heal_in_percent", 0.),
                        },
                    );
                }
                // AttackAndApplyVolleySkill: curses target to take volley_in_percent%
                // extra damage per hit received.
                if attack.template == "AttackAndApplyVolleySkill"
                    && self.roll_percent(attack.parameter("chance", 100.))
                {
                    self.apply_target_effect(
                        target_pig,
                        attack.id,
                        source,
                        attack.duration,
                        EffectKind::Volley(attack.parameter("volley_in_percent", 0.)),
                    );
                }
                // AttackAndResetCharge: increases charging enemy's remaining charge turns.
                if attack.template == "AttackAndResetCharge"
                    && self.enemies[eff_idx].ai.charging_turns().is_some()
                    && self.roll_percent(attack.parameter("chance", 0.))
                {
                    self.enemies[eff_idx]
                        .ai
                        .increase_charge_turns(attack.parameter("reduce_charge", 0.) as u32);
                }
                // StunCursedSkill: stuns target if it has any active curse.
                if attack.template == "StunCursedSkill"
                    && self.enemies[eff_idx].effects.has_curse()
                    && self.roll_percent(attack.parameter("chance_to_stun_cursed", 0.))
                {
                    self.apply_target_effect(
                        target_pig,
                        attack.id,
                        source,
                        attack.parameter("duration", attack.duration as f32) as i32,
                        EffectKind::Stun,
                    );
                }
                self.stunning_attack_finish(source, target_pig, attack, normalized_damage);
                self.healing_debuff_attack_finish(source, target_pig, attack, normalized_damage);
                if attack.template == "AttackWithPurgeSkill"
                    && self.roll_percent(attack.parameter("purge_chance", 0.))
                {
                    self.enemies[eff_idx].purge_effects();
                }
            }
        }
        self.collateral_stun_finish(
            Source::bird(hero),
            Source::pig(target),
            attack,
            &collateral_targets,
            primary_damage,
        );
        self.trigger_mirror_attacks(Source::bird(hero), Source::pig(target));
        for (chance, damage_percent) in self.heroes[hero].effects.aoe_after_attack() {
            if !self.heroes[hero].alive() || !self.roll_percent(chance) {
                continue;
            }
            let raw = self.heroes[hero].attack_float_value() * (damage_percent / 100.);
            for idx in 0..self.enemies.len() {
                if self.enemies[idx].alive() {
                    let hit = self.enemies[idx].damage_amount(raw);
                    self.enemies[idx].receive_normalized_damage(hit);
                }
            }
        }
        self.say(format!("{name}: {} deals {total} damage.", attack.name));
        self.check_death_passives();
        self.trace_state();
        Ok(())
    }

    pub(crate) fn execute_rage_skill_template(
        &mut self,
        caster: Source,
        rage_skill: &SkillDefinition,
        power: i32,
    ) -> Result<(), &'static str> {
        let hero = if caster.side == Side::Birds {
            caster.index
        } else {
            0
        };
        let _ = hero;
        match rage_skill.template {
            "RageRedBird" => {
                if let Some(target) = self
                    .enemies
                    .iter()
                    .enumerate()
                    .filter(|(_, e)| e.alive())
                    .max_by_key(|(_, e)| e.hp)
                    .map(|(i, _)| i)
                {
                    self.enemies[target].damage(percent(
                        power,
                        rage_skill.parameter("damage_in_percent", 0.),
                    ));
                }
            }
            "RageYellowBird" => {
                for _ in 0..rage_skill.parameter("attack_count", 0.) as usize {
                    let Some(target) = self.random_enemy() else {
                        break;
                    };
                    let living: Vec<_> = self
                        .heroes
                        .iter()
                        .enumerate()
                        .filter(|(_, h)| h.alive())
                        .map(|(i, _)| i)
                        .collect();
                    if living.is_empty() {
                        break;
                    }
                    let attacker = living[self.random_index(living.len())];
                    self.strike(attacker, target)?;
                }
            }
            "RageWhiteBird" => {
                for ally in self.heroes.iter_mut().filter(|h| h.alive()) {
                    ally.heal_percent(
                        ally.max_hp,
                        rage_skill.parameter("health_in_percent", 0.),
                    );
                    ally.effects.cleanse();
                }
            }
            "RageBlackBird" | "RagePrincePorky" => {
                let dmg = percent(power, rage_skill.parameter("damage_in_percent", 0.));
                if rage_skill.parameter("all", 0.) >= 1.0 {
                    for enemy in self.enemies.iter_mut().filter(|e| e.alive()) {
                        enemy.damage(dmg);
                    }
                } else if let Some(target) = self.random_enemy() {
                    self.enemies[target].damage(dmg);
                }
            }
            "RageBlueBird" => {
                if let Some(target) = self.random_enemy() {
                    self.enemies[target].damage(percent(
                        power,
                        rage_skill.parameter("damage_in_percent", 0.),
                    ));
                }
                if let Some(target) = self.random_enemy() {
                    self.enemies[target].effects.apply(
                        rage_skill.id,
                        caster,
                        rage_skill.parameter("stun_duration", 1.) as i32,
                        EffectKind::Stun,
                    );
                }
                if let Some(target) = self.random_enemy() {
                    self.enemies[target].purge_effects();
                }
            }
            "RageSonic" => {
                let dmg = percent(power, rage_skill.parameter("damage_in_percent", 0.));
                let reduce_charge = rage_skill.parameter("reduce_charge", 0.) as i32;
                let all = rage_skill.parameter("all", 0.) >= 1.0;
                for i in 0..self.enemies.len() {
                    if !self.enemies[i].alive() {
                        continue;
                    }
                    if all || i == 0 {
                        self.enemies[i].damage(dmg);
                        if reduce_charge > 0 && self.enemies[i].alive() {
                            self.enemies[i]
                                .ai
                                .increase_charge_turns(reduce_charge as u32);
                        }
                        if !all {
                            break;
                        }
                    }
                }
            }
            "RageAdventurer" => {
                let dmg = percent(power, rage_skill.parameter("damage_in_percent", 0.));
                let chance = rage_skill.parameter("chance", 0.);
                let duration = rage_skill.parameter("duration", 1.) as i32;
                let all = rage_skill.parameter("all", 0.) >= 1.0;
                for i in 0..self.enemies.len() {
                    if !self.enemies[i].alive() {
                        continue;
                    }
                    self.enemies[i].damage(dmg);
                    if self.enemies[i].alive() && self.roll_percent(chance) {
                        self.enemies[i]
                            .effects
                            .apply(rage_skill.id, caster, duration, EffectKind::Stun);
                    }
                    if !all {
                        break;
                    }
                }
            }
            "RageValkyre" => {
                let dmg = percent(power, rage_skill.parameter("damage_in_percent", 0.));
                let collateral = percent(
                    power,
                    rage_skill.parameter("collateral_damage_in_percent", 0.),
                );
                let mut extra = rage_skill.parameter("additional_enemies_affected", 0.) as usize;
                let mut primary = None;
                for i in 0..self.enemies.len() {
                    if self.enemies[i].alive() {
                        self.enemies[i].damage(dmg);
                        primary = Some(i);
                        break;
                    }
                }
                for i in 0..self.enemies.len() {
                    if Some(i) == primary || extra == 0 || !self.enemies[i].alive() {
                        continue;
                    }
                    self.enemies[i].damage(collateral);
                    extra -= 1;
                }
            }
            "HealAndAddRage" => {
                let hp_pct = rage_skill.parameter("health_in_percent", 0.);
                let inc_rage = rage_skill.parameter("increase_rage", 0.).max(0.);
                let all = rage_skill.has_parameter("all");
                for (i, ally) in self.heroes.iter_mut().enumerate() {
                    if ally.alive() && (all || i == hero) {
                        ally.heal_percent(ally.max_hp, hp_pct);
                    }
                }
                self.gain_rage(inc_rage);
            }
            _ => {
                let _ = hero;
                return Err("Unsupported rage skill template");
            }
        }
        for (pct_hp, pct_banner) in self.heroes[hero].effects.heal_ally_after_rage() {
            for ally in &mut self.heroes {
                if ally.alive() {
                    let pct = if ally.name.to_ascii_lowercase().contains("banner") {
                        pct_banner
                    } else {
                        pct_hp
                    };
                    ally.heal_percent(ally.max_hp, pct);
                }
            }
        }
        for (strongest, dmg_pct) in self.heroes[hero].effects.attack_enemy_after_rage() {
            let living: Vec<usize> = self
                .enemies
                .iter()
                .enumerate()
                .filter(|(_, e)| e.alive())
                .map(|(idx, _)| idx)
                .collect();
            if !living.is_empty() {
                let target_idx = if strongest {
                    living
                        .into_iter()
                        .max_by_key(|&idx| self.enemies[idx].hp)
                        .unwrap_or(0)
                } else {
                    living[self.random_index(living.len())]
                };
                let dmg = percent(self.heroes[hero].attack_value(), dmg_pct);
                self.enemies[target_idx].damage(dmg);
            }
        }
        let rage_revenges: Vec<(usize, f32)> = self
            .enemies
            .iter()
            .enumerate()
            .filter(|(_, e)| e.alive())
            .flat_map(|(idx, e)| {
                e.effects
                    .revenge_own_rage_use()
                    .into_iter()
                    .map(move |pct| (idx, pct))
            })
            .collect();
        for (enemy_idx, dmg_pct) in rage_revenges {
            if self.heroes[hero].alive() && self.enemies[enemy_idx].alive() {
                let raw = self.enemies[enemy_idx].attack_float_value() * (dmg_pct / 100.);
                let hit = self.heroes[hero].damage_amount(raw);
                self.heroes[hero].receive_normalized_damage(hit);
            }
        }
        Ok(())
    }

    pub fn use_consumable_skill(
        &mut self,
        skill_id: &str,
        hero: usize,
        amount: f32,
    ) -> Result<(), &'static str> {
        if self.outcome != Outcome::Active {
            return Err("Battle has already ended");
        }
        if self.consumables_blocked {
            return Err("Consumables are blocked");
        }
        if hero >= self.heroes.len() || !self.heroes[hero].alive() {
            return Err("Invalid hero target");
        }
        let skill = SKILLS
            .iter()
            .find(|s| s.id == skill_id)
            .ok_or("Unknown consumable skill")?;
        match skill.template {
            "SimpleHealSkill" => {
                self.heroes[hero].heal(amount.round() as i32);
            }
            "IncreaseRageSkill" => {
                self.gain_rage(amount.max(0.));
            }
            "XPMultiplierSkill" => {
                self.xp_multiplier = self.xp_multiplier.max(amount);
            }
            "SimpleDealDamageSkill" => {
                let dmg = amount.round() as i32;
                for enemy in self.enemies.iter_mut().filter(|e| e.alive()) {
                    enemy.damage(dmg);
                }
            }
            "IncreaseEnergySkill" => {
                self.bonus_energy += amount.round() as i32;
            }
            _ => return Err("Unsupported consumable skill template"),
        }
        self.resolve();
        Ok(())
    }

    /// Uses an owned consumable item (`item_type == 5`) from `profile.resources`
    /// on `hero`, honoring `RestockSkill` (`Effects::restock_chance`) before
    /// decrementing the stack. Returns `Ok(true)` if Restock kept the item.
    pub fn use_consumable(
        &mut self,
        profile: &mut Profile,
        resource_id: &str,
        hero: usize,
    ) -> Result<bool, &'static str> {
        if self.outcome != Outcome::Active {
            return Err("Battle has already ended");
        }
        if self.consumables_blocked {
            return Err("Consumables are blocked");
        }
        if hero >= self.heroes.len() || !self.heroes[hero].alive() {
            return Err("Invalid hero target");
        }
        let def = resources::definition(resource_id).ok_or("Unknown resource ID")?;
        if def.item_type != 5 {
            return Err("Resource is not a consumable");
        }
        let stack = profile
            .resources
            .get(def.id)
            .filter(|s| s.value > 0)
            .ok_or("Consumable is not owned")?;

        if let Some(rank_str) = def.id.strip_prefix("potion_healing_all_") {
            let rank = rank_str.parse::<i32>().unwrap_or(1).max(1);
            let heal = 60 + rank * 40 + (stack.level.max(1) - 1) * 15;
            for ally in &mut self.heroes {
                if ally.alive() {
                    ally.heal(heal);
                }
            }
            self.resolve();
        } else if let Some(rank_str) = def.id.strip_prefix("potion_healing_") {
            let rank = rank_str.parse::<i32>().unwrap_or(0) + 1;
            let heal = 90. + (rank as f32) * 55. + ((stack.level.max(1) - 1) as f32) * 20.;
            self.use_consumable_skill("consumable_support_healing", hero, heal)?;
        } else if let Some(rank_str) = def.id.strip_prefix("potion_rage_") {
            let rank = rank_str.parse::<u32>().unwrap_or(1).clamp(1, 4);
            self.use_consumable_skill("consumable_increase_rage", hero, (rank * 25) as f32)?;
        } else if def.id == "potion_purify_01" {
            self.heroes[hero].effects.cleanse();
            self.resolve();
        } else if def.id == "potion_purify_02" {
            for ally in &mut self.heroes {
                if ally.alive() {
                    ally.effects.cleanse();
                }
            }
            self.resolve();
        } else if def.id == "potion_xp_01" {
            self.use_consumable_skill("consumable_increase_xp_gain", hero, 2.0)?;
        } else if def.id == "potion_damage_all_01" {
            self.use_consumable_skill("consumable_offensive_damage", hero, 99_999.0)?;
        } else if def.id == "potion_energy" {
            self.use_consumable_skill("consumable_increase_energy", hero, 15.0)?;
        } else {
            return Err("Unsupported consumable item");
        }

        let restock = self.heroes[hero].effects.restock_chance();
        let kept = restock > 0. && self.roll_percent(restock);
        if !kept {
            profile.resources.consume(def.id, 1)?;
        }
        Ok(kept)
    }

    fn random_index(&mut self, length: usize) -> usize {
        let limit = u64::MAX - u64::MAX % length as u64;
        loop {
            self.rng_state = self.rng_state.wrapping_add(0x9e3779b97f4a7c15);
            let mut value = self.rng_state;
            value = (value ^ (value >> 30)).wrapping_mul(0xbf58476d1ce4e5b9);
            value = (value ^ (value >> 27)).wrapping_mul(0x94d049bb133111eb);
            value ^= value >> 31;
            if value < limit {
                return (value % length as u64) as usize;
            }
        }
    }

    fn roll_percent(&mut self, percent: f32) -> bool {
        if percent >= 100. {
            true
        } else if percent <= 0. {
            false
        } else {
            (self.random_index(1_000_000) as f32) < percent * 10000.
        }
    }

    fn advance_effect_clock(&mut self, side: Side) {
        let mut delayed_hits = Vec::new();
        for (i, fighter) in self.heroes.iter_mut().enumerate() {
            for (damage, all) in fighter.advance_effects(side) {
                delayed_hits.push((Side::Birds, i, damage, all));
            }
        }
        for (i, fighter) in self.enemies.iter_mut().enumerate() {
            for (damage, all) in fighter.advance_effects(side) {
                delayed_hits.push((Side::Pigs, i, damage, all));
            }
            if side == Side::Pigs && fighter.hp <= 0 {
                if let Some((turns, pct)) = fighter.ai.undead_revive {
                    if turns <= 1 {
                        fighter.hp = percent(fighter.max_hp, pct).max(1);
                        fighter.death_passives_triggered = false;
                        fighter.ai.undead_revive = None;
                    } else {
                        fighter.ai.undead_revive = Some((turns - 1, pct));
                    }
                }
            }
        }
        for (target_side, target_idx, damage, all) in delayed_hits {
            let group = match target_side {
                Side::Birds => &mut self.heroes,
                Side::Pigs => &mut self.enemies,
            };
            for (i, fighter) in group.iter_mut().enumerate() {
                if !fighter.alive() || (!all && i != target_idx) {
                    continue;
                }
                let hit = fighter.damage_amount(damage);
                fighter.receive_normalized_damage(hit);
            }
        }
        let mut periodic_hazards = Vec::new();
        let mut scaled_hazards = Vec::new();
        let mut periodic_hots = Vec::new();
        let mut delayed_summons = Vec::new();
        let mut amplify_ticks = Vec::new();
        let mut periodic_applies = Vec::new();
        let mut stunned_damages = Vec::new();
        let mut chance_self_heals = Vec::new();
        let mut periodic_taunts = Vec::new();
        let mut periodic_purifies = Vec::new();
        let mut periodic_heal_weakest = Vec::new();
        let mut reduce_charges = Vec::new();
        for (i, fighter) in self.heroes.iter_mut().enumerate() {
            if !fighter.alive() {
                continue;
            }
            let stunned = fighter.effects.is_stunned();
            let ticks = fighter.effects.advance_periodic_ticks(side);
            for h in ticks.hazards {
                periodic_hazards.push((Side::Birds, i, h));
            }
            for pct in ticks.scaled_hazards {
                scaled_hazards.push((Side::Birds, i, pct));
            }
            for h in ticks.hots {
                periodic_hots.push((Side::Birds, i, h));
            }
            for a in ticks.amplify_per_turn {
                amplify_ticks.push((Side::Birds, i, a));
            }
            for p in ticks.periodic_applies {
                periodic_applies.push((Side::Birds, i, p));
            }
            if stunned {
                for raw in ticks.stunned_damages {
                    stunned_damages.push((Side::Birds, i, raw));
                }
            }
            for (hp_pct, chance) in ticks.chance_self_heals {
                chance_self_heals.push((Side::Birds, i, hp_pct, chance));
            }
            for (skill_id, chance, duration) in ticks.periodic_taunts {
                periodic_taunts.push((Side::Birds, i, skill_id, chance, duration));
            }
            for chance in ticks.periodic_purifies {
                periodic_purifies.push((Side::Birds, chance));
            }
            for (chance, heal_pct) in ticks.periodic_heal_weakest {
                periodic_heal_weakest.push((Side::Birds, chance, heal_pct));
            }
        }
        for (i, fighter) in self.enemies.iter_mut().enumerate() {
            if !fighter.alive() {
                continue;
            }
            let stunned = fighter.effects.is_stunned();
            let ticks = fighter.effects.advance_periodic_ticks(side);
            for h in ticks.hazards {
                periodic_hazards.push((Side::Pigs, i, h));
            }
            for pct in ticks.scaled_hazards {
                scaled_hazards.push((Side::Pigs, i, pct));
            }
            for h in ticks.hots {
                periodic_hots.push((Side::Pigs, i, h));
            }
            for s in ticks.summons {
                delayed_summons.push((i, s));
            }
            for a in ticks.amplify_per_turn {
                amplify_ticks.push((Side::Pigs, i, a));
            }
            for p in ticks.periodic_applies {
                periodic_applies.push((Side::Pigs, i, p));
            }
            if stunned {
                for raw in ticks.stunned_damages {
                    stunned_damages.push((Side::Pigs, i, raw));
                }
            }
            for (hp_pct, chance) in ticks.chance_self_heals {
                chance_self_heals.push((Side::Pigs, i, hp_pct, chance));
            }
            for (skill_id, chance, duration) in ticks.periodic_taunts {
                periodic_taunts.push((Side::Pigs, i, skill_id, chance, duration));
            }
            for chance in ticks.periodic_purifies {
                periodic_purifies.push((Side::Pigs, chance));
            }
            for (chance, heal_pct) in ticks.periodic_heal_weakest {
                periodic_heal_weakest.push((Side::Pigs, chance, heal_pct));
            }
            for (turns, chance) in fighter.effects.reduce_charge() {
                reduce_charges.push((i, turns, chance));
            }
        }
        for (target_side, bearer_idx, (skill_id, fixed_damage, random_target, stun_chance, stun_duration)) in periodic_hazards {
            let target_idx = if random_target {
                let group = match target_side {
                    Side::Birds => &self.heroes,
                    Side::Pigs => &self.enemies,
                };
                let living: Vec<usize> = group
                    .iter()
                    .enumerate()
                    .filter(|(_, f)| f.alive())
                    .map(|(idx, _)| idx)
                    .collect();
                if living.is_empty() {
                    continue;
                }
                living[self.random_index(living.len())]
            } else {
                bearer_idx
            };
            let target_src = match target_side {
                Side::Birds => Source::bird(target_idx),
                Side::Pigs => Source::pig(target_idx),
            };
            let target = match target_side {
                Side::Birds => &mut self.heroes[target_idx],
                Side::Pigs => &mut self.enemies[target_idx],
            };
            if target.alive() {
                if fixed_damage > 0 {
                    let hit = target.damage_amount(fixed_damage as f32);
                    target.receive_normalized_damage(hit);
                }
                if stun_chance > 0. && self.roll_percent(stun_chance) {
                    self.apply_target_effect(
                        target_src,
                        skill_id,
                        target_src,
                        stun_duration,
                        EffectKind::Stun,
                    );
                }
            }
        }
        for (target_side, bearer_idx, pct) in scaled_hazards {
            let target = match target_side {
                Side::Birds => &mut self.heroes[bearer_idx],
                Side::Pigs => &mut self.enemies[bearer_idx],
            };
            if target.alive() {
                let raw = target.max_hp as f32 * (pct / 100.);
                let hit = target.damage_amount(raw);
                target.receive_normalized_damage(hit);
            }
        }
        for (target_side, bearer_idx, (skill_id, source, inc_pct)) in amplify_ticks {
            let unit = match target_side {
                Side::Birds => &mut self.heroes[bearer_idx],
                Side::Pigs => &mut self.enemies[bearer_idx],
            };
            if unit.alive() {
                unit.effects
                    .apply(skill_id, source, -1, EffectKind::AttackBonus(inc_pct));
                unit.apply_max_health_boost(skill_id, source, -1, inc_pct);
            }
        }
        for (target_side, bearer_idx, raw) in stunned_damages {
            let target = match target_side {
                Side::Birds => &mut self.heroes[bearer_idx],
                Side::Pigs => &mut self.enemies[bearer_idx],
            };
            if target.alive() {
                let hit = target.damage_amount(raw);
                target.receive_normalized_damage(hit);
            }
        }
        for (target_side, bearer_idx, (skill_id, source, apply_kind, duration, random_target)) in
            periodic_applies
        {
            let target_idx = if random_target {
                let group = match target_side {
                    Side::Birds => &self.heroes,
                    Side::Pigs => &self.enemies,
                };
                let living: Vec<usize> = group
                    .iter()
                    .enumerate()
                    .filter(|(_, f)| f.alive())
                    .map(|(idx, _)| idx)
                    .collect();
                if living.is_empty() {
                    continue;
                }
                living[self.random_index(living.len())]
            } else {
                bearer_idx
            };
            let target_src = match target_side {
                Side::Birds => Source::bird(target_idx),
                Side::Pigs => Source::pig(target_idx),
            };
            match apply_kind {
                PeriodicApplyKind::AttackBonus(pct) => {
                    self.apply_target_effect(
                        target_src,
                        skill_id,
                        source,
                        duration,
                        EffectKind::AttackBonus(pct),
                    );
                }
                PeriodicApplyKind::Protection(pct) => {
                    self.apply_target_effect(
                        target_src,
                        skill_id,
                        source,
                        duration,
                        EffectKind::Protection(pct),
                    );
                }
                PeriodicApplyKind::Reflect(pct) => {
                    self.apply_target_effect(
                        target_src,
                        skill_id,
                        source,
                        duration,
                        EffectKind::PassiveReflect {
                            damage_percent: pct,
                            target_all: false,
                        },
                    );
                }
                PeriodicApplyKind::Stun { chance } => {
                    if self.roll_percent(chance) {
                        self.apply_target_effect(
                            target_src,
                            skill_id,
                            source,
                            duration,
                            EffectKind::Stun,
                        );
                    }
                }
            }
        }
        for (target_side, bearer_idx, (fixed_heal, pct, all)) in periodic_hots {
            let mut healed_events = Vec::new();
            let group = match target_side {
                Side::Birds => &mut self.heroes,
                Side::Pigs => &mut self.enemies,
            };
            for (idx, fighter) in group.iter_mut().enumerate() {
                if !fighter.alive() || (!all && idx != bearer_idx) {
                    continue;
                }
                let mut total_healed = 0;
                if fixed_heal > 0 {
                    fighter.queue_healing(fixed_heal as f32);
                    total_healed += fighter.resolve_healing();
                }
                if pct > 0. {
                    total_healed += fighter.heal_percent(fighter.max_hp, pct);
                }
                if total_healed > 0 {
                    healed_events.push((idx, total_healed));
                }
            }
            for (idx, amt) in healed_events {
                self.trigger_steal_heal(target_side, idx, amt);
            }
        }
        for (caster_idx, (table_index, amount)) in delayed_summons {
            self.execute_summon_table_index(caster_idx, table_index, amount);
        }
        for (s, idx, hp_pct, chance) in chance_self_heals {
            if self.roll_percent(chance) {
                let unit = match s {
                    Side::Birds => &mut self.heroes[idx],
                    Side::Pigs => &mut self.enemies[idx],
                };
                if unit.alive() {
                    unit.heal_percent(unit.max_hp, hp_pct);
                }
            }
        }
        for (s, idx, skill_id, chance, duration) in periodic_taunts {
            if self.roll_percent(chance) {
                let source = match s {
                    Side::Birds => Source::bird(idx),
                    Side::Pigs => Source::pig(idx),
                };
                let targets = match s {
                    Side::Birds => &mut self.enemies,
                    Side::Pigs => &mut self.heroes,
                };
                for target in targets {
                    if target.alive() && !target.effects.is_immune_to_taunt() {
                        target
                            .effects
                            .apply(skill_id, source, duration, EffectKind::Taunt(idx));
                    }
                }
            }
        }
        for (s, chance) in periodic_purifies {
            if self.roll_percent(chance) {
                let allies = match s {
                    Side::Birds => &mut self.heroes,
                    Side::Pigs => &mut self.enemies,
                };
                for ally in allies {
                    if ally.alive() {
                        ally.effects.cleanse();
                    }
                }
            }
        }
        for (s, chance, heal_pct) in periodic_heal_weakest {
            if self.roll_percent(chance) {
                let allies = match s {
                    Side::Birds => &mut self.heroes,
                    Side::Pigs => &mut self.enemies,
                };
                if let Some(weakest) = allies
                    .iter_mut()
                    .filter(|a| a.alive())
                    .min_by(|a, b| a.hp_ratio().total_cmp(&b.hp_ratio()))
                {
                    weakest.heal_percent(weakest.max_hp, heal_pct);
                }
            }
        }
        for (idx, turns, chance) in reduce_charges {
            if self.enemies[idx].alive() && self.roll_percent(chance) {
                self.enemies[idx].ai.reduce_charge_turns(turns);
            }
        }
        self.check_death_passives();
    }

    pub(crate) fn apply_aura_incoming_modifiers(
        &mut self,
        attacker: Source,
        defender: Source,
        mut amount: f32,
    ) -> f32 {
        let attacker_bird = match attacker.side {
            Side::Birds => self.heroes[attacker.index].bird,
            Side::Pigs => self.enemies[attacker.index].bird,
        };
        let shelter_chances = match defender.side {
            Side::Birds => self.heroes[defender.index]
                .effects
                .bird_shelter_chances(attacker_bird),
            Side::Pigs => self.enemies[defender.index]
                .effects
                .bird_shelter_chances(attacker_bird),
        };
        for chance in shelter_chances {
            if self.roll_percent(chance) {
                return 0.;
            }
        }
        let resilience = match defender.side {
            Side::Birds => self.heroes[defender.index]
                .effects
                .resilience_reduction_per_ally(),
            Side::Pigs => self.enemies[defender.index]
                .effects
                .resilience_reduction_per_ally(),
        };
        if resilience > 0. {
            let other_living = match defender.side {
                Side::Birds => self
                    .heroes
                    .iter()
                    .enumerate()
                    .filter(|(i, h)| *i != defender.index && h.alive())
                    .count(),
                Side::Pigs => self
                    .enemies
                    .iter()
                    .enumerate()
                    .filter(|(i, e)| *i != defender.index && e.alive())
                    .count(),
            };
            let reduction = (other_living as f32) * resilience;
            amount *= ((100. - reduction) / 100.).max(0.);
        }
        let (has_curse, debuff_reductions) = match defender.side {
            Side::Birds => (
                self.heroes[defender.index].effects.curse_count() > 0,
                self.heroes[defender.index].effects.reduce_debuffed_damage(),
            ),
            Side::Pigs => (
                self.enemies[defender.index].effects.curse_count() > 0,
                self.enemies[defender.index].effects.reduce_debuffed_damage(),
            ),
        };
        if has_curse {
            for (chance, red) in debuff_reductions {
                if self.roll_percent(chance) {
                    amount *= (1. - red / 100.).max(0.);
                }
            }
        }
        let taken_reductions = match defender.side {
            Side::Birds => self.heroes[defender.index].effects.reduce_damage_taken(),
            Side::Pigs => self.enemies[defender.index].effects.reduce_damage_taken(),
        };
        for (chance, red) in taken_reductions {
            if self.roll_percent(chance) {
                amount *= (1. - red / 100.).max(0.);
            }
        }
        let dodge_chances = match defender.side {
            Side::Birds => self.heroes[defender.index].effects.dodge_chances(),
            Side::Pigs => self.enemies[defender.index].effects.dodge_chances(),
        };
        for (chance, red) in dodge_chances {
            if self.roll_percent(chance) {
                amount *= (1. - red / 100.).max(0.);
            }
        }
        amount
    }

    pub(crate) fn trigger_steal_heal(&mut self, healed_side: Side, healed_idx: usize, amount: i32) {
        if amount <= 0 {
            return;
        }
        let steal_pct = match healed_side {
            Side::Birds => self.heroes[healed_idx].effects.steal_healing_percent(),
            Side::Pigs => self.enemies[healed_idx].effects.steal_healing_percent(),
        };
        if steal_pct > 0. {
            let stolen = percent(amount, steal_pct);
            let thief = match healed_side {
                Side::Birds => self.enemies.iter_mut().find(|e| e.alive()),
                Side::Pigs => self.heroes.iter_mut().find(|h| h.alive()),
            };
            if let Some(f) = thief {
                f.heal(stolen);
            }
        }
        let passives: Vec<(usize, f32, f32)> = match healed_side {
            Side::Birds => self
                .enemies
                .iter()
                .enumerate()
                .filter(|(_, e)| e.alive())
                .flat_map(|(i, e)| {
                    e.effects
                        .steal_heal_passives()
                        .into_iter()
                        .map(move |(c, int)| (i, c, int))
                })
                .collect(),
            Side::Pigs => self
                .heroes
                .iter()
                .enumerate()
                .filter(|(_, h)| h.alive())
                .flat_map(|(i, h)| {
                    h.effects
                        .steal_heal_passives()
                        .into_iter()
                        .map(move |(c, int)| (i, c, int))
                })
                .collect(),
        };
        for (idx, chance, intensity) in passives {
            if self.roll_percent(chance) {
                let stolen = (amount as f32 * intensity).round() as i32;
                match healed_side {
                    Side::Birds => self.enemies[idx].heal(stolen),
                    Side::Pigs => self.heroes[idx].heal(stolen),
                }
            }
        }
    }

    pub(crate) fn trigger_leech_blessings_for_health(
        &mut self,
        attacker: Source,
        defender: Source,
    ) {
        let procs = match attacker.side {
            Side::Birds => self.heroes[attacker.index]
                .effects
                .leech_blessings_for_health(),
            Side::Pigs => self.enemies[attacker.index]
                .effects
                .leech_blessings_for_health(),
        };
        if procs.is_empty() {
            return;
        }
        let has_blessing = match defender.side {
            Side::Birds => self.heroes[defender.index].effects.blessing_count() > 0,
            Side::Pigs => self.enemies[defender.index].effects.blessing_count() > 0,
        };
        if !has_blessing {
            return;
        }
        for (chance, health_pct, remove_effects, heal_all) in procs {
            if !self.roll_percent(chance) {
                continue;
            }
            if heal_all {
                let allies = match attacker.side {
                    Side::Birds => &mut self.heroes,
                    Side::Pigs => &mut self.enemies,
                };
                for ally in allies.iter_mut().filter(|f| f.alive()) {
                    ally.heal_percent(ally.max_hp, health_pct);
                }
            } else {
                let unit = match attacker.side {
                    Side::Birds => &mut self.heroes[attacker.index],
                    Side::Pigs => &mut self.enemies[attacker.index],
                };
                if unit.alive() {
                    unit.heal_percent(unit.max_hp, health_pct);
                }
            }
            if remove_effects {
                match defender.side {
                    Side::Birds => self.heroes[defender.index].purge_effects(),
                    Side::Pigs => self.enemies[defender.index].purge_effects(),
                }
            }
        }
    }

    pub(crate) fn trigger_attacker_stun_auras(&mut self, attacker: Source, defender: Source) {
        let effects = match attacker.side {
            Side::Birds => self.heroes[attacker.index].effects.stun_on_attack_effects(),
            Side::Pigs => self.enemies[attacker.index].effects.stun_on_attack_effects(),
        };
        for (skill_id, chance, duration) in effects {
            let defender_alive = match defender.side {
                Side::Birds => self.heroes[defender.index].alive(),
                Side::Pigs => self.enemies[defender.index].alive(),
            };
            if !defender_alive {
                break;
            }
            if self.roll_percent(chance) {
                self.apply_target_effect(defender, skill_id, attacker, duration, EffectKind::Stun);
            }
        }
    }

    pub(crate) fn check_death_passives(&mut self) {
        for _ in 0..8 {
            let mut newly_dead = Vec::new();
            for (i, h) in self.heroes.iter().enumerate() {
                if !h.alive() && !h.death_passives_triggered {
                    newly_dead.push(Source::bird(i));
                }
            }
            for (i, e) in self.enemies.iter().enumerate() {
                if !e.alive() && !e.death_passives_triggered {
                    newly_dead.push(Source::pig(i));
                }
            }
            if newly_dead.is_empty() {
                break;
            }
            for dead in newly_dead {
                let (
                    dmg_buffs,
                    hp_buffs,
                    fill_rage,
                    own_revenges,
                    egg_surprises,
                    death_summons,
                    dead_atk,
                ) = match dead.side {
                    Side::Birds => {
                        self.heroes[dead.index].death_passives_triggered = true;
                        (
                            self.heroes[dead.index].effects.death_damage_buff_percents(),
                            self.heroes[dead.index].effects.death_health_buff_percents(),
                            self.heroes[dead.index].effects.fill_rage_on_knockout(),
                            self.heroes[dead.index].effects.revenge_own_death(),
                            self.heroes[dead.index].effects.egg_surprise_on_death(),
                            Vec::new(),
                            self.heroes[dead.index].attack_float_value(),
                        )
                    }
                    Side::Pigs => {
                        self.enemies[dead.index].death_passives_triggered = true;
                        (
                            self.enemies[dead.index].effects.death_damage_buff_percents(),
                            self.enemies[dead.index].effects.death_health_buff_percents(),
                            self.enemies[dead.index].effects.fill_rage_on_knockout(),
                            self.enemies[dead.index].effects.revenge_own_death(),
                            self.enemies[dead.index].effects.egg_surprise_on_death(),
                            self.enemies[dead.index].effects.spawn_pigs_on_death(),
                            self.enemies[dead.index].attack_float_value(),
                        )
                    }
                };
                if fill_rage > 0. && dead.side == Side::Birds {
                    self.gain_rage((fill_rage.round() as u32) as f32);
                }
                {
                    let allies = match dead.side {
                        Side::Birds => &mut self.heroes,
                        Side::Pigs => &mut self.enemies,
                    };
                    for (idx, ally) in allies.iter_mut().enumerate() {
                        if idx == dead.index || !ally.alive() {
                            continue;
                        }
                        for pct in &dmg_buffs {
                            let bonus = (ally.attack as f32 * (*pct / 100.)).round() as i32;
                            ally.attack = ally.attack.saturating_add(bonus);
                        }
                        for pct in &hp_buffs {
                            let bonus = (ally.max_hp as f32 * (*pct / 100.)).round() as i32;
                            ally.max_hp = ally.max_hp.saturating_add(bonus);
                            ally.hp = (ally.hp + bonus).min(ally.max_hp);
                        }
                    }
                }
                for (pct, all) in own_revenges {
                    let raw = dead_atk * (pct / 100.);
                    match dead.side {
                        Side::Birds => {
                            if all {
                                for idx in 0..self.enemies.len() {
                                    if self.enemies[idx].alive() {
                                        let hit = self.enemies[idx].damage_amount(raw);
                                        self.enemies[idx].receive_normalized_damage(hit);
                                    }
                                }
                            } else if let Some(target_idx) = self.random_enemy() {
                                let hit = self.enemies[target_idx].damage_amount(raw);
                                self.enemies[target_idx].receive_normalized_damage(hit);
                            }
                        }
                        Side::Pigs => {
                            if all {
                                for idx in 0..self.heroes.len() {
                                    if self.heroes[idx].alive() {
                                        let hit = self.heroes[idx].damage_amount(raw);
                                        self.heroes[idx].receive_normalized_damage(hit);
                                    }
                                }
                            } else {
                                let living: Vec<usize> = self
                                    .heroes
                                    .iter()
                                    .enumerate()
                                    .filter(|(_, h)| h.alive())
                                    .map(|(i, _)| i)
                                    .collect();
                                if !living.is_empty() {
                                    let target_idx = living[self.random_index(living.len())];
                                    let hit = self.heroes[target_idx].damage_amount(raw);
                                    self.heroes[target_idx].receive_normalized_damage(hit);
                                }
                            }
                        }
                    }
                }
                for (dmg_pct, stun_chance, stun_duration, purge_chance) in egg_surprises {
                    if dead.side == Side::Birds {
                        let raw = dead_atk * (dmg_pct / 100.);
                        if let Some(target_idx) = self.random_enemy() {
                            let hit = self.enemies[target_idx].damage_amount(raw);
                            self.enemies[target_idx].receive_normalized_damage(hit);
                        }
                        if self.roll_percent(stun_chance) {
                            if let Some(target_idx) = self.random_enemy() {
                                self.enemies[target_idx].effects.apply(
                                    "egg_surprise_on_death",
                                    dead,
                                    stun_duration,
                                    EffectKind::Stun,
                                );
                            }
                        }
                        if self.roll_percent(purge_chance) {
                            if let Some(target_idx) = self.random_enemy() {
                                self.enemies[target_idx].purge_effects();
                            }
                        }
                    }
                }
                for (table_id, amount) in death_summons {
                    if dead.side == Side::Pigs {
                        self.execute_summon_table_id(dead.index, table_id, amount);
                    }
                }
                let defeat_dmg_pct = match dead.side {
                    Side::Birds => self.heroes[dead.index].effects.deal_damage_on_defeat(),
                    Side::Pigs => self.enemies[dead.index].effects.deal_damage_on_defeat(),
                };
                if defeat_dmg_pct > 0. {
                    let max_hp = match dead.side {
                        Side::Birds => self.heroes[dead.index].max_hp,
                        Side::Pigs => self.enemies[dead.index].max_hp,
                    };
                    let raw = max_hp as f32 * (defeat_dmg_pct / 100.);
                    let targets = match dead.side {
                        Side::Birds => &mut self.enemies,
                        Side::Pigs => &mut self.heroes,
                    };
                    for t in targets.iter_mut().filter(|f| f.alive()) {
                        let hit = t.damage_amount(raw);
                        t.receive_normalized_damage(hit);
                    }
                }
                let res_auras = match dead.side {
                    Side::Birds => self.heroes[dead.index].effects.resurrect_auras(),
                    Side::Pigs => self.enemies[dead.index].effects.resurrect_auras(),
                };
                for (chance, revive_pct) in res_auras {
                    if self.roll_percent(chance) {
                        let immunes = match dead.side {
                            Side::Birds => self.heroes[dead.index].effects.immune_after_revive(),
                            Side::Pigs => self.enemies[dead.index].effects.immune_after_revive(),
                        };
                        let unit = match dead.side {
                            Side::Birds => &mut self.heroes[dead.index],
                            Side::Pigs => &mut self.enemies[dead.index],
                        };
                        unit.knocked_out = false;
                        unit.death_passives_triggered = false;
                        unit.hp = percent(unit.max_hp, revive_pct).max(1);
                        for (skill_id, dur, imm_chance, imm_debuffs, red) in immunes {
                            if self.roll_percent(imm_chance) {
                                let unit = match dead.side {
                                    Side::Birds => &mut self.heroes[dead.index],
                                    Side::Pigs => &mut self.enemies[dead.index],
                                };
                                if red > 0. {
                                    unit.effects.apply(
                                        skill_id,
                                        dead,
                                        dur,
                                        EffectKind::Protection(red),
                                    );
                                }
                                if imm_debuffs {
                                    unit.effects.apply(
                                        skill_id,
                                        dead,
                                        dur,
                                        EffectKind::ImmuneToCurses,
                                    );
                                }
                            }
                        }
                        break;
                    }
                }
                let revenge_allies: Vec<(usize, f32)> = {
                    let allies = match dead.side {
                        Side::Birds => &self.heroes,
                        Side::Pigs => &self.enemies,
                    };
                    allies
                        .iter()
                        .enumerate()
                        .filter(|(idx, a)| *idx != dead.index && a.alive())
                        .flat_map(|(idx, a)| {
                            a.effects
                                .revenge_ally_death_percents()
                                .into_iter()
                                .map(move |pct| (idx, pct))
                        })
                        .collect()
                };
                for (ally_idx, pct) in revenge_allies {
                    let atk = match dead.side {
                        Side::Birds => self.heroes[ally_idx].attack_float_value(),
                        Side::Pigs => self.enemies[ally_idx].attack_float_value(),
                    };
                    let raw = atk * (pct / 100.);
                    match dead.side {
                        Side::Birds => {
                            if let Some(target_idx) = self.random_enemy() {
                                let hit = self.enemies[target_idx].damage_amount(raw);
                                self.enemies[target_idx].receive_normalized_damage(hit);
                            }
                        }
                        Side::Pigs => {
                            let living: Vec<usize> = self
                                .heroes
                                .iter()
                                .enumerate()
                                .filter(|(_, h)| h.alive())
                                .map(|(i, _)| i)
                                .collect();
                            if !living.is_empty() {
                                let target_idx = living[self.random_index(living.len())];
                                let hit = self.heroes[target_idx].damage_amount(raw);
                                self.heroes[target_idx].receive_normalized_damage(hit);
                            }
                        }
                    }
                }
            }
        }
    }

    fn random_enemy(&mut self) -> Option<usize> {
        let living: Vec<_> = self
            .enemies
            .iter()
            .enumerate()
            .filter(|(_, e)| e.alive())
            .map(|(i, _)| i)
            .collect();
        if living.is_empty() {
            None
        } else {
            Some(living[self.random_index(living.len())])
        }
    }

    fn add_hero_rage(&mut self, hero: usize, amount: u32) {
        let gain = self.heroes[hero].effects.modify_rage_income(amount as f32);
        self.gain_rage(gain);
    }
    pub fn act(&mut self, hero: usize, action: Action) -> Result<(), &'static str> {
        if self.outcome != Outcome::Active {
            return Err("Battle has ended");
        }
        let actor = self.heroes.get(hero).ok_or("Unknown bird")?;
        if !actor.can_act() {
            return Err("Choose a bird that can still act");
        }
        let name = actor.name.clone();
        let power = actor.attack_value();
        let support = SKILLS[HATS[actor.hat].support];
        match action {
            Action::Attack(target) => {
                self.strike(hero, target)?;
            }
            Action::Support(target) => {
                if !self.heroes.get(target).is_some_and(Fighter::alive) {
                    return Err("Choose a living ally");
                }
                if ![
                    "BlockDamageSkill",
                    "ProtectAndBlockDamage",
                    "TauntAndDefendSkill",
                    "ThornSkill",
                    "ApplyTauntAndRetaliation",
                    "HealAndCleanseSkill",
                    "HealAndHotSkill",
                    "IncreaseDamageWithEffectsSkill",
                    "IncreaseDamageAndCleanse",
                    "OrderAttackSkill",
                    "RageIncreaseSkill",
                    "DamageFoesWithFriendsHP",
                    "DebuffAttackersDamage",
                    "IncreaseDamageDealtAndReceived",
                    "CounterEnemiesBlessing",
                    "ProtectAndCounterSkill",
                    "HealCounterSkill",
                    "HealLinkSkill",
                    "AttackSameTargetBlessing",
                    "BoostHealthAndAttackSkill",
                    "AddHealForTurnDamage",
                    "MirrorDebuffsSkill",
                    "RestockSkill",
                ]
                .contains(&support.template)
                {
                    return Err("This support ability is not available in this build yet");
                }
                let source = Source::bird(hero);
                self.trace_skill(
                    source,
                    HATS[self.heroes[hero].hat].support,
                    combat_events::SkillKind::Support,
                    Some(Source::bird(target)),
                    support.has_parameter("all")
                        || support.template == "DamageFoesWithFriendsHP",
                );
                if support.template == "OrderAttackSkill" {
                    let scale = support.parameter("damage_in_percent", 100.);
                    let share = support.has_parameter("share_effect");
                    if let Some(enemy) = self.random_enemy() {
                        self.strike_scaled(target, enemy, scale, share)?;
                    }
                } else if support.template == "DamageFoesWithFriendsHP" {
                    // 36330.asm: each living ally sacrifices damage_friend% max_hp,
                    // then deals (percent / 100) * sacrificed_float to every living enemy.
                    let damage_friend = support.parameter("damage_friend", 0.);
                    let enemy_percent = support.parameter("percent", 0.);
                    for i in 0..self.heroes.len() {
                        if !self.heroes[i].alive() {
                            continue;
                        }
                        let raw_self = self.heroes[i].max_hp as f32 * (damage_friend / 100.);
                        let normalized_self = combat_math::normalize(raw_self).max(0);
                        self.heroes[i].receive_normalized_damage(normalized_self);
                        let enemy_raw = (enemy_percent / 100.) * raw_self;
                        for j in 0..self.enemies.len() {
                            if !self.enemies[j].alive() {
                                continue;
                            }
                            let hit = self.enemies[j].damage_amount(enemy_raw);
                            self.enemies[j].receive_normalized_damage(hit);
                        }
                    }
                } else {
                    let all = support.has_parameter("all");
                    for i in 0..self.heroes.len() {
                        if (i != target && !all) || !self.heroes[i].alive() {
                            continue;
                        }
                        match support.template {
                            "BlockDamageSkill"
                            | "ProtectAndBlockDamage"
                            | "TauntAndDefendSkill" => {
                                let protection = support.parameter("percent", 0.)
                                    + if i == target {
                                        support.parameter("extra_percent_on_target", 0.)
                                    } else {
                                        0.
                                    };
                                self.heroes[i].effects.apply(
                                    support.id,
                                    source,
                                    support.duration,
                                    EffectKind::Protection(protection),
                                );
                            }
                            "ThornSkill" => {
                                let reaction = Retaliation::Fixed {
                                    damage: percent(
                                        power,
                                        support.parameter("enemy_damage_retaliated_percent", 0.),
                                    ),
                                };
                                self.heroes[i].effects.apply(
                                    support.id,
                                    source,
                                    support.duration,
                                    EffectKind::Retaliation(reaction),
                                );
                            }
                            "ApplyTauntAndRetaliation" => {
                                let reaction = Retaliation::Reflected {
                                    percent: support
                                        .parameter("enemy_damage_retaliated_percent", 0.),
                                };
                                self.heroes[i].effects.apply(
                                    support.id,
                                    source,
                                    support.duration,
                                    EffectKind::Retaliation(reaction),
                                );
                            }
                            "IncreaseDamageWithEffectsSkill" | "IncreaseDamageAndCleanse" => {
                                self.heroes[i].effects.apply(
                                    support.id,
                                    source,
                                    support.duration,
                                    EffectKind::AttackBonus(
                                        support.parameter("damage_increase", 0.),
                                    ),
                                );
                                let sacrifice = percent(
                                    self.heroes[i].max_hp,
                                    support.parameter("damage_friend", 0.),
                                );
                                self.heroes[i].hp = (self.heroes[i].hp - sacrifice).max(0);
                                if support.template == "IncreaseDamageAndCleanse"
                                    && self.roll_percent(support.parameter("cleanse_chance", 0.))
                                {
                                    self.heroes[i].effects.cleanse();
                                }
                            }
                            "HealAndHotSkill" => {
                                self.heal_and_hot_target(source, Source::bird(i), support);
                            }
                            "RageIncreaseSkill" => {
                                let rage_gain = support.parameter("rage_in_percent", 0.);
                                if rage_gain > 0. {
                                    self.heroes[i].effects.apply(
                                        support.id,
                                        source,
                                        support.duration,
                                        EffectKind::RageOnHit(rage_gain),
                                    );
                                }
                                if support.has_parameter("stun_chance") {
                                    self.heroes[i].effects.apply(
                                        support.id,
                                        source,
                                        support.duration,
                                        EffectKind::StunAttacker {
                                            chance: support.parameter("stun_chance", 0.),
                                            duration: support.parameter("stun_duration", 1.) as i32,
                                        },
                                    );
                                }
                            }
                            "DebuffAttackersDamage" => {
                                self.heroes[i].effects.apply(
                                    support.id,
                                    source,
                                    support.duration,
                                    EffectKind::WeakenAttacker {
                                        reduction: support
                                            .parameter("reduce_attackers_damage_in_percent", 0.),
                                        duration: support.parameter("debuff_duration", 1.) as i32,
                                    },
                                );
                            }
                            "IncreaseDamageDealtAndReceived" => {
                                let dealt = support.parameter("damage_dealt_increase", 0.);
                                if dealt != 0. {
                                    self.heroes[i].effects.apply(
                                        support.id,
                                        source,
                                        support.duration,
                                        EffectKind::AttackBonus(dealt),
                                    );
                                }
                                let taken = support.parameter("damage_taken_increase", 0.);
                                if taken != 0. {
                                    self.heroes[i].effects.apply(
                                        support.id,
                                        source,
                                        support.duration,
                                        EffectKind::BlessingVulnerability(taken),
                                    );
                                }
                            }
                            "CounterEnemiesBlessing" => {
                                self.heroes[i].effects.apply(
                                    support.id,
                                    source,
                                    support.duration,
                                    EffectKind::Counter {
                                        chance: support.parameter("counter", 0.),
                                        damage_percent: support.parameter("damage_in_percent", 0.),
                                    },
                                );
                            }
                            "RestockSkill" => {
                                self.heroes[i].effects.apply(
                                    support.id,
                                    source,
                                    support.duration,
                                    EffectKind::Restock(support.parameter("chance", 0.)),
                                );
                            }
                            "ProtectAndCounterSkill" => {
                                self.heroes[i].effects.apply(
                                    support.id,
                                    source,
                                    support.duration,
                                    EffectKind::ProtectorCounter {
                                        protector: source,
                                        chance: support.parameter("chance", 0.),
                                        damage_percent: support.parameter("counter_damage", 0.),
                                    },
                                );
                            }
                            "HealCounterSkill" => {
                                self.heroes[i].effects.apply(
                                    support.id,
                                    source,
                                    support.duration,
                                    EffectKind::HealOnHit {
                                        percent: support.parameter("health_in_percent", 0.),
                                        chance: support.parameter("chance", 0.),
                                        effect_all: support.has_parameter("effect_all"),
                                    },
                                );
                            }
                            "HealLinkSkill" => {
                                let percent = support.parameter("health_in_percent", 0.);
                                if i != hero {
                                    self.heroes[i].effects.apply(
                                        support.id,
                                        source,
                                        support.duration,
                                        EffectKind::HealLink {
                                            partner: source,
                                            percent,
                                        },
                                    );
                                    self.heroes[hero].effects.apply(
                                        support.id,
                                        source,
                                        support.duration,
                                        EffectKind::HealLink {
                                            partner: Source::bird(i),
                                            percent,
                                        },
                                    );
                                }
                            }
                            "AttackSameTargetBlessing" => {
                                let attacker = if support.has_parameter("mirror_self") {
                                    None
                                } else {
                                    Some(source)
                                };
                                self.heroes[i].effects.apply(
                                    support.id,
                                    source,
                                    support.duration,
                                    EffectKind::MirrorAttack {
                                        attacker,
                                        chance: support.parameter("chance", 0.),
                                        damage_percent: support.parameter("damage_in_percent", 0.),
                                    },
                                );
                            }
                            "BoostHealthAndAttackSkill" => {
                                let dmg = support.parameter("damage_increase", 0.);
                                if dmg != 0. {
                                    self.heroes[i].effects.apply(
                                        support.id,
                                        source,
                                        support.duration,
                                        EffectKind::AttackBonus(dmg),
                                    );
                                }
                                let hp_bonus = support.parameter("total_health_bonus", 0.);
                                if hp_bonus != 0. {
                                    self.heroes[i].apply_max_health_boost(
                                        support.id,
                                        source,
                                        support.duration,
                                        hp_bonus,
                                    );
                                }
                            }
                            "AddHealForTurnDamage" => {
                                self.heroes[i].effects.apply(
                                    support.id,
                                    source,
                                    support.duration,
                                    EffectKind::HealOnDealDamage(
                                        support.parameter("health_in_percent", 0.),
                                    ),
                                );
                            }
                            "MirrorDebuffsSkill" => {
                                if support.parameter("cleanse_on_cast", 0.) == 1. {
                                    self.heroes[i].effects.cleanse();
                                }
                                self.heroes[i].effects.apply(
                                    support.id,
                                    source,
                                    support.duration,
                                    EffectKind::MirrorDebuffs {
                                        chance: support.parameter("chance", 100.),
                                        immune: support.parameter("target_immune", 0.) == 1.,
                                    },
                                );
                            }
                            "HealAndCleanseSkill" => {
                                let healed = self.heal_and_cleanse_target(
                                    source,
                                    Source::bird(i),
                                    Source::bird(target),
                                    support,
                                );
                                self.forward_heal_links(Source::bird(i), healed);
                            }
                            _ => unreachable!(),
                        }
                    }
                    if matches!(
                        support.template,
                        "TauntAndDefendSkill" | "ApplyTauntAndRetaliation"
                    ) {
                        for enemy in self.enemies.iter_mut().filter(|enemy| enemy.alive()) {
                            enemy.effects.apply(
                                support.id,
                                source,
                                support.duration,
                                EffectKind::Taunt(target),
                            );
                        }
                    }
                }
                self.say(format!("{name} uses {}.", support.name));
            }
            Action::Pepper => {
                if self.heroes[hero].effects.has_rage_block() {
                    return Err("This bird cannot use the rage pepper");
                }
                if self.rage < 100 {
                    return Err("Rage pepper needs 100 rage");
                }
                let bird = self.heroes[hero]
                    .bird
                    .ok_or("Rage pepper requires a bird")?;
                let rage_skill = SKILLS[RAGE_SKILLS[bird]];
                self.trace_skill(
                    Source::bird(hero),
                    RAGE_SKILLS[bird],
                    combat_events::SkillKind::Rage,
                    None,
                    false,
                );
                self.set_rage(0.);
                self.execute_rage_skill_template(Source::bird(hero), &rage_skill, power)?;
                self.say(format!("{name} uses {}!", rage_skill.name));
            }
        }
        self.trace_state();
        let timejump_chances = self.heroes[hero].effects.timejump_chances();
        let mut extra_turn = false;
        for c in timejump_chances {
            if self.roll_percent(c) {
                extra_turn = true;
                break;
            }
        }
        self.heroes[hero].acted = !extra_turn;
        self.resolve();
        if self.outcome == Outcome::Active && self.heroes.iter().all(|h| !h.can_act()) {
            self.enemy_turn();
        }
        self.trace_state();
        Ok(())
    }

    fn resolve(&mut self) {
        for hero in &mut self.heroes {
            if hero.hp <= 0 {
                hero.knocked_out = true;
            }
        }
        self.collect_defeat_loot();
        self.check_death_passives();
        if self.heroes.iter().all(|h| !h.alive()) {
            self.outcome = Outcome::Lost;
            return;
        }
        if self.arena && !self.enemies.is_empty() && !self.enemies[0].alive() {
            for enemy in &mut self.enemies[1..] {
                enemy.hp = 0;
            }
        }
        if self.enemies.iter().all(|e| !e.alive()) {
            if self.wave == self.waves {
                self.outcome = Outcome::Won;
                self.say("Victory! Collect your gold at camp.".into());
            } else {
                self.wave += 1;
                for hero in &mut self.heroes {
                    hero.acted = hero.effects.is_stunned();
                }
                self.spawn_wave();
                self.say(format!("Wave {} approaches!", self.wave));
            }
        }
    }

    fn enemy_turn(&mut self) {
        loop {
            self.advance_effect_clock(Side::Pigs);
            for i in 0..self.enemies.len() {
                if !self.enemies[i].alive() {
                    continue;
                }
                self.periodic_effects_turn(Source::pig(i));
                if !self.enemies[i].alive() || self.enemies[i].effects.is_stunned() {
                    continue;
                }
                self.enemy_action(i);
            }
            // Pig defeat callbacks score against the old wave-round counter,
            // before the complete initiative cycle advances.
            self.collect_defeat_loot();
            self.scoring.wave_turn = self.scoring.wave_turn.wrapping_add(1);
            self.round += 1;
            self.revive_pvp_knockouts();
            for i in 0..self.heroes.len() {
                if !self.heroes[i].alive() {
                    continue;
                }
                self.periodic_effects_turn(Source::bird(i));
            }
            self.advance_effect_clock(Side::Birds);
            for hero in &mut self.heroes {
                hero.acted = hero.effects.is_stunned();
            }
            self.resolve();
            if self.outcome != Outcome::Active || self.heroes.iter().any(Fighter::can_act) {
                break;
            }
        }
    }

    pub fn reward(&self) -> u32 {
        200 + self.stage as u32 * 25
    }

    pub fn claim(&mut self, profile: &mut Profile) -> Result<u32, &'static str> {
        if self.outcome != Outcome::Won {
            return Err("No unclaimed victory");
        }
        // Commit all reward/progression changes together. Capacity or invalid
        // reward errors must not pay gold, consume RNG, or lose the victory.
        let mut completed = self.clone();
        let mut updated = profile.clone();
        completed.settle_experience(&mut updated);
        completed.settle_mastery(&mut updated);
        let stars = completed.result_score().expect("Won battle score").stars;
        let receipt = if let Some((floor, node)) = self.cave {
            victory_rewards::VictoryRewards::roll_chronicle_cave(
                floor,
                node,
                stars,
                updated.level() as i32,
                &mut completed.wheel_random,
            )?
        } else if self.dungeon.is_some() || self.event_hotspot.is_some() || self.arena {
            victory_rewards::VictoryRewards::roll_dungeon(
                stars,
                updated.level() as i32,
                None,
                &mut completed.wheel_random,
            )?
        } else {
            let first_clear = updated.stars[self.stage] == 0;
            victory_rewards::VictoryRewards::roll_for_battle(
                self.stage,
                stars,
                updated.level() as i32,
                first_clear,
                loot::BattleLootContext::default(),
                None,
                &mut completed.wheel_random,
            )?
        };
        let wheel_gold = receipt.deposit(&mut updated)?;
        let gold = self
            .reward()
            .checked_add(wheel_gold)
            .and_then(|g| g.checked_add(self.stolen_gold))
            .ok_or("Reward gold overflow")?;
        updated.gold = updated
            .gold
            .checked_add(self.reward())
            .and_then(|g| g.checked_add(self.stolen_gold))
            .ok_or("Gold wallet full")?;
        if self.cave.is_none()
            && self.dungeon.is_none()
            && self.event_hotspot.is_none()
            && !self.arena
        {
            updated.stars[self.stage] = updated.stars[self.stage].max(stars);
            updated.unlocked = updated
                .unlocked
                .max((self.stage + 1).min(STAGE_NAMES.len() - 1));
        }
        completed.victory_rewards = Some(receipt);
        completed.outcome = Outcome::Claimed;
        *profile = updated;
        *self = completed;
        Ok(gold)
    }

    pub fn victory_rewards(&self) -> Option<&victory_rewards::VictoryRewards> {
        self.victory_rewards.as_ref()
    }

    pub fn reroll_victory_wheel(&mut self, profile: &mut Profile) -> Result<u32, &'static str> {
        if self.outcome != Outcome::Claimed {
            return Err("No claimed victory wheel to reroll");
        }
        let previous = self
            .victory_rewards
            .clone()
            .ok_or("Missing claimed victory wheel")?;
        let mut completed = self.clone();
        let mut updated = profile.clone();
        updated.resources.consume("friendship_essence", 1)?;
        previous.withdraw(&mut updated)?;
        let mut next = if let Some((floor, node)) = self.cave {
            victory_rewards::VictoryRewards::roll_chronicle_cave(
                floor,
                node,
                previous.stars,
                previous.level,
                &mut completed.wheel_random,
            )?
        } else if self.dungeon.is_some() || self.event_hotspot.is_some() || self.arena {
            victory_rewards::VictoryRewards::roll_dungeon(
                previous.stars,
                previous.level,
                None,
                &mut completed.wheel_random,
            )?
        } else {
            victory_rewards::VictoryRewards::roll_for_battle(
                self.stage,
                previous.stars,
                previous.level,
                false,
                loot::BattleLootContext::default(),
                None,
                &mut completed.wheel_random,
            )?
        };
        let wheel_gold = next.deposit(&mut updated)?;
        next.additional_items = previous.additional_items;
        completed.victory_rewards = Some(next);
        *profile = updated;
        *self = completed;
        Ok(wheel_gold)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn every_hat_can_be_bought_with_gold_and_equipped() {
        let mut profile = Profile {
            gold: 100_000,
            ..Profile::default()
        };
        for (i, hat) in HATS.iter().enumerate() {
            let before = profile.gold;
            let owned = profile.owned[i];
            profile.buy_and_equip(i).unwrap();
            assert!(profile.owned[i]);
            assert_eq!(profile.gold, before - if owned { 0 } else { hat.price });
            assert_eq!(profile.equipped[hat.bird], i);
            let paid = profile.gold;
            profile.buy_and_equip(i).unwrap();
            assert_eq!(profile.gold, paid);
        }
    }

    #[test]
    fn insufficient_gold_is_atomic() {
        let mut profile = Profile {
            gold: 0,
            ..Profile::default()
        };
        let original = profile.clone();
        assert!(profile.buy_and_equip(5).is_err());
        assert_eq!(profile, original);
    }

    #[test]
    fn save_round_trip_and_reject_invalid_equipment() {
        let mut profile = Profile::default();
        profile.buy_and_equip(5).unwrap();
        profile.set_party(0, 4).unwrap();
        assert_eq!(Profile::decode(&profile.encode()).unwrap(), profile);
        let broken = profile.encode().replace("skin_mage", "skin_knight");
        assert!(Profile::decode(&broken).is_err());
        assert!(Profile::decode("EPIC_RUST_2").is_err());
    }

    #[test]
    fn invalid_actions_do_not_consume_a_turn() {
        let mut battle = Battle::new(&Profile::default(), 0).unwrap();
        assert!(battle.act(0, Action::Pepper).is_err());
        assert!(!battle.heroes[0].acted);
        assert!(battle.act(0, Action::Attack(50)).is_err());
        assert!(!battle.heroes[0].acted);
    }

    #[test]
    fn starter_party_can_win_and_rewards_cannot_be_claimed_twice() {
        let mut profile = Profile::default();
        let mut battle = Battle::new(&profile, 0).unwrap();
        for _ in 0..200 {
            if battle.outcome != Outcome::Active {
                break;
            }
            let hero = battle
                .heroes
                .iter()
                .position(|h| h.alive() && !h.acted)
                .unwrap();
            let enemy = battle.enemies.iter().position(Fighter::alive).unwrap();
            battle.act(hero, Action::Attack(enemy)).unwrap();
        }
        assert_eq!(battle.outcome, Outcome::Won);
        assert_eq!(battle.claim(&mut profile).unwrap(), 200);
        assert_eq!(
            profile.experience,
            progression::Experience {
                level: 1,
                points: 7
            }
        );
        assert_eq!(
            profile.bird_stats(0).unwrap(),
            stats::BaseStats {
                health: 120.,
                attack: 23.
            }
        );
        assert_eq!(profile.unlocked, 1);
        assert!(battle.claim(&mut profile).is_err());
        assert_eq!(profile.experience.points, 7);
        assert_eq!(profile.gold, 700);
    }

    #[test]
    fn locked_stages_and_duplicate_party_are_rejected() {
        let mut profile = Profile::default();
        assert!(Battle::new(&profile, 1).is_err());
        profile.set_party(0, 1).unwrap();
        assert_eq!(profile.party, [1, 0, 2]);
        assert!(profile.set_party(3, 1).is_err());
    }

    #[test]
    fn legacy_save_migrates_gold_party_owned_and_equipment() {
        let save =
            "EPIC_RUST_1\n321\n250\n2\n100001100000100000100000100000\n5,6,12,18,24\n4,1,0\n";
        let profile = Profile::decode(save).unwrap();
        assert_eq!(
            (
                profile.gold,
                profile.level(),
                profile.experience.points,
                profile.unlocked
            ),
            (321, 3, 37, 2)
        );
        assert_eq!(profile.party, [4, 1, 0]);
        assert_eq!(HATS[profile.equipped[0]].id, "skin_stoneguard");
        assert!(profile.owned[hat_index("skin_knight").unwrap()]);
        assert!(!profile.owned[hat_index("skin_eliteknight").unwrap()]);
        assert_eq!(Profile::decode(&profile.encode()).unwrap(), profile);
    }

    #[test]
    fn catalog_links_unique_original_skins_to_skills_and_starters() {
        let ids: std::collections::HashSet<_> = HATS.iter().map(|h| h.id).collect();
        assert_eq!(ids.len(), 116);
        for hat in HATS {
            assert!(hat.bird < 5);
            assert!(hat.attack < SKILLS.len() && hat.support < SKILLS.len());
        }
        for (bird, index) in STARTER_HATS.iter().enumerate() {
            assert_eq!(HATS[*index].bird, bird);
            assert_eq!(HATS[*index].price, 0);
        }
    }

    #[test]
    fn samurai_uses_recovered_three_hit_coefficient() {
        let mut profile = Profile::default();
        profile
            .buy_and_equip(hat_index("skin_samurai").unwrap())
            .unwrap();
        let mut battle = Battle::new(&profile, 0).unwrap();
        battle.enemies[0].hp = 1000;
        battle.enemies[0].max_hp = 1000;
        let expected = percent(battle.heroes[0].attack, 50.) * 3;
        battle.act(0, Action::Attack(0)).unwrap();
        assert_eq!(battle.enemies[0].hp, 1000 - expected);
    }

    #[test]
    fn knight_protection_uses_recovered_55_percent_reduction() {
        let profile = Profile {
            unlocked: 3,
            ..Profile::default()
        };
        let mut battle = Battle::new(&profile, 3).unwrap();
        battle.act(0, Action::Support(1)).unwrap();
        assert_eq!(battle.heroes[1].effects.protection(), 55.);
        let before = battle.heroes[1].hp;
        let removed = battle.heroes[1].damage(100);
        assert_eq!(removed, 45);
        assert_eq!(battle.heroes[1].hp, before - 45);
    }

    #[test]
    fn every_imported_encounter_spawns_all_original_waves() {
        let profile = Profile {
            unlocked: ENCOUNTERS.len() - 1,
            ..Profile::default()
        };
        for (stage, encounter) in ENCOUNTERS.iter().enumerate() {
            let mut battle = Battle::new(&profile, stage).unwrap();
            assert_eq!(battle.heroes.len(), encounter.max_birds);
            for (wave_index, original) in encounter.waves.iter().enumerate() {
                assert_eq!(battle.wave as usize, wave_index + 1);
                let expected: Vec<_> = original
                    .spawns
                    .iter()
                    .flat_map(|spawn| std::iter::repeat_n(spawn.pig, spawn.amount as usize))
                    .collect();
                assert_eq!(
                    battle
                        .enemies
                        .iter()
                        .map(|e| e.pig.unwrap())
                        .collect::<Vec<_>>(),
                    expected
                );
                for enemy in &mut battle.enemies {
                    enemy.hp = 0;
                }
                battle.resolve();
            }
            assert_eq!(battle.outcome, Outcome::Won);
        }
    }

    #[test]
    fn progress_uses_original_encounter_id_and_reads_previous_numeric_save() {
        let profile = Profile {
            unlocked: 166,
            ..Profile::default()
        };
        let save = profile.encode();
        assert_eq!(save.lines().nth(4), Some("hotspot_114_castle"));
        assert_eq!(Profile::decode(&save).unwrap(), profile);
        let mut lines: Vec<_> = save.lines().map(str::to_string).collect();
        lines[0] = "EPIC_RUST_2".into();
        lines.truncate(8);
        lines.remove(3);
        lines[3] = "11".into();
        assert_eq!(Profile::decode(&lines.join("\n")).unwrap().unlocked, 11);
    }

    #[test]
    fn v3_xp_migrates_once_and_current_format_retains_native_residual_progress() {
        let base = Profile::default().encode();
        let mut lines: Vec<_> = base.lines().map(str::to_owned).collect();
        lines[0] = "EPIC_RUST_3".into();
        lines.truncate(8);
        lines.remove(3);
        lines[2] = "250".into();
        let migrated = Profile::decode(&lines.join("\n")).unwrap();
        assert_eq!(
            migrated.experience,
            progression::Experience {
                level: 3,
                points: 37
            }
        );
        assert_eq!(Profile::decode(&migrated.encode()).unwrap(), migrated);
        let mut bad: Vec<_> = migrated.encode().lines().map(str::to_owned).collect();
        for invalid in ["0", "101"] {
            bad[3] = invalid.into();
            assert!(Profile::decode(&bad.join("\n")).is_err());
        }
    }

    #[test]
    fn v4_migration_preserves_progress_and_v5_strictly_persists_first_revive_usage() {
        let mut profile = Profile {
            experience: progression::Experience {
                level: 3,
                points: 37,
            },
            unlocked: 100,
            party: [4, 2, 1],
            ..Profile::default()
        };
        profile
            .buy_and_equip(hat_index("skin_eliteknight").unwrap())
            .unwrap();
        let mut old: Vec<_> = profile.encode().lines().map(str::to_owned).collect();
        old.truncate(8);
        old[0] = "EPIC_RUST_4".into();
        assert_eq!(Profile::decode(&old.join("\n")).unwrap(), profile);
        profile.first_revive_used = true;
        assert_eq!(Profile::decode(&profile.encode()).unwrap(), profile);
        let mut current: Vec<_> = profile.encode().lines().map(str::to_owned).collect();
        for invalid in ["2", "true", "-1", ""] {
            current[8] = invalid.into();
            assert!(Profile::decode(&current.join("\n")).is_err());
        }
        current.pop();
        assert!(Profile::decode(&current.join("\n")).is_err());
    }

    fn rage_test_battle() -> Battle {
        let profile = Profile {
            unlocked: 3,
            ..Profile::default()
        };
        let mut battle = Battle::new(&profile, 3).unwrap();
        battle.rage = 100;
        battle
    }

    #[test]
    fn heroic_strike_hits_most_health_enemy_for_recovered_500_percent() {
        let mut battle = rage_test_battle();
        let high = battle
            .enemies
            .iter()
            .enumerate()
            .max_by_key(|(_, e)| e.hp)
            .unwrap()
            .0;
        let expected = (battle.enemies[high].hp - percent(battle.heroes[0].attack, 500.)).max(0);
        let other: Vec<_> = battle
            .enemies
            .iter()
            .enumerate()
            .filter(|(i, _)| *i != high)
            .map(|(i, e)| (i, e.hp))
            .collect();
        battle.act(0, Action::Pepper).unwrap();
        assert_eq!(battle.enemies[high].hp, expected);
        for (i, hp) in other {
            assert_eq!(battle.enemies[i].hp, hp);
        }
        assert_eq!(battle.rage, 0);
    }

    #[test]
    fn matilda_rage_heals_max_health_percentage_and_cleanses() {
        let mut battle = rage_test_battle();
        for (index, ally) in battle.heroes.iter_mut().enumerate() {
            ally.hp = 10;
            ally.effects
                .apply("test-poison", Source::pig(0), 3, EffectKind::Poison(10));
            if index != 2 {
                ally.effects
                    .apply("test-stun", Source::pig(0), 1, EffectKind::Stun);
            }
        }
        let expected: Vec<_> = battle
            .heroes
            .iter()
            .map(|h| (10 + percent(h.max_hp, 35.)).min(h.max_hp))
            .collect();
        battle.act(2, Action::Pepper).unwrap();
        for (ally, hp) in battle.heroes.iter().zip(expected) {
            assert_eq!(ally.hp, hp);
            assert!(!ally.effects.is_poisoned());
            assert!(!ally.effects.is_stunned());
        }
    }

    #[test]
    fn matilda_percentage_healing_reaches_the_native_rounding_boundary_as_float() {
        let mut battle = rage_test_battle();
        for ally in &mut battle.heroes {
            ally.hp = 1;
            ally.max_hp = 30;
        }
        battle.act(2, Action::Pepper).unwrap();
        assert!(battle.heroes.iter().all(|ally| ally.hp == 11)); // 35% of30 =10.5 ->10.
    }

    #[test]
    fn speed_of_light_launches_five_primary_attacks_with_reproducible_seed() {
        let mut battle = rage_test_battle();
        for hero in &mut battle.heroes {
            hero.hat = STARTER_HATS[0];
            hero.attack = 100;
        }
        for enemy in &mut battle.enemies {
            enemy.hp = 10000;
            enemy.max_hp = 10000;
        }
        let mut repeated = battle.clone();
        battle.act(1, Action::Pepper).unwrap();
        repeated.act(1, Action::Pepper).unwrap();
        assert_eq!(
            battle.enemies.iter().map(|e| e.hp).collect::<Vec<_>>(),
            repeated.enemies.iter().map(|e| e.hp).collect::<Vec<_>>()
        );
        assert_eq!(
            battle.enemies.iter().map(|e| 10000 - e.hp).sum::<i32>(),
            575
        );
        assert!(!battle.heroes[0].acted && !battle.heroes[2].acted);
    }

    #[test]
    fn speed_of_light_stops_when_retaliation_defeats_every_ally() {
        let mut battle = rage_test_battle();
        for hero in &mut battle.heroes {
            hero.hp = 1;
        }
        for enemy in &mut battle.enemies {
            enemy.hp = 10000;
            enemy.max_hp = 10000;
            enemy.effects.apply(
                "test-thorns",
                Source::pig(0),
                -1,
                EffectKind::Retaliation(crate::retaliation::Retaliation::Fixed { damage: 10000 }),
            );
        }
        battle.act(1, Action::Pepper).unwrap();
        assert!(battle.heroes.iter().all(|hero| !hero.alive()));
        assert_eq!(battle.outcome, Outcome::Lost);
    }

    #[test]
    fn bomb_rage_deals_150_percent_to_every_living_enemy() {
        let mut profile = Profile {
            unlocked: 3,
            ..Profile::default()
        };
        profile.set_party(0, 3).unwrap();
        let mut battle = Battle::new(&profile, 3).unwrap();
        battle.rage = 100;
        let expected: Vec<_> = battle
            .enemies
            .iter()
            .map(|e| (e.hp - percent(battle.heroes[0].attack, 150.)).max(0))
            .collect();
        battle.act(0, Action::Pepper).unwrap();
        assert_eq!(
            battle.enemies.iter().map(|e| e.hp).collect::<Vec<_>>(),
            expected
        );
    }

    #[test]
    fn blues_rage_deals_200_percent_and_applies_random_stun_and_purge() {
        let mut profile = Profile {
            unlocked: 3,
            ..Profile::default()
        };
        profile.set_party(0, 4).unwrap();
        let mut battle = Battle::new(&profile, 3).unwrap();
        battle.rage = 100;
        for enemy in &mut battle.enemies {
            enemy.hp = 1000;
            enemy.max_hp = 1000;
            enemy
                .effects
                .apply("test-shield", Source::pig(0), 3, EffectKind::Protection(0.));
        }
        let expected = percent(battle.heroes[0].attack, 200.);
        battle.act(0, Action::Pepper).unwrap();
        assert_eq!(
            battle.enemies.iter().map(|e| 1000 - e.hp).sum::<i32>(),
            expected
        );
        assert_eq!(
            battle
                .enemies
                .iter()
                .filter(|e| e.effects.is_stunned())
                .count(),
            1
        );
        assert_eq!(
            battle
                .enemies
                .iter()
                .filter(|e| !e.effects.is_protected())
                .count(),
            1
        );
    }

    #[test]
    fn mage_thorns_capture_caster_attack_and_survive_first_enemy_phase() {
        let profile = Profile {
            unlocked: 3,
            ..Profile::default()
        };
        let mut battle = Battle::new(&profile, 3).unwrap();
        let thorn_damage = percent(battle.heroes[1].attack, 75.);
        let enemy_before = battle.enemies[0].hp;
        battle.act(1, Action::Support(1)).unwrap();
        battle.act(0, Action::Attack(1)).unwrap();
        battle.act(2, Action::Attack(1)).unwrap();
        assert_eq!(battle.enemies[0].hp, (enemy_before - thorn_damage).max(0));
        assert_eq!(battle.heroes[1].effects.retaliation_damage(5), thorn_damage);
        assert!(battle.heroes[1]
            .effects
            .entries()
            .iter()
            .any(|e| matches!(e.kind, EffectKind::Retaliation(_)) && e.turns == 2));
    }

    fn durable_battle(profile: &Profile) -> Battle {
        let mut battle = Battle::new(profile, 3).unwrap();
        for hero in &mut battle.heroes {
            hero.hp = 10000;
            hero.max_hp = 10000;
        }
        for enemy in &mut battle.enemies {
            enemy.hp = 10000;
            enemy.max_hp = 10000;
            enemy.attack = 0;
        }
        battle
    }

    #[test]
    fn knight_shield_reduces_two_enemy_phases_then_expires() {
        let profile = Profile {
            unlocked: 3,
            ..Profile::default()
        };
        let mut battle = durable_battle(&profile);
        battle.enemies.truncate(1);
        battle.enemies[0].attack = 100;
        battle.enemies[0]
            .effects
            .apply("forced-target", Source::bird(0), 99, EffectKind::Taunt(1));
        battle.act(0, Action::Support(1)).unwrap();
        battle.enemy_turn();
        assert_eq!(battle.heroes[1].hp, 9955);
        battle.enemy_turn();
        assert_eq!(battle.heroes[1].hp, 9910);
        assert!(!battle.heroes[1].effects.is_protected());
        battle.enemy_turn();
        assert_eq!(battle.heroes[1].hp, 9810);
    }

    #[test]
    fn pirate_party_buff_changes_real_attack_values_for_three_turns() {
        let mut profile = Profile {
            unlocked: 3,
            ..Profile::default()
        };
        profile.set_party(0, 3).unwrap();
        let mut battle = durable_battle(&profile);
        battle.act(0, Action::Support(0)).unwrap();
        for hero in &battle.heroes {
            assert_eq!(hero.attack_value(), percent(hero.attack, 125.));
        }
        battle.enemy_turn();
        battle.enemy_turn();
        assert_eq!(battle.heroes[1].effects.attack_percent(), 125.);
        battle.enemy_turn();
        assert_eq!(battle.heroes[1].attack_value(), battle.heroes[1].attack);
    }

    #[test]
    fn captains_boost_sacrifices_target_health_and_increases_target_attack() {
        let mut profile = Profile {
            unlocked: 3,
            ..Profile::default()
        };
        profile.set_party(0, 3).unwrap();
        profile
            .buy_and_equip(hat_index("skin_captn").unwrap())
            .unwrap();
        let mut battle = durable_battle(&profile);
        battle.act(0, Action::Support(1)).unwrap();
        assert_eq!(battle.heroes[1].hp, 9000);
        assert_eq!(
            battle.heroes[1].attack_value(),
            percent(battle.heroes[1].attack, 160.)
        );
        assert_eq!(battle.heroes[0].hp, 10000);
    }

    #[test]
    fn druid_heals_from_invoker_health_and_does_not_cleanse() {
        let mut profile = Profile {
            unlocked: 3,
            ..Profile::default()
        };
        profile
            .buy_and_equip(hat_index("skin_druid").unwrap())
            .unwrap();
        let mut battle = Battle::new(&profile, 3).unwrap();
        let caster_health = battle.heroes[2].max_hp;
        for ally in &mut battle.heroes {
            ally.hp = 10;
            ally.effects
                .apply("poison", Source::pig(0), 3, EffectKind::Poison(5));
        }
        battle.act(2, Action::Support(0)).unwrap();
        assert_eq!(battle.heroes[0].hp, 10 + percent(caster_health, 22.));
        assert_eq!(battle.heroes[1].hp, 10 + percent(caster_health, 10.));
        assert!(battle.heroes.iter().all(|hero| hero.effects.is_poisoned()));
    }

    #[test]
    fn rainbird_heals_all_but_only_cleanses_selected_target() {
        let mut profile = Profile {
            unlocked: 3,
            ..Profile::default()
        };
        profile
            .buy_and_equip(hat_index("skin_rainbird").unwrap())
            .unwrap();
        let mut battle = Battle::new(&profile, 3).unwrap();
        let amount = percent(battle.heroes[1].max_hp, 20.);
        for ally in &mut battle.heroes {
            ally.hp = 10;
            ally.effects
                .apply("poison", Source::pig(0), 3, EffectKind::Poison(5));
        }
        battle.act(1, Action::Support(0)).unwrap();
        assert!(battle.heroes.iter().all(|hero| hero.hp == 10 + amount));
        assert!(!battle.heroes[0].effects.is_poisoned());
        assert!(battle.heroes[1].effects.is_poisoned() && battle.heroes[2].effects.is_poisoned());
    }

    #[test]
    fn bard_regeneration_ticks_three_times_then_stops() {
        let mut profile = Profile {
            unlocked: 3,
            ..Profile::default()
        };
        profile
            .buy_and_equip(hat_index("skin_bard").unwrap())
            .unwrap();
        let mut battle = Battle::new(&profile, 3).unwrap();
        for enemy in &mut battle.enemies {
            enemy.attack = 0;
        }
        for hero in &mut battle.heroes {
            hero.hp = 10;
        }
        let immediate = percent(battle.heroes[2].max_hp, 15.);
        let periodic = percent(battle.heroes[2].max_hp, 5.);
        battle.act(2, Action::Support(0)).unwrap();
        assert_eq!(battle.heroes[0].hp, 10 + immediate);
        for turn in 1..=3 {
            battle.enemy_turn();
            assert_eq!(battle.heroes[0].hp, 10 + immediate + turn * periodic);
        }
        battle.enemy_turn();
        assert_eq!(battle.heroes[0].hp, 10 + immediate + 3 * periodic);
    }

    #[test]
    fn guardian_weakness_reduces_enemy_attack_for_configured_duration() {
        let mut profile = Profile {
            unlocked: 3,
            ..Profile::default()
        };
        profile
            .buy_and_equip(hat_index("skin_guardian").unwrap())
            .unwrap();
        let mut battle = durable_battle(&profile);
        battle.enemies[0].attack = 100;
        battle.act(0, Action::Attack(0)).unwrap();
        assert_eq!(battle.enemies[0].attack_value(), 75);
        battle.enemy_turn();
        assert_eq!(battle.enemies[0].attack_value(), 75);
        battle.enemy_turn();
        assert_eq!(battle.enemies[0].attack_value(), 100);
    }

    #[test]
    fn lightning_bird_orders_an_ally_attack_without_consuming_ally_turn() {
        let mut profile = Profile {
            unlocked: 3,
            ..Profile::default()
        };
        profile
            .buy_and_equip(hat_index("skin_lightningbird").unwrap())
            .unwrap();
        let mut battle = durable_battle(&profile);
        let expected = percent(battle.heroes[0].attack, 115.);
        battle.act(1, Action::Support(0)).unwrap();
        assert_eq!(
            battle.enemies.iter().map(|e| 10000 - e.hp).sum::<i32>(),
            expected
        );
        assert!(battle.heroes[0].can_act());
        assert!(battle.heroes[1].acted);
    }

    #[test]
    fn stunned_party_advances_until_someone_can_act() {
        let profile = Profile {
            unlocked: 3,
            ..Profile::default()
        };
        let mut battle = durable_battle(&profile);
        for hero in &mut battle.heroes {
            hero.effects
                .apply("stun", Source::pig(0), 2, EffectKind::Stun);
        }
        battle.enemy_turn();
        assert_eq!(battle.round, 3);
        assert!(battle.heroes.iter().all(Fighter::can_act));
    }

    #[test]
    fn fractional_base_attack_preserves_precision_before_normalization() {
        let profile = Profile::default();
        let mut battle = Battle::new(&profile, 0).unwrap();
        // Mastery rank 2 gives Red fractional base attack (23.46) which rounds to 23 as i32.
        // At 150% skill scaling, 23.46 * 1.5 = 35.19 -> 35, whereas 23 * 1.5 = 34.5 -> 34.
        battle.heroes[0].base_attack_f32 = 23.46;
        battle.heroes[0].attack = 23;
        assert!((battle.heroes[0].attack_float_value() - 23.46).abs() < 1e-5);
        // Manual test overrides to `attack` bypass `base_attack_f32`.
        battle.heroes[0].attack = 100;
        assert!((battle.heroes[0].attack_float_value() - 100.0).abs() < 1e-5);
    }
}
