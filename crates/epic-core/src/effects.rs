//! One owner for effect values, source identities, duration and cleansing.
//! Native evidence: BattleEffectGameData advances on its source faction's turn
//! event and removes finite effects when elapsed turns reach duration.
use crate::retaliation::Retaliation;

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Side {
    Birds,
    Pigs,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Source {
    pub side: Side,
    pub index: usize,
}
impl Source {
    pub fn bird(index: usize) -> Self {
        Self {
            side: Side::Birds,
            index,
        }
    }
    pub fn pig(index: usize) -> Self {
        Self {
            side: Side::Pigs,
            index,
        }
    }
}

#[derive(Clone, Copy, Debug, PartialEq)]
pub enum EffectKind {
    Protection(f32),
    AttackBonus(f32),
    Weakness(f32),
    Vulnerability(f32),
    HealingReduction(f32),
    Poison(i32),
    Regeneration(i32),
    HealingOverTime { percent: f32, source_health: bool },
    Stun,
    Taunt(usize),
    Retaliation(Retaliation),
    /// Applied by ApplyWetOnTargets; enables bonus_damage_vs_wet and
    /// chance_to_stun_vs_wet. Treated as a curse (cleansable).
    Wet,
    /// Applied by ApplyGooOnTargets; reduces attacker damage (curse).
    /// The reduce_damage_in_percent parameter becomes the weakness value.
    Goo(f32),
    /// Applied by tentacle/kraken ink attacks; enables bonus_damage_vs_ink.
    Ink,
    /// Applied by pumpkin-minion skills; enables bonus_damage_vs_pumpkin.
    Pumpkin,
    /// Blessing from RageIncreaseSkill (Energize): grants rage when hit.
    RageOnHit(f32),
    /// Blessing from RageIncreaseSkill (Energize): chance to stun attacker when hit.
    StunAttacker { chance: f32, duration: i32 },
    /// Blessing from DebuffAttackersDamage (Ancestral Protection): weakens attacker when hit.
    WeakenAttacker { reduction: f32, duration: i32 },
    /// Blessing from IncreaseDamageDealtAndReceived (Tit for Tat): increases damage taken
    /// while remaining a blessing (not cleansed by allies, purged by enemies).
    BlessingVulnerability(f32),
    /// Blessing from CounterEnemiesBlessing (Cannoneer Counter): defender counterattacks.
    Counter { chance: f32, damage_percent: f32 },
    /// Blessing from ProtectAndCounterSkill (Marksmen Ambush): protector counterattacks.
    ProtectorCounter {
        protector: Source,
        chance: f32,
        damage_percent: f32,
    },
    /// Blessing from HealCounterSkill (Cleric Healing Shield): heals self or all allies when hit.
    HealOnHit {
        percent: f32,
        chance: f32,
        effect_all: bool,
    },
    /// Blessing from HealLinkSkill (Priest Spirit Link): forwards a percentage of healing to partner.
    HealLink { partner: Source, percent: f32 },
    /// Blessing from AttackSameTargetBlessing (Mirror Image / Gang Up):
    /// attacker = None means mirror_self (the buffed unit attacks again);
    /// attacker = Some(src) means src attacks the same target.
    MirrorAttack {
        attacker: Option<Source>,
        chance: f32,
        damage_percent: f32,
    },
    /// Blessing from BoostHealthAndAttackSkill (Giant Growth / Good Looking):
    /// tracks the integer max_hp bonus added to this fighter so expiry/purge/recast
    /// restores max_hp cleanly.
    MaxHealthBonus(i32),
    /// Blessing from AddHealForTurnDamage (Spies Glee): heals attacker for
    /// percent% of damage dealt.
    HealOnDealDamage(f32),
    /// Curse from AttackAndApplyAoeCurse (Dancing Spark / Lasting Effect):
    /// spreads percent% of damage taken to living allies of the cursed unit.
    AoeCurse(f32),
    /// Blessing from MirrorDebuffsSkill (Untouchable / Sacred Ritual):
    /// reflects incoming curses back to the attacker with `chance`% probability,
    /// and blocks the curse on the buffed unit when `immune` is true.
    MirrorDebuffs { chance: f32, immune: bool },
    /// Curse from AttackAndApplyHealOnAttackSkill (Angelic Touch / Black Curse):
    /// heals attackers hitting this cursed unit for `percent`% of their max_hp.
    HealAttackerOnHit(f32),
    /// Curse from AttackAndApplyVolleySkill (Marksmen Volley):
    /// deals `percent`% extra damage to this cursed unit whenever it takes damage.
    Volley(f32),
    /// Curse from AttackAndApplyDotAndHealSkill (Witch Sinister Smite / Leech):
    /// deals `dot_damage_percent`% periodic damage to the cursed unit and heals
    /// the caster for `dot_heal_percent`% of `damage_base` (or caster attack).
    DotAndHeal {
        damage_base: Option<f32>,
        dot_damage_percent: f32,
        dot_heal_percent: f32,
    },
    /// Curse from AttackAndApplyMissChanceSkill (Cheap Trick / Blinding Powder):
    /// gives the cursed attacker `chance`% probability to miss each hit.
    MissChance(f32),
    /// Blessing from ApplyEvadeChanceSkill (Flash Bomb / Ethereal):
    /// gives the buffed defender `chance`% probability to evade incoming hits.
    EvadeChance(f32),
    /// Blessing from ApplyCritChanceSkill (Way of the Pig / Rampage):
    /// gives the buffed attacker `chance`% probability to deal `extra_damage`% bonus damage.
    CritChance { chance: f32, extra_damage: f32 },
    /// Curse from AttackAndApplyRageBlockSkill (Burp / Freezing Cold / Numbing Poison):
    /// prevents the cursed unit from using the rage pepper; income still accrues.
    RageBlock,
    /// Blessing from ImmuneAndHealSkill (So shiny):
    /// makes the buffed unit immune to incoming hit damage and heals `f32`% of that damage.
    ImmuneAndHeal(f32),
    /// Blessing from LeechSkill (Restore Order / Spirit's Protection):
    /// heals the buffed attacker for `f32`% of damage dealt.
    Leech(f32),
    /// Blessing from ChanceToProtectAlliesSkill (Pig Protection):
    /// gives `protector` `chance`% probability to intercept attacks targeting this ally.
    ProtectAlly { protector: Source, chance: f32 },
    /// Curse from AttackAndDealDamageDelayed (Time flies like dynamite / Blazing Feathers / You are Bugged):
    /// deals `damage` to the cursed unit (or `all` living allies) when duration expires naturally.
    DelayedDamage { damage: f32, all: bool },
    /// Blessing from RestockSkill (Minion Merchant Restock):
    /// gives `chance`% probability to keep a consumable when used.
    Restock(f32),
    /// Passive from IgnoreDamage (Dodge / Ironclad):
    /// ignores incoming hit damage above (`ignore_higher = true`) or below (`false`) `threshold`.
    IgnoreDamage { threshold: i32, ignore_higher: bool },
    /// Passive from ImmunityToCurses (Dirty Tricks):
    /// prevents any curse from being applied to this unit.
    ImmuneToCurses,
    /// Passive from IncreaseHealingReceivedPassive (Drain Life):
    /// increases healing received by `f32`%.
    HealingBonus(f32),
    /// Passive from ModifyDamageByDefeatedPigs (Incompetent Minions):
    /// increases damage dealt by `f32`% per defeated pig in the wave.
    DamagePerDefeatedPig(f32),
    /// Passive from ModifyDamageByRageMeter (Wildling):
    /// modifies damage dealt by `percent_per_delta`% per rage point above/below `min_max_value`.
    DamageByRage {
        percent_per_delta: f32,
        higher: bool,
        min_max_value: f32,
    },
    /// Passive from FullPockets (Wealthy Pig):
    /// awards `min_amount..=max_amount` gold to the player whenever this unit takes hit damage.
    FullPockets { min_amount: u32, max_amount: u32 },
    /// Passive from SelfDestructOnDamageReceived (Trigger):
    /// self-destructs and deals `f32`% attack damage to the attacker when hit.
    SelfDestructOnHit(f32),
    /// Passive from Undead (Undead):
    /// revives with `revive_health_percent`% max HP after `revive_turns` pig turns when defeated.
    Undead {
        revive_turns: u32,
        revive_health_percent: f32,
    },
    /// Blessing from AOEDamageAfterAttack (Dragon Breath / Twin Lightning / Scissors / *BEEP* Attack!):
    /// has `chance`% probability after attacking to deal `damage_percent`% attack damage to all living enemies.
    AoeAfterAttack { chance: f32, damage_percent: f32 },
    /// Passive from RevengeAllyDeath: when an ally dies, counter-attacks a random enemy for `damage_percent`% attack.
    RevengeAllyDeath { damage_percent: f32 },
    /// Passive from IncreaseDamageOnDeath: when this unit dies, living allies gain `percent`% of their attack.
    IncreaseDamageOnDeath { percent: f32 },
    /// Passive from IncreaseHealthonDeath: when this unit dies, living allies gain `percent`% max HP and heal by that amount.
    IncreaseHealthonDeath { percent: f32 },
    /// Passive from PassiveReflect: reflects `damage_percent`% of wearer's attack to the attacker (or all enemies if `target_all`).
    PassiveReflect { damage_percent: f32, target_all: bool },
    /// Passive from ModifyDamageByHealthTreshold:
    /// increases outgoing damage by `damage_increase`% when HP% is below `hp_threshold`%
    /// (repeating every `hp_threshold`% lost if `repeat` is true).
    DamageByHealthThreshold {
        damage_increase: f32,
        hp_threshold: f32,
        repeat: bool,
    },
    /// Passive from PassiveBonusAgainstBirds:
    /// multiplies outgoing damage by `multiplier_percent`% against `target_bird` (0=Red..4=Blues).
    BonusAgainstBird {
        target_bird: usize,
        multiplier_percent: f32,
    },
    /// Passive/environmental effect from IncreaseRageIncome / ReduceRageReceivedPermanent:
    /// modifies hero rage gained by `f32`% (positive increases, negative reduces).
    RageIncomeModifier(f32),
    /// Native operation40, applied after all operation39 income modifiers.
    RageIncomeReduction(f32),
    /// Passive from PassiveResilienceAura (Leviathan / Inner Rage / Resilience):
    /// reduces incoming damage by `reduction_per_ally`% for each other living ally.
    ResilienceAura { reduction_per_ally: f32 },
    /// Passive from PassiveBirdShelterAura:
    /// gives `chance_to_block`% probability to block damage from `target_bird` (0=Red..4=Blues).
    BirdShelterAura {
        target_bird: usize,
        chance_to_block: f32,
    },
    /// Passive from PassiveStunAura (Knockout / Bedtime):
    /// gives `chance`% probability on attack hit to stun the target for `duration` turns.
    StunOnAttack { chance: f32, duration: i32 },
    /// Periodic effect from DamageOverTime / DamageAndStun:
    /// every `delay_turns` ticks on source turn, deals `fixed_damage` and optionally stuns.
    PeriodicHazard {
        fixed_damage: i32,
        delay_turns: u32,
        countdown: u32,
        random_target: bool,
        stun_chance: f32,
        stun_duration: i32,
    },
    /// Periodic effect from HealOverTime:
    /// every `delay_turns` ticks on source turn, heals `fixed_heal` or `percent`% max HP.
    PeriodicHot {
        fixed_heal: i32,
        percent: f32,
        delay_turns: u32,
        countdown: u32,
        all: bool,
    },
    /// Periodic effect from SummonCombatantDelayed:
    /// every `delay_turns` ticks on source turn, summons `amount` combatants from `table_index`.
    DelayedSummon {
        table_index: u32,
        amount: usize,
        delay_turns: u32,
        countdown: u32,
    },
    /// ImmunityToPurge: prevents positive effects from being purged.
    ImmunityToPurge,
    /// ImmunityToTaunt: prevents Taunt curses from applying.
    ImmunityToTaunt,
    /// ChanceToResistCurse: chance% to resist incoming curses.
    ChanceToResistCurse(f32),
    /// FillRageOnKnockout: adds fill_rage when wearer is knocked out.
    FillRageOnKnockout(f32),
    /// HealOnDeath template: one-use ReviveOnDeath(57), OnAllHealthLost(21).
    HealOnDeath(f32),
    /// RevengeOwnDeath: deals damage_percent% attack to enemies when wearer dies.
    RevengeOwnDeath { damage_percent: f32, all: bool },
    /// EggSurpriseOnDeath: deals damage, stun_chance, and purge_chance when wearer dies.
    EggSurpriseOnDeath {
        damage_percent: f32,
        stun_chance: f32,
        stun_duration: i32,
        purge_chance: f32,
    },
    /// SpawnPigsOnDeath: summons amount pigs from table_id when wearer dies.
    SpawnPigsOnDeath {
        table_id: &'static str,
        amount: usize,
    },
    /// TriggerApocalypse: environmental visual trigger on pig death.
    TriggerApocalypse,
    /// Demonic: demonic pig passive marker.
    Demonic,
    /// IncreaseDamageAndHealthPerTurn: amplifies attack and max HP each turn for remaining_turns.
    AmplifyPerTurn {
        increase_percent: f32,
        remaining_turns: u32,
    },
    /// LeechBlessingsForHealth: on attack against a buffed target, heals and optionally purges.
    LeechBlessingsForHealth {
        chance: f32,
        health_percent: f32,
        remove_effects: bool,
        heal_all: bool,
    },
    /// ReduceDebuffedDamage: reduces incoming damage when defender has any curse.
    ReduceDebuffedDamage {
        chance: f32,
        reduction_percent: f32,
    },
    /// PassiveBonusAgainstSpecificDebuff: bonus% damage when target has matching debuff.
    BonusAgainstSpecificDebuff {
        debuff_mask: u8,
        bonus_percent: f32,
    },
    /// DamageOverTimeScaled / DamageOverTimeScaledDummy: periodic % max HP hazard.
    PeriodicScaledHazard {
        damage_percent: f32,
        delay_turns: u32,
        countdown: u32,
    },
    /// AttackAndApplyStealHealingSkill: curse that steals% of healing received.
    StealHealing(f32),
    /// StealHeal: passive chance% to steal intensity*100% of enemy healing.
    StealHealPassive { chance: f32, intensity: f32 },
    /// Delayed periodic buff/curse (IncreaseDamageDelayed, ApplyDelayedStun, ReduceDamageReceivedDelayed, ReflectDelayed).
    PeriodicApply {
        apply_kind: PeriodicApplyKind,
        delay_turns: u32,
        countdown: u32,
        effect_duration: i32,
        random_target: bool,
    },
    /// BurnCursesOnAttack: bonus% damage per curse on target, optionally cleansing curses.
    BurnCursesOnAttack {
        chance: f32,
        bonus_percent: f32,
        remove_effects: bool,
    },
    /// DamageWhenStunned: deals damage_percent% of source_attack when bearer is stunned on turn.
    DamageWhenStunned {
        damage_percent: f32,
        source_attack: f32,
    },
    /// ExecuteOnAttack: bonus% damage when target HP <= life_percent%.
    ExecuteOnAttack {
        life_percent: f32,
        damage_percent: f32,
        chance: f32,
    },
    /// ModifyDamageByHealthDelta: scales attack by HP delta from 100%.
    DamageByHealthDelta {
        percent_per_delta: f32,
        lower_or_higher: f32,
        min_max_value: f32,
    },
    /// SufferStunOnAttack: chance% to stun self for duration after attacking.
    SufferStunOnAttack { chance: f32, duration: i32 },
    /// DotCritChance: chance% for DoT damage to crit by +bonus_percent%.
    DotCritChance { chance: f32, bonus_percent: f32 },
    /// CriticalHealing: chance% for healing to crit by +increase_healing%.
    CriticalHealing { chance: f32, increase_healing: f32 },
    /// IncreaseDamagePerBuff: chance% to gain +damage_increase% per own buff.
    IncreaseDamagePerBuff {
        chance: f32,
        damage_increase: f32,
        remove_buffs: bool,
    },
    /// ReduceDamageTaken: chance% to reduce incoming damage by reduction_percent%.
    ReduceDamageTaken {
        chance: f32,
        reduction_percent: f32,
    },
    /// ChanceToResetCharge: chance% on attack to increase enemy charge turns.
    ChanceToResetCharge {
        chance: f32,
        reduce_charge: u32,
        all: bool,
    },
    /// ModifyCritDamage: extra% bonus crit damage.
    ModifyCritDamage(f32),
    /// ChanceToDodge: chance% to reduce incoming damage by reduction_percent%.
    ChanceToDodge {
        chance: f32,
        reduction_percent: f32,
    },
    /// DealDamageOnDefeat: deals damage_percent% to opposing faction on death.
    DealDamageOnDefeat(f32),
    /// AddPrincePorky: environmental ally marker.
    AddPrincePorky,
    /// KillUndead: chance% to prevent undead revive on kill.
    KillUndead(f32),
    /// BlockDamageToMaxHPSkill: caps single hit to max_percent% of max HP.
    CapDamageToMaxHp(f32),
    /// ModifyBedtimeSkill: extends stun duration by delta turns.
    ModifyBedtime(i32),
    /// PassiveChanceSelfHeal: periodic chance% to heal heal_percent% max HP.
    PeriodicChanceSelfHeal {
        heal_percent: f32,
        chance: f32,
        delay_turns: u32,
        countdown: u32,
    },
    /// PassiveChainAura: chance% on attack to chain damage_percent% to another enemy.
    ChainAura { chance: f32, damage_percent: f32 },
    /// PassiveDispelAura: chance% on attack to purge target blessings.
    DispelOnAttack { chance: f32 },
    /// PassiveRageShieldAura: reduces incoming rage damage by reduction_percent%.
    RageShield(f32),
    /// PassiveResistDispelAura: chance% to resist purge.
    ResistDispel(f32),
    /// PassiveVengefulAura: adds missing_hp% * ratio/100 bonus attack.
    VengefulAura(f32),
    /// PassiveResurrectAura: chance% on death to revive with revive_percent% max HP.
    ResurrectAura { chance: f32, revive_percent: f32 },
    /// PassiveTimejumpAura: chance% after acting to grant an extra turn.
    TimejumpAura(f32),
    /// PassiveBoostAfterAttack: chance% after attacking to gain AttackBonus(damage_increase) for duration.
    BoostAfterAttack {
        chance: f32,
        damage_increase: f32,
        duration: i32,
    },
    /// ChanceToDamageBanner: chance% on attack to deal damage_percent% attack to enemy banner.
    ChanceToDamageBanner { chance: f32, damage_percent: f32 },
    /// HealAllyAfterRage: heals allies (percent_max_hp%) and banner (percent_banner%) after rage.
    HealAllyAfterRage {
        percent_max_hp: f32,
        percent_banner: f32,
    },
    /// HealAfterAttack: chance% on attack to heal self (or all allies) by heal_percent% max HP.
    HealAfterAttack {
        chance: f32,
        heal_percent: f32,
        all: bool,
    },
    /// DropCoinsAfterAttack: chance% on attack to award min_amount..=max_amount gold.
    DropCoinsAfterAttack {
        chance: f32,
        min_amount: u32,
        max_amount: u32,
    },
    /// BonusDamageToBanner: bonus_damage% against banner when below life_percent_to_activate%.
    BonusDamageToBanner {
        bonus_damage: f32,
        life_percent_to_activate: f32,
        chance: f32,
    },
    /// AttackEnemyAfterRage: after rage, strikes strongest (or random) enemy for damage_percent% attack.
    AttackEnemyAfterRage {
        strongest: bool,
        damage_percent: f32,
    },
    /// PassiveMocking: chance% each turn to apply Taunt on bearer for duration turns.
    PeriodicTaunt { chance: f32, duration: i32 },
    /// PassivePurify: chance% each turn to cleanse curses from allies.
    PeriodicPurify { chance: f32 },
    /// PassiveRageBlockAttacker: chance% when hit to apply RageBlock to attacker for duration turns.
    RageBlockAttacker { chance: f32, duration: i32 },
    /// PassiveUnderdogAura: boosts damage and health when outnumbered.
    UnderdogAura {
        damage_percent: f32,
        health_percent: f32,
    },
    /// PassiveIncreaseBirdDamageOnLowHP: increases healing when HP% <= hp_threshold%.
    LowHpHealBoost {
        heal_increase: f32,
        hp_threshold: f32,
    },
    /// PassiveReduceRespawn: chance% to reduce respawn/knockout turns.
    ReduceRespawn { reduce_turns: u32, chance: f32 },
    /// PassiveFinishTarget: chance% on attack to finish targets at or below health_threshold% HP.
    FinishTarget { health_threshold: f32, chance: f32 },
    /// PassiveImmuneAfterRevive: after reviving, chance% to gain Protection and optional curse immunity.
    ImmuneAfterRevive {
        duration: i32,
        chance: f32,
        immune_to_debuffs: bool,
        damage_reduction: f32,
    },
    /// PassiveShieldAfterAttack: chance% after attacking to gain Protection for duration turns.
    ShieldAfterAttack {
        chance: f32,
        damage_reduction: f32,
        duration: i32,
    },
    /// BirdShieldAfterCoinloss: chance% on hit/coinloss to gain Protection for duration turns.
    ShieldAfterCoinloss {
        chance: f32,
        damage_reduction: f32,
        duration: i32,
    },
    /// RevengeOwnRageUse: when player uses rage, counter-attacks for f32% attack.
    RevengeOwnRageUse(f32),
    /// PassiveReduceCharge: chance% per turn to reduce charge turns by reduce_turns.
    ReduceCharge { reduce_turns: u32, chance: f32 },
    /// PassiveHealWeakestAlly: chance% per turn to heal weakest ally by heal_percent% max HP.
    PeriodicHealWeakest { chance: f32, heal_percent: f32 },
    /// PassiveSpreadCurses: chance% on attack to spread curses from target to other enemies.
    SpreadCursesOnAttack { chance: f32, all: bool },
}

#[derive(Clone, Copy, Debug, PartialEq)]
pub enum PeriodicApplyKind {
    AttackBonus(f32),
    Protection(f32),
    Reflect(f32),
    Stun { chance: f32 },
}
impl EffectKind {
    pub fn is_curse(self) -> bool {
        matches!(
            self,
            Self::Weakness(_)
                | Self::Vulnerability(_)
                | Self::HealingReduction(_)
                | Self::Poison(_)
                | Self::Stun
                | Self::Taunt(_)
                | Self::Wet
                | Self::Goo(_)
                | Self::Ink
                | Self::Pumpkin
                | Self::AoeCurse(_)
                | Self::HealAttackerOnHit(_)
                | Self::Volley(_)
                | Self::DotAndHeal { .. }
                | Self::MissChance(_)
                | Self::RageBlock
                | Self::DelayedDamage { .. }
                | Self::StealHealing(_)
        )
    }
}

#[derive(Clone, Copy, Debug, PartialEq)]
pub struct ActiveEffect {
    pub skill_id: &'static str,
    pub source: Source,
    /// Negative durations persist; zero is expired.
    pub turns: i32,
    pub kind: EffectKind,
}

#[derive(Clone, Debug, Default, PartialEq)]
pub struct Effects {
    entries: Vec<ActiveEffect>,
}

#[derive(Default)]
pub struct PeriodicTicks {
    pub hazards: Vec<(&'static str, i32, bool, f32, i32)>,
    pub scaled_hazards: Vec<f32>,
    pub hots: Vec<(i32, f32, bool)>,
    pub summons: Vec<(u32, usize)>,
    pub amplify_per_turn: Vec<(&'static str, Source, f32)>,
    pub periodic_applies: Vec<(&'static str, Source, PeriodicApplyKind, i32, bool)>,
    pub stunned_damages: Vec<f32>,
    pub chance_self_heals: Vec<(f32, f32)>,
    pub periodic_taunts: Vec<(&'static str, f32, i32)>,
    pub periodic_purifies: Vec<f32>,
    pub periodic_heal_weakest: Vec<(f32, f32)>,
}

impl Effects {
    pub fn entries(&self) -> &[ActiveEffect] {
        &self.entries
    }

    pub fn apply(&mut self, skill_id: &'static str, source: Source, turns: i32, kind: EffectKind) {
        if turns == 0 {
            return;
        }
        // A recast refreshes this source's same named effect, while distinct
        // sources/skills remain separate and can expire independently.
        self.entries.retain(|old| {
            !(old.skill_id == skill_id
                && old.source == source
                && std::mem::discriminant(&old.kind) == std::mem::discriminant(&kind))
        });
        self.entries.push(ActiveEffect {
            skill_id,
            source,
            turns,
            kind,
        });
    }

    pub fn advance_source_turn(&mut self, side: Side) {
        let _ = self.advance_source_turn_with_delayed(side);
    }

    pub fn advance_source_turn_with_delayed(&mut self, side: Side) -> Vec<(f32, bool)> {
        let mut expired_delayed = Vec::new();
        for effect in &mut self.entries {
            if effect.source.side == side && effect.turns > 0 {
                effect.turns -= 1;
                if effect.turns == 0 {
                    if let EffectKind::DelayedDamage { damage, all } = effect.kind {
                        expired_delayed.push((damage, all));
                    }
                }
            }
        }
        self.entries.retain(|effect| effect.turns != 0);
        expired_delayed
    }

    pub fn max_health_bonus(&self) -> i32 {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::MaxHealthBonus(bonus) => Some(bonus),
                _ => None,
            })
            .sum()
    }

    pub fn cleanse(&mut self) {
        self.entries.retain(|effect| !effect.kind.is_curse());
    }
    pub fn purge(&mut self) {
        self.entries.retain(|effect| effect.kind.is_curse());
    }
    pub fn has_curse(&self) -> bool {
        self.entries.iter().any(|effect| effect.kind.is_curse())
    }
    pub fn is_stunned(&self) -> bool {
        self.entries.iter().any(|e| e.kind == EffectKind::Stun)
    }
    pub fn is_poisoned(&self) -> bool {
        self.entries
            .iter()
            .any(|e| matches!(e.kind, EffectKind::Poison(_)))
    }
    pub fn is_protected(&self) -> bool {
        self.entries
            .iter()
            .any(|e| matches!(e.kind, EffectKind::Protection(_)))
    }

    pub fn protection(&self) -> f32 {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::Protection(value) => Some(value),
                _ => None,
            })
            .sum::<f32>()
            .clamp(0., 100.)
    }
    pub fn attack_percent(&self) -> f32 {
        (100.
            + self
                .entries
                .iter()
                .map(|e| match e.kind {
                    EffectKind::AttackBonus(value) => value,
                    EffectKind::Weakness(value) => -value,
                    // Goo reduces damage dealt by its configured percentage.
                    EffectKind::Goo(value) => -value,
                    _ => 0.,
                })
                .sum::<f32>())
        .max(0.)
    }
    pub fn is_wet(&self) -> bool {
        self.entries.iter().any(|e| e.kind == EffectKind::Wet)
    }
    pub fn is_goo(&self) -> bool {
        self.entries
            .iter()
            .any(|e| matches!(e.kind, EffectKind::Goo(_)))
    }
    pub fn is_ink(&self) -> bool {
        self.entries.iter().any(|e| e.kind == EffectKind::Ink)
    }
    pub fn is_pumpkin(&self) -> bool {
        self.entries.iter().any(|e| e.kind == EffectKind::Pumpkin)
    }
    pub fn vulnerability(&self) -> f32 {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::Vulnerability(value) | EffectKind::BlessingVulnerability(value) => {
                    Some(value)
                }
                _ => None,
            })
            .sum()
    }
    pub fn poison_damage(&self) -> i32 {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::Poison(value) => Some(value),
                _ => None,
            })
            .sum()
    }
    pub fn regeneration(&self) -> i32 {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::Regeneration(value) => Some(value),
                _ => None,
            })
            .sum()
    }
    /// OnReceiveHealing (10), ReduceHealingReceived (43): each effect
    /// multiplies the running float; HealCurrentTurn normalizes after the pass.
    /// Native 0x51a7ff / 0x508843. Other healing trigger operations are pending.
    pub(crate) fn reduce_healing(&self, amount: f32) -> f32 {
        self.entries.iter().fold(amount, |amount, effect| match effect.kind {
            EffectKind::HealingReduction(reduction) => ((100. - reduction) * amount) / 100.,
            EffectKind::HealingBonus(bonus) => ((100. + bonus) * amount) / 100.,
            _ => amount,
        })
    }
    pub fn taunt_target(&self) -> Option<usize> {
        self.entries.iter().rev().find_map(|e| match e.kind {
            EffectKind::Taunt(index) => Some(index),
            _ => None,
        })
    }
    pub fn retaliation_damage(&self, received: i32) -> i32 {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::Retaliation(value) => Some(value.damage(received)),
                _ => None,
            })
            .sum()
    }
    pub fn rage_on_hit(&self) -> f32 {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::RageOnHit(value) => Some(value),
                _ => None,
            })
            .sum()
    }
    pub fn aoe_curse_spreads(&self) -> Vec<f32> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::AoeCurse(spread) => Some(spread),
                _ => None,
            })
            .collect()
    }
    pub fn mirror_debuffs(&self) -> Vec<(f32, bool)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::MirrorDebuffs { chance, immune } => Some((chance, immune)),
                _ => None,
            })
            .collect()
    }
    pub fn heal_attacker_on_hit_percents(&self) -> Vec<f32> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::HealAttackerOnHit(percent) => Some(percent),
                _ => None,
            })
            .collect()
    }
    pub fn volley_percents(&self) -> Vec<f32> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::Volley(percent) => Some(percent),
                _ => None,
            })
            .collect()
    }
    pub fn dot_and_heal_entries(&self) -> Vec<(Source, Option<f32>, f32, f32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::DotAndHeal {
                    damage_base,
                    dot_damage_percent,
                    dot_heal_percent,
                } => Some((e.source, damage_base, dot_damage_percent, dot_heal_percent)),
                _ => None,
            })
            .collect()
    }
    pub fn miss_chances(&self) -> Vec<f32> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::MissChance(chance) => Some(chance),
                _ => None,
            })
            .collect()
    }
    pub fn evade_chances(&self) -> Vec<f32> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::EvadeChance(chance) => Some(chance),
                _ => None,
            })
            .collect()
    }
    pub fn blessing_count(&self) -> usize {
        self.entries.iter().filter(|e| !e.kind.is_curse()).count()
    }
    pub fn crit_chances(&self) -> Vec<(f32, f32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::CritChance {
                    chance,
                    extra_damage,
                } => Some((chance, extra_damage)),
                _ => None,
            })
            .collect()
    }
    pub fn has_rage_block(&self) -> bool {
        self.entries
            .iter()
            .any(|e| matches!(e.kind, EffectKind::RageBlock))
    }
    pub fn immune_and_heal_percent(&self) -> Option<f32> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::ImmuneAndHeal(pct) => Some(pct),
                _ => None,
            })
            .reduce(f32::max)
    }
    pub fn leech_percent(&self) -> f32 {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::Leech(pct) => Some(pct),
                _ => None,
            })
            .sum()
    }
    pub fn protect_allies(&self) -> Vec<(Source, f32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::ProtectAlly { protector, chance } => Some((protector, chance)),
                _ => None,
            })
            .collect()
    }
    pub fn restock_chance(&self) -> f32 {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::Restock(chance) => Some(chance),
                _ => None,
            })
            .reduce(f32::max)
            .unwrap_or(0.)
    }
    pub fn ignores_damage(&self, amount: i32) -> bool {
        self.entries.iter().any(|e| match e.kind {
            EffectKind::IgnoreDamage {
                threshold,
                ignore_higher,
            } => (ignore_higher && amount > threshold) || (!ignore_higher && amount < threshold),
            _ => false,
        })
    }
    pub fn is_immune_to_curses(&self) -> bool {
        self.entries
            .iter()
            .any(|e| matches!(e.kind, EffectKind::ImmuneToCurses))
    }
    pub fn damage_per_defeated_pig(&self) -> f32 {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::DamagePerDefeatedPig(pct) => Some(pct),
                _ => None,
            })
            .sum()
    }
    pub fn damage_by_rage_bonus(&self, rage: u32) -> f32 {
        self.damage_by_rage_bonus_float(rage as f32)
    }
    pub(crate) fn damage_by_rage_bonus_float(&self, rage: f32) -> f32 {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::DamageByRage {
                    percent_per_delta,
                    higher,
                    min_max_value,
                } => {
                    let delta = if higher {
                        (rage - min_max_value).max(0.)
                    } else {
                        (min_max_value - rage).max(0.)
                    };
                    Some(delta * percent_per_delta)
                }
                _ => None,
            })
            .sum()
    }
    pub fn full_pockets(&self) -> Option<(u32, u32)> {
        self.entries.iter().find_map(|e| match e.kind {
            EffectKind::FullPockets {
                min_amount,
                max_amount,
            } => Some((min_amount, max_amount)),
            _ => None,
        })
    }
    pub fn self_destruct_on_hit_percent(&self) -> Option<f32> {
        self.entries.iter().find_map(|e| match e.kind {
            EffectKind::SelfDestructOnHit(pct) => Some(pct),
            _ => None,
        })
    }
    pub fn undead_revive(&self) -> Option<(u32, f32)> {
        self.entries.iter().find_map(|e| match e.kind {
            EffectKind::Undead {
                revive_turns,
                revive_health_percent,
            } => Some((revive_turns, revive_health_percent)),
            _ => None,
        })
    }
    pub fn aoe_after_attack(&self) -> Vec<(f32, f32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::AoeAfterAttack {
                    chance,
                    damage_percent,
                } => Some((chance, damage_percent)),
                _ => None,
            })
            .collect()
    }
    pub fn stun_attackers(&self) -> Vec<(&'static str, f32, i32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::StunAttacker { chance, duration } => {
                    Some((e.skill_id, chance, duration))
                }
                _ => None,
            })
            .collect()
    }
    pub fn weaken_attackers(&self) -> Vec<(&'static str, f32, i32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::WeakenAttacker {
                    reduction,
                    duration,
                } => Some((e.skill_id, reduction, duration)),
                _ => None,
            })
            .collect()
    }
    pub fn counter_blessings(&self) -> Vec<(f32, f32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::Counter {
                    chance,
                    damage_percent,
                } => Some((chance, damage_percent)),
                _ => None,
            })
            .collect()
    }
    pub fn protector_counters(&self) -> Vec<(Source, f32, f32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::ProtectorCounter {
                    protector,
                    chance,
                    damage_percent,
                } => Some((protector, chance, damage_percent)),
                _ => None,
            })
            .collect()
    }
    pub fn heal_on_hit_blessings(&self) -> Vec<(f32, f32, bool)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::HealOnHit {
                    percent,
                    chance,
                    effect_all,
                } => Some((percent, chance, effect_all)),
                _ => None,
            })
            .collect()
    }
    pub fn heal_links(&self) -> Vec<(Source, f32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::HealLink { partner, percent } => Some((partner, percent)),
                _ => None,
            })
            .collect()
    }
    pub fn mirror_attacks(&self) -> Vec<(Option<Source>, f32, f32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::MirrorAttack {
                    attacker,
                    chance,
                    damage_percent,
                } => Some((attacker, chance, damage_percent)),
                _ => None,
            })
            .collect()
    }
    pub fn is_immune_to_purge(&self) -> bool {
        self.entries
            .iter()
            .any(|e| matches!(e.kind, EffectKind::ImmunityToPurge))
    }
    pub fn is_immune_to_taunt(&self) -> bool {
        self.entries
            .iter()
            .any(|e| matches!(e.kind, EffectKind::ImmunityToTaunt))
    }
    pub fn curse_resist_chances(&self) -> Vec<f32> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::ChanceToResistCurse(chance) => Some(chance),
                _ => None,
            })
            .collect()
    }
    pub fn fill_rage_on_knockout(&self) -> f32 {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::FillRageOnKnockout(v) => Some(v),
                _ => None,
            })
            .sum()
    }
    pub(crate) fn take_revive_on_death_percent(&mut self) -> Option<f32> {
        let index = self
            .entries
            .iter()
            .position(|e| matches!(e.kind, EffectKind::HealOnDeath(_)))?;
        let EffectKind::HealOnDeath(percent) = self.entries.remove(index).kind else {
            unreachable!()
        };
        Some(percent)
    }

    pub fn revenge_own_death(&self) -> Vec<(f32, bool)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::RevengeOwnDeath {
                    damage_percent,
                    all,
                } => Some((damage_percent, all)),
                _ => None,
            })
            .collect()
    }
    pub fn egg_surprise_on_death(&self) -> Vec<(f32, f32, i32, f32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::EggSurpriseOnDeath {
                    damage_percent,
                    stun_chance,
                    stun_duration,
                    purge_chance,
                } => Some((damage_percent, stun_chance, stun_duration, purge_chance)),
                _ => None,
            })
            .collect()
    }
    pub fn spawn_pigs_on_death(&self) -> Vec<(&'static str, usize)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::SpawnPigsOnDeath { table_id, amount } => Some((table_id, amount)),
                _ => None,
            })
            .collect()
    }
    pub fn leech_blessings_for_health(&self) -> Vec<(f32, f32, bool, bool)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::LeechBlessingsForHealth {
                    chance,
                    health_percent,
                    remove_effects,
                    heal_all,
                } => Some((chance, health_percent, remove_effects, heal_all)),
                _ => None,
            })
            .collect()
    }
    pub fn curse_count(&self) -> usize {
        self.entries.iter().filter(|e| e.kind.is_curse()).count()
    }
    pub fn reduce_debuffed_damage(&self) -> Vec<(f32, f32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::ReduceDebuffedDamage {
                    chance,
                    reduction_percent,
                } => Some((chance, reduction_percent)),
                _ => None,
            })
            .collect()
    }
    pub fn specific_debuff_bonus_multiplier(&self, target_effects: &Effects) -> f32 {
        let mut mask = 0u8;
        for e in &target_effects.entries {
            match e.kind {
                EffectKind::Wet => mask |= 1 << 0,
                EffectKind::Goo(_) => mask |= 1 << 1,
                EffectKind::Stun => mask |= 1 << 2,
                EffectKind::Pumpkin => mask |= 1 << 3,
                EffectKind::Ink => mask |= 1 << 4,
                _ => {}
            }
        }
        if mask == 0 {
            return 1.;
        }
        let bonus: f32 = self
            .entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::BonusAgainstSpecificDebuff {
                    debuff_mask,
                    bonus_percent,
                } if (debuff_mask & mask) != 0 => Some(bonus_percent),
                _ => None,
            })
            .sum();
        (1. + bonus / 100.).max(0.)
    }
    pub fn steal_healing_percent(&self) -> f32 {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::StealHealing(p) => Some(p),
                _ => None,
            })
            .sum()
    }
    pub fn steal_heal_passives(&self) -> Vec<(f32, f32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::StealHealPassive { chance, intensity } => Some((chance, intensity)),
                _ => None,
            })
            .collect()
    }
    pub fn burn_curses_on_attack(&self) -> Vec<(f32, f32, bool)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::BurnCursesOnAttack {
                    chance,
                    bonus_percent,
                    remove_effects,
                } => Some((chance, bonus_percent, remove_effects)),
                _ => None,
            })
            .collect()
    }
    pub fn execute_on_attack(&self) -> Vec<(f32, f32, f32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::ExecuteOnAttack {
                    life_percent,
                    damage_percent,
                    chance,
                } => Some((life_percent, damage_percent, chance)),
                _ => None,
            })
            .collect()
    }
    pub fn damage_by_health_delta_multiplier(&self, hp_ratio: f32) -> f32 {
        let mut mult = 1.0f32;
        for e in &self.entries {
            if let EffectKind::DamageByHealthDelta {
                percent_per_delta,
                lower_or_higher,
                min_max_value,
            } = e.kind
            {
                let missing_pct = ((1.0 - hp_ratio).clamp(0.0, 1.0)) * 100.0;
                let delta = if lower_or_higher < 0.0 {
                    missing_pct
                } else {
                    hp_ratio.clamp(0.0, 1.0) * 100.0
                };
                let pct = (delta * percent_per_delta).clamp(-min_max_value, min_max_value);
                mult *= (1.0 + pct / 100.0).max(0.0);
            }
        }
        mult
    }
    pub fn suffer_stun_on_attack(&self) -> Vec<(f32, i32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::SufferStunOnAttack { chance, duration } => Some((chance, duration)),
                _ => None,
            })
            .collect()
    }
    pub fn dot_crit_chances(&self) -> Vec<(f32, f32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::DotCritChance {
                    chance,
                    bonus_percent,
                } => Some((chance, bonus_percent)),
                _ => None,
            })
            .collect()
    }
    pub fn critical_healing_chances(&self) -> Vec<(f32, f32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::CriticalHealing {
                    chance,
                    increase_healing,
                } => Some((chance, increase_healing)),
                _ => None,
            })
            .collect()
    }
    pub fn increase_damage_per_buff(&self) -> Vec<(f32, f32, bool)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::IncreaseDamagePerBuff {
                    chance,
                    damage_increase,
                    remove_buffs,
                } => Some((chance, damage_increase, remove_buffs)),
                _ => None,
            })
            .collect()
    }
    pub fn reduce_damage_taken(&self) -> Vec<(f32, f32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::ReduceDamageTaken {
                    chance,
                    reduction_percent,
                } => Some((chance, reduction_percent)),
                _ => None,
            })
            .collect()
    }
    pub fn reset_charge_on_attack(&self) -> Vec<(f32, u32, bool)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::ChanceToResetCharge {
                    chance,
                    reduce_charge,
                    all,
                } => Some((chance, reduce_charge, all)),
                _ => None,
            })
            .collect()
    }
    pub fn crit_damage_bonus(&self) -> f32 {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::ModifyCritDamage(p) => Some(p),
                _ => None,
            })
            .sum()
    }
    pub fn dodge_chances(&self) -> Vec<(f32, f32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::ChanceToDodge {
                    chance,
                    reduction_percent,
                } => Some((chance, reduction_percent)),
                _ => None,
            })
            .collect()
    }
    pub fn deal_damage_on_defeat(&self) -> f32 {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::DealDamageOnDefeat(p) => Some(p),
                _ => None,
            })
            .sum()
    }
    pub fn kill_undead_chances(&self) -> Vec<f32> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::KillUndead(c) => Some(c),
                _ => None,
            })
            .collect()
    }
    pub fn max_hp_damage_cap_percent(&self) -> Option<f32> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::CapDamageToMaxHp(p) => Some(p),
                _ => None,
            })
            .reduce(f32::min)
    }
    pub fn bedtime_duration_bonus(&self) -> i32 {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::ModifyBedtime(d) => Some(d),
                _ => None,
            })
            .sum()
    }
    pub fn stun_attacker_effects(&self) -> Vec<(&'static str, f32, i32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::StunAttacker { chance, duration } => Some((e.skill_id, chance, duration)),
                _ => None,
            })
            .collect()
    }
    pub fn chain_auras(&self) -> Vec<(f32, f32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::ChainAura {
                    chance,
                    damage_percent,
                } => Some((chance, damage_percent)),
                _ => None,
            })
            .collect()
    }
    pub fn dispel_on_attack_chances(&self) -> Vec<f32> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::DispelOnAttack { chance } => Some(chance),
                _ => None,
            })
            .collect()
    }
    pub fn rage_shield_reduction(&self) -> f32 {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::RageShield(r) => Some(r),
                _ => None,
            })
            .sum()
    }
    pub fn resist_dispel_chances(&self) -> Vec<f32> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::ResistDispel(c) => Some(c),
                _ => None,
            })
            .collect()
    }
    pub fn vengeful_multiplier(&self, hp_ratio: f32) -> f32 {
        let ratio: f32 = self
            .entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::VengefulAura(r) => Some(r),
                _ => None,
            })
            .sum();
        if ratio <= 0. {
            1.
        } else {
            let missing_pct = (1. - hp_ratio).clamp(0., 1.) * 100.;
            1. + (missing_pct * ratio) / 10000.
        }
    }
    pub fn resurrect_auras(&self) -> Vec<(f32, f32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::ResurrectAura {
                    chance,
                    revive_percent,
                } => Some((chance, revive_percent)),
                _ => None,
            })
            .collect()
    }
    pub fn timejump_chances(&self) -> Vec<f32> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::TimejumpAura(c) => Some(c),
                _ => None,
            })
            .collect()
    }
    pub fn boost_after_attack(&self) -> Vec<(&'static str, f32, f32, i32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::BoostAfterAttack {
                    chance,
                    damage_increase,
                    duration,
                } => Some((e.skill_id, chance, damage_increase, duration)),
                _ => None,
            })
            .collect()
    }
    pub fn chance_to_damage_banner(&self) -> Vec<(f32, f32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::ChanceToDamageBanner {
                    chance,
                    damage_percent,
                } => Some((chance, damage_percent)),
                _ => None,
            })
            .collect()
    }
    pub fn heal_ally_after_rage(&self) -> Vec<(f32, f32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::HealAllyAfterRage {
                    percent_max_hp,
                    percent_banner,
                } => Some((percent_max_hp, percent_banner)),
                _ => None,
            })
            .collect()
    }
    pub fn heal_after_attack(&self) -> Vec<(f32, f32, bool)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::HealAfterAttack {
                    chance,
                    heal_percent,
                    all,
                } => Some((chance, heal_percent, all)),
                _ => None,
            })
            .collect()
    }
    pub fn drop_coins_after_attack(&self) -> Vec<(f32, u32, u32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::DropCoinsAfterAttack {
                    chance,
                    min_amount,
                    max_amount,
                } => Some((chance, min_amount, max_amount)),
                _ => None,
            })
            .collect()
    }
    pub fn bonus_damage_to_banner(&self) -> Vec<(f32, f32, f32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::BonusDamageToBanner {
                    bonus_damage,
                    life_percent_to_activate,
                    chance,
                } => Some((bonus_damage, life_percent_to_activate, chance)),
                _ => None,
            })
            .collect()
    }
    pub fn attack_enemy_after_rage(&self) -> Vec<(bool, f32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::AttackEnemyAfterRage {
                    strongest,
                    damage_percent,
                } => Some((strongest, damage_percent)),
                _ => None,
            })
            .collect()
    }
    pub fn rage_block_attackers(&self) -> Vec<(&'static str, f32, i32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::RageBlockAttacker { chance, duration } => {
                    Some((e.skill_id, chance, duration))
                }
                _ => None,
            })
            .collect()
    }
    pub fn finish_target(&self) -> Vec<(f32, f32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::FinishTarget {
                    health_threshold,
                    chance,
                } => Some((health_threshold, chance)),
                _ => None,
            })
            .collect()
    }
    pub fn immune_after_revive(&self) -> Vec<(&'static str, i32, f32, bool, f32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::ImmuneAfterRevive {
                    duration,
                    chance,
                    immune_to_debuffs,
                    damage_reduction,
                } => Some((
                    e.skill_id,
                    duration,
                    chance,
                    immune_to_debuffs,
                    damage_reduction,
                )),
                _ => None,
            })
            .collect()
    }
    pub fn shield_after_attack(&self) -> Vec<(&'static str, f32, f32, i32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::ShieldAfterAttack {
                    chance,
                    damage_reduction,
                    duration,
                } => Some((e.skill_id, chance, damage_reduction, duration)),
                _ => None,
            })
            .collect()
    }
    pub fn shield_after_coinloss(&self) -> Vec<(&'static str, f32, f32, i32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::ShieldAfterCoinloss {
                    chance,
                    damage_reduction,
                    duration,
                } => Some((e.skill_id, chance, damage_reduction, duration)),
                _ => None,
            })
            .collect()
    }
    pub fn revenge_own_rage_use(&self) -> Vec<f32> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::RevengeOwnRageUse(pct) => Some(pct),
                _ => None,
            })
            .collect()
    }
    pub fn reduce_charge(&self) -> Vec<(u32, f32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::ReduceCharge {
                    reduce_turns,
                    chance,
                } => Some((reduce_turns, chance)),
                _ => None,
            })
            .collect()
    }
    pub fn spread_curses_on_attack(&self) -> Vec<(f32, bool)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::SpreadCursesOnAttack { chance, all } => Some((chance, all)),
                _ => None,
            })
            .collect()
    }
    pub fn heal_on_deal_damage_percent(&self) -> f32 {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::HealOnDealDamage(percent) => Some(percent),
                _ => None,
            })
            .sum()
    }
    pub fn revenge_ally_death_percents(&self) -> Vec<f32> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::RevengeAllyDeath { damage_percent } => Some(damage_percent),
                _ => None,
            })
            .collect()
    }
    pub fn death_damage_buff_percents(&self) -> Vec<f32> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::IncreaseDamageOnDeath { percent } => Some(percent),
                _ => None,
            })
            .collect()
    }
    pub fn death_health_buff_percents(&self) -> Vec<f32> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::IncreaseHealthonDeath { percent } => Some(percent),
                _ => None,
            })
            .collect()
    }
    pub fn passive_reflect_effects(&self) -> Vec<(f32, bool)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::PassiveReflect {
                    damage_percent,
                    target_all,
                } => Some((damage_percent, target_all)),
                _ => None,
            })
            .collect()
    }
    pub fn health_threshold_damage_multiplier(&self, hp_ratio: f32) -> f32 {
        let hp_pct = hp_ratio * 100.;
        let mut mult = 1.;
        for entry in &self.entries {
            if let EffectKind::DamageByHealthThreshold {
                damage_increase,
                hp_threshold,
                repeat,
            } = entry.kind
            {
                let count = if repeat && hp_threshold > 0. {
                    ((100. - hp_pct) / hp_threshold).floor().max(0.) as i32
                } else if hp_pct < hp_threshold {
                    1
                } else {
                    0
                };
                mult *= (1. + (count as f32) * damage_increase / 100.).max(0.);
            }
        }
        mult
    }
    pub fn bonus_against_bird_multiplier(&self, target_bird: Option<usize>) -> f32 {
        let Some(bird) = target_bird else {
            return 1.;
        };
        let mut mult = 1.;
        for entry in &self.entries {
            if let EffectKind::BonusAgainstBird {
                target_bird,
                multiplier_percent,
            } = entry.kind
            {
                if target_bird == bird {
                    mult *= (multiplier_percent / 100.).max(0.);
                }
            }
        }
        mult
    }
    pub(crate) fn add_attacked_rage(&self, amount: f32) -> f32 {
        self.entries.iter().fold(amount, |amount, entry| match entry.kind {
            EffectKind::RageOnHit(value) => amount + value,
            _ => amount,
        })
    }
    pub(crate) fn modify_rage_income(&self, mut amount: f32) -> f32 {
        // Native trigger13 sorts operation39 before40 and evaluates every
        // operation separately. Preserve mul/div/add rather than sum percentages.
        for entry in &self.entries {
            if let EffectKind::RageIncomeModifier(percent) = entry.kind {
                amount += (percent * amount) / 100.;
            }
        }
        for entry in &self.entries {
            if let EffectKind::RageIncomeReduction(percent) = entry.kind {
                amount += (percent * amount) / -100.;
            }
        }
        amount
    }
    pub fn rage_income_modifier_percent(&self) -> f32 {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::RageIncomeModifier(pct) => Some(pct),
                EffectKind::RageIncomeReduction(pct) => Some(-pct),
                _ => None,
            })
            .sum()
    }
    pub fn resilience_reduction_per_ally(&self) -> f32 {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::ResilienceAura { reduction_per_ally } => Some(reduction_per_ally),
                _ => None,
            })
            .sum()
    }
    pub fn bird_shelter_chances(&self, attacker_bird: Option<usize>) -> Vec<f32> {
        let Some(bird) = attacker_bird else {
            return Vec::new();
        };
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::BirdShelterAura {
                    target_bird,
                    chance_to_block,
                } if target_bird == bird => Some(chance_to_block),
                _ => None,
            })
            .collect()
    }
    pub fn stun_on_attack_effects(&self) -> Vec<(&'static str, f32, i32)> {
        self.entries
            .iter()
            .filter_map(|e| match e.kind {
                EffectKind::StunOnAttack { chance, duration } => {
                    Some((e.skill_id, chance, duration))
                }
                _ => None,
            })
            .collect()
    }
    pub fn advance_periodic_ticks(&mut self, side: Side) -> PeriodicTicks {
        let mut ticks = PeriodicTicks::default();
        for effect in &mut self.entries {
            if effect.source.side != side {
                continue;
            }
            match &mut effect.kind {
                EffectKind::PeriodicHazard {
                    fixed_damage,
                    delay_turns,
                    countdown,
                    random_target,
                    stun_chance,
                    stun_duration,
                } => {
                    if *countdown <= 1 {
                        *countdown = (*delay_turns).max(1);
                        ticks.hazards.push((
                            effect.skill_id,
                            *fixed_damage,
                            *random_target,
                            *stun_chance,
                            *stun_duration,
                        ));
                    } else {
                        *countdown -= 1;
                    }
                }
                EffectKind::PeriodicHot {
                    fixed_heal,
                    percent,
                    delay_turns,
                    countdown,
                    all,
                } => {
                    if *countdown <= 1 {
                        *countdown = (*delay_turns).max(1);
                        ticks.hots.push((*fixed_heal, *percent, *all));
                    } else {
                        *countdown -= 1;
                    }
                }
                EffectKind::DelayedSummon {
                    table_index,
                    amount,
                    delay_turns,
                    countdown,
                } => {
                    if *countdown <= 1 {
                        *countdown = (*delay_turns).max(1);
                        ticks.summons.push((*table_index, *amount));
                    } else {
                        *countdown -= 1;
                    }
                }
                EffectKind::PeriodicScaledHazard {
                    damage_percent,
                    delay_turns,
                    countdown,
                } => {
                    if *countdown <= 1 {
                        *countdown = (*delay_turns).max(1);
                        ticks.scaled_hazards.push(*damage_percent);
                    } else {
                        *countdown -= 1;
                    }
                }
                EffectKind::AmplifyPerTurn {
                    increase_percent,
                    remaining_turns,
                } if *remaining_turns > 0 => {
                    *remaining_turns -= 1;
                    ticks
                        .amplify_per_turn
                        .push((effect.skill_id, effect.source, *increase_percent));
                }
                EffectKind::PeriodicApply {
                    apply_kind,
                    delay_turns,
                    countdown,
                    effect_duration,
                    random_target,
                } => {
                    if *countdown <= 1 {
                        *countdown = (*delay_turns).max(1);
                        ticks.periodic_applies.push((
                            effect.skill_id,
                            effect.source,
                            *apply_kind,
                            *effect_duration,
                            *random_target,
                        ));
                    } else {
                        *countdown -= 1;
                    }
                }
                EffectKind::DamageWhenStunned {
                    damage_percent,
                    source_attack,
                } => {
                    ticks
                        .stunned_damages
                        .push(*source_attack * (*damage_percent / 100.));
                }
                EffectKind::PeriodicChanceSelfHeal {
                    heal_percent,
                    chance,
                    delay_turns,
                    countdown,
                } => {
                    if *countdown <= 1 {
                        *countdown = (*delay_turns).max(1);
                        ticks.chance_self_heals.push((*heal_percent, *chance));
                    } else {
                        *countdown -= 1;
                    }
                }
                EffectKind::PeriodicTaunt { chance, duration } => {
                    ticks
                        .periodic_taunts
                        .push((effect.skill_id, *chance, *duration));
                }
                EffectKind::PeriodicPurify { chance } => {
                    ticks.periodic_purifies.push(*chance);
                }
                EffectKind::PeriodicHealWeakest {
                    chance,
                    heal_percent,
                } => {
                    ticks.periodic_heal_weakest.push((*chance, *heal_percent));
                }
                _ => {}
            }
        }
        ticks
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    #[test]
    fn finite_effects_tick_only_on_source_faction_and_permanent_effects_persist() {
        let mut effects = Effects::default();
        effects.apply("shield", Source::bird(0), 2, EffectKind::Protection(55.));
        effects.apply("passive", Source::bird(0), -1, EffectKind::AttackBonus(10.));
        effects.advance_source_turn(Side::Pigs);
        assert_eq!(effects.protection(), 55.);
        effects.advance_source_turn(Side::Birds);
        assert_eq!(effects.protection(), 55.);
        effects.advance_source_turn(Side::Birds);
        assert_eq!(effects.protection(), 0.);
        assert_eq!(effects.attack_percent(), 110.);
    }
    #[test]
    fn recast_refreshes_same_effect_without_overwriting_other_sources() {
        let mut effects = Effects::default();
        effects.apply("buff", Source::bird(0), 3, EffectKind::AttackBonus(25.));
        effects.advance_source_turn(Side::Birds);
        effects.apply("buff", Source::bird(0), 3, EffectKind::AttackBonus(25.));
        effects.apply("other", Source::bird(1), 1, EffectKind::AttackBonus(15.));
        assert_eq!(effects.attack_percent(), 140.);
        effects.advance_source_turn(Side::Birds);
        assert_eq!(effects.attack_percent(), 125.);
        assert_eq!(effects.entries().len(), 1);
        assert_eq!(effects.entries()[0].turns, 2);
    }
    #[test]
    fn cleanse_and_purge_remove_opposite_categories_without_changing_the_other() {
        let mut effects = Effects::default();
        effects.apply("shield", Source::bird(0), 2, EffectKind::Protection(55.));
        effects.apply("poison", Source::pig(0), 3, EffectKind::Poison(30));
        let mut purged = effects.clone();
        purged.purge();
        assert_eq!(purged.protection(), 0.);
        assert_eq!(purged.poison_damage(), 30);
        effects.cleanse();
        assert_eq!(effects.protection(), 55.);
        assert!(!effects.is_poisoned());
    }
}
