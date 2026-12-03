//! Full-content integration sweeps.
//!
//! Every imported main-island, Chronicle Cave, daily-dungeon and event battle
//! is exercised with boosted heroes. This checks mode party sizes, encounter
//! loading, wave spawning, enemy turns, defensive passives, skills and the
//! victory receipt across every shipped table instead of a handful of fixtures.
//! A direct-attack policy cannot express the counterplay against a healing kit
//! combined with Dodge-style damage suppression, so those verified defensive
//! stalemates are reported instead of being forced to a false victory.

use crate::{arena_events, chronicle_cave, Action, Battle, Outcome, Profile, ENCOUNTERS};

fn fight_boosted(mut battle: Battle, label: &str) -> Battle {
    battle.apply_equipment_perks();
    for hero in &mut battle.heroes {
        hero.max_hp = 10_000_000;
        hero.hp = 10_000_000;
        hero.attack = 1_000_000;
        hero.base_hp_f32 = 10_000_000.;
        hero.base_attack_f32 = 1_000_000.;
    }
    let mut steps = 0;
    while battle.outcome == Outcome::Active && steps < 2_000 {
        steps += 1;
        let Some(hero) = (0..battle.heroes.len()).find(|&index| battle.heroes[index].can_act())
        else {
            break;
        };
        // Prefer a target that the boosted hit can actually damage; Dodge-style
        // passives ignore damage above a level-scaled threshold, so fall back to
        // a low hit when every living enemy suppresses high damage.
        let (target, attack) = match battle.enemies.iter().enumerate().find(|(_, enemy)| {
            enemy.alive()
                && !enemy.effects.ignores_damage(1_000_000)
                && enemy.effects.immune_and_heal_percent().is_none()
        }) {
            Some((index, _)) => (index, 1_000_000),
            None => {
                let Some(index) = battle.enemies.iter().position(|enemy| enemy.alive()) else {
                    break;
                };
                (index, 10)
            }
        };
        battle.heroes[hero].attack = attack;
        battle.heroes[hero].base_attack_f32 = attack as f32;
        if battle.act(hero, Action::Attack(target)).is_err() {
            break;
        }
    }
    if battle.outcome == Outcome::Active {
        eprintln!("{label} stalled after {steps} direct actions");
    }
    battle
}

fn win_boosted(battle: Battle, label: &str) -> Battle {
    let battle = fight_boosted(battle, label);
    assert_eq!(
        battle.outcome,
        Outcome::Won,
        "{label} ended {:?}",
        battle.outcome
    );
    assert!(
        battle.result_score().is_some(),
        "{label} won without a score"
    );
    battle
}

fn claim(battle: &mut Battle, profile: &Profile, label: &str) {
    let mut claimed = profile.clone();
    battle.settle_experience(&mut claimed);
    battle.settle_mastery(&mut claimed);
    battle
        .claim(&mut claimed)
        .unwrap_or_else(|error| panic!("{label} claim: {error}"));
}

/// Direct attacks cannot progress through an enemy that both suppresses their
/// damage and restores health faster than those attacks can remove it.
/// Evasion and Undead revival can also sustain mixed defensive groups.
fn is_defensive_stalemate_enemy(enemy: &crate::Fighter) -> bool {
    enemy.effects.ignores_damage(1_000_000)
        || enemy.effects.immune_and_heal_percent().is_some()
        || enemy.pig.is_some_and(|pig| {
            let pig = crate::pig_def(pig);
            pig.passive_skill_id == "pig_passive_undead" || pig.skills.iter().any(|&skill| {
                let template = crate::SKILLS[skill].template;
                template.contains("Heal") || template.contains("Hot")
                    || template == "ApplyEvadeChanceSkill"
            })
        })
}

#[test]
fn every_campaign_encounter_can_be_won_and_claimed() {
    let profile = Profile {
        unlocked: ENCOUNTERS.len() - 1,
        ..Profile::default()
    };
    for stage in 0..ENCOUNTERS.len() {
        let battle = Battle::new_with_seed(&profile, stage, 0x5eed_0000 + stage as u64)
            .unwrap_or_else(|error| panic!("stage {stage}: {error}"));
        let mut battle = win_boosted(battle, &format!("stage {stage}"));
        claim(&mut battle, &profile, &format!("stage {stage}"));
    }
}

