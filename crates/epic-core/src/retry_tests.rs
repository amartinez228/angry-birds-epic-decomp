use crate::{arena_events, chronicle_cave, Action, Battle, Outcome, Profile};

fn check_retry(mut previous: Battle, expected: Battle, profile: &Profile, seed: u64) {
    previous.heroes[0].hp = 1;
    previous.heroes[0].acted = true;
    previous.enemies[0].hp = 1;
    previous.wave = previous.waves;
    previous.round = 12;
    previous.rage = 100;
    previous.outcome = Outcome::Lost;
    let saved = profile.encode();
    let actual = previous.retry(profile, seed).unwrap();
    assert_eq!(actual.stage, expected.stage);
    assert_eq!(actual.cave, expected.cave);
    assert_eq!(actual.dungeon, expected.dungeon);
    assert_eq!(actual.event_hotspot, expected.event_hotspot);
    assert_eq!(actual.arena, expected.arena);
    assert_eq!(actual.waves, expected.waves);
    assert_eq!((actual.wave, actual.round, actual.rage), (1, 1, 0));
    assert_eq!(actual.outcome, Outcome::Active);
    assert_eq!(actual.heroes.len(), expected.heroes.len());
    let stats = |fighters: &[crate::Fighter]| {
        fighters.iter().map(|f| (f.bird, f.pig, f.hat, f.level, f.hp, f.max_hp, f.attack))
            .collect::<Vec<_>>()
    };
    assert_eq!(stats(&actual.heroes), stats(&expected.heroes));
    assert_eq!(stats(&actual.enemies), stats(&expected.enemies));
    assert_eq!(profile.encode(), saved);
    assert_eq!(previous.outcome, Outcome::Lost);
    assert_eq!(previous.heroes[0].hp, 1);
    // A restarted encounter accepts actions through the normal entry point.
    let mut playing = actual;
    playing.act(0, Action::Attack(0)).unwrap();
}

#[test]
fn campaign_retry_rebuilds_its_selected_stage() {
    let profile = Profile { unlocked: 166, ..Profile::default() };
    let seed = 123;
    check_retry(
        Battle::new_with_seed(&profile, 3, 7).unwrap(),
        Battle::new_with_seed(&profile, 3, seed).unwrap(),
        &profile, seed,
    );
}

#[test]
fn every_selectable_extra_mode_retries_its_own_encounter() {
    let profile = Profile::default();
    for floor in 0..chronicle_cave::FLOORS.len() {
        for node in 0..chronicle_cave::floor_battles(floor).len() {
            let seed = (floor * 1000 + node) as u64 + 123;
            check_retry(
                Battle::new_chronicle_cave(&profile, floor, node, 7).unwrap(),
                Battle::new_chronicle_cave(&profile, floor, node, seed).unwrap(),
                &profile, seed,
            );
        }
    }
    for day in 0..7 {
        check_retry(
            Battle::new_daily_dungeon(&profile, day, 7).unwrap(),
            Battle::new_daily_dungeon(&profile, day, 123).unwrap(),
            &profile, 123,
        );
    }
    for definition in arena_events::EVENT_BATTLES {
        check_retry(
            Battle::new_event_battle(&profile, definition.hotspot_id, 7).unwrap(),
            Battle::new_event_battle(&profile, definition.hotspot_id, 123).unwrap(),
            &profile, 123,
        );
    }
}

#[test]
fn arena_retry_preserves_the_captured_banner_and_opponent_level() {
    let profile = Profile::default();
    for offset in 0..3 {
        let item = |kind| arena_events::BANNER_ITEMS.iter()
            .filter(|item| item.item_type == kind).nth(offset).unwrap().id;
        let (flag, frame, emblem) = (item(17), item(16), item(18));
        let mut previous = Battle::new_arena_pvp(&profile, 21, flag, frame, emblem, 7).unwrap();
        previous.enemies[0].level = 1;
        let expected = Battle::new_arena_pvp(&profile, 21, flag, frame, emblem, 123).unwrap();
        check_retry(previous, expected, &profile, 123);
    }
}