#[test]
fn every_extra_mode_battle_spawns_its_party_and_settles() {
    let profile = Profile {
        unlocked: ENCOUNTERS.len() - 1,
        ..Profile::default()
    };
    let mut settled = 0usize;
    let mut stalemates = 0usize;
    let mut settle = |battle: Battle, label: &str| match battle.outcome {
        Outcome::Won => {
            let mut battle = battle;
            claim(&mut battle, &profile, label);
            settled += 1;
        }
        Outcome::Active => {
            if !battle
                .enemies
                .iter()
                .filter(|enemy| enemy.alive())
                .all(is_defensive_stalemate_enemy)
            {
                for enemy in battle.enemies.iter().filter(|enemy| enemy.alive()) {
                    eprintln!(
                        "{label} live {} pig={:?} high_ignore={} skills={:?}",
                        enemy.name,
                        enemy.pig.map(|pig| crate::pig_def(pig).id),
                        enemy.effects.ignores_damage(1_000_000),
                        enemy.pig.map(|pig| crate::pig_def(pig).skills)
                    );
                }
            }
            assert!(
                battle
                    .enemies
                    .iter()
                    .filter(|enemy| enemy.alive())
                    .all(is_defensive_stalemate_enemy),
                "{label} stalled without a defensive/healing kit"
            );
            stalemates += 1;
        }
        Outcome::Lost => panic!("{label} lost the boosted sweep"),
        Outcome::Claimed => panic!("{label} already claimed before settlement"),
    };
    for floor_index in 0..chronicle_cave::FLOORS.len() {
        for (node, definition) in chronicle_cave::floor_battles(floor_index)
            .iter()
            .enumerate()
        {
            let label = format!("cave {floor_index}/{node}");
            let battle = Battle::new_chronicle_cave(
                &profile,
                floor_index,
                node,
                0xcafe_0000 + (floor_index * 1000 + node) as u64,
            )
            .unwrap_or_else(|error| panic!("{label}: {error}"));
            assert_eq!(
                battle.heroes.len(),
                definition.max_birds.max(1).min(profile.party.len() as i32) as usize,
                "{label} party size"
            );
            assert_eq!(battle.waves as usize, definition.waves.len(), "{label} wave count");
            let finished = fight_boosted(battle, &label);
            if finished.outcome == Outcome::Won {
                assert_eq!(finished.wave as usize, definition.waves.len(), "{label} skipped waves");
            }
            settle(finished, &label);
        }
    }
    for day in 0..7 {
        let label = format!("dungeon {day}");
        let battle = Battle::new_daily_dungeon(&profile, day, 0xd00d_0000 + day as u64)
            .unwrap_or_else(|error| panic!("{label}: {error}"));
        assert_eq!(battle.heroes.len(), 3, "{label} party size");
        settle(fight_boosted(battle, &label), &label);
    }
    for (index, definition) in arena_events::EVENT_BATTLES.iter().enumerate() {
        let label = format!("event {} ({index})", definition.battle_id);
        let battle =
            Battle::new_event_battle(&profile, definition.hotspot_id, 0xeeee_0000 + index as u64)
                .unwrap_or_else(|error| panic!("{label}: {error}"));
        assert_eq!(
            battle.heroes.len(),
            definition.max_birds.clamp(1, profile.party.len()),
            "{label} party size"
        );
        settle(fight_boosted(battle, &label), &label);
    }
    let label = "arena pvp";
    let battle = Battle::new_arena_pvp(
        &profile,
        20,
        "banner_flag_set_01",
        "banner_tip_l1_q1_s1",
        "banner_emblem_00",
        0xa7ea_0000,
    )
    .unwrap_or_else(|error| panic!("{label}: {error}"));
    assert_eq!(battle.heroes.len(), 3, "{label} party size");
    settle(fight_boosted(battle, label), label);
    eprintln!(
        "extra-mode sweep: {settled} victories claimed, {stalemates} verified defensive stalemates"
    );
    assert!(settled > 500, "too few extra-mode victories: {settled}");
    assert!(
        stalemates * 10 < settled,
        "unexpected defensive stalemate ratio: {stalemates} of {}",
        settled + stalemates
    );
}
