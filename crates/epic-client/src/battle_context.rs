use epic_core::{arena_events, chronicle_cave, schedules, Battle, ENCOUNTERS, STAGE_NAMES};

/// Shared by the battle header and pause dialog so extra modes retain their identity.
pub fn title(battle: &Battle) -> String {
    if let Some((floor, node)) = battle.cave {
        format!("Cave {}-{}", floor + 1, node + 1)
    } else if let Some(day) = battle.dungeon {
        format!(
            "{} Dungeon",
            schedules::dungeon_for_weekday(day).weekday.to_uppercase()
        )
    } else if battle.arena {
        "Arena PvP".into()
    } else if let Some(hotspot) = battle.event_hotspot {
        arena_events::event_battle(hotspot)
            .map_or("Event Battle", |definition| definition.battle_id)
            .into()
    } else {
        STAGE_NAMES[battle.stage].into()
    }
}

/// Authored combat music; Arena retains its existing fallback pending native routing evidence.
pub fn music_id(battle: &Battle) -> &'static str {
    let authored = if let Some((floor, node)) = battle.cave {
        chronicle_cave::floor_battles(floor)
            .get(node)
            .map(|definition| definition.music_id)
    } else if let Some(day) = battle.dungeon {
        Some(schedules::dungeon_for_weekday(day).music_id)
    } else if let Some(hotspot) = battle.event_hotspot {
        arena_events::event_battle(hotspot).map(|definition| definition.music_id)
    } else {
        None
    };
    authored
        .filter(|id| !id.is_empty())
        .unwrap_or(ENCOUNTERS[battle.stage].music_id)
}

#[cfg(test)]
mod tests {
    use super::*;
    use epic_core::Profile;

    #[test]
    fn campaign_titles_follow_the_selected_stage() {
        let profile = Profile {
            unlocked: STAGE_NAMES.len() - 1,
            ..Profile::default()
        };
        for (stage, expected) in STAGE_NAMES.iter().enumerate() {
            let battle = Battle::new_with_seed(&profile, stage, 7).unwrap();
            assert_eq!(title(&battle), *expected);
            assert_eq!(music_id(&battle), ENCOUNTERS[stage].music_id);
        }
    }

    #[test]
    fn cave_titles_retain_floor_and_encounter_indices() {
        let profile = Profile::default();
        for floor in 0..chronicle_cave::FLOORS.len() {
            for node in 0..chronicle_cave::floor_battles(floor).len() {
                let battle = Battle::new_chronicle_cave(&profile, floor, node, 7).unwrap();
                assert_eq!(title(&battle), format!("Cave {}-{}", floor + 1, node + 1));
                assert_ne!(title(&battle), STAGE_NAMES[0]);
                assert_eq!(music_id(&battle), "music_battle_03");
            }
        }
    }

    #[test]
    fn dungeon_titles_retain_the_selected_weekday() {
        let profile = Profile::default();
        let weekdays = [
            "MONDAY",
            "TUESDAY",
            "WEDNESDAY",
            "THURSDAY",
            "FRIDAY",
            "SATURDAY",
            "SUNDAY",
        ];
        for (day, weekday) in weekdays.iter().enumerate() {
            let battle = Battle::new_daily_dungeon(&profile, day, 7).unwrap();
            assert_eq!(title(&battle), format!("{weekday} Dungeon"));
            assert_eq!(music_id(&battle), "Music_Combat_Special");
        }
    }

    #[test]
    fn event_titles_resolve_the_selected_hotspot() {
        let profile = Profile::default();
        for definition in arena_events::EVENT_BATTLES {
            let battle = Battle::new_event_battle(&profile, definition.hotspot_id, 7).unwrap();
            assert_eq!(title(&battle), definition.battle_id);
            assert!(!definition.music_id.is_empty());
            assert_eq!(music_id(&battle), definition.music_id);
        }
    }

    #[test]
    fn arena_title_does_not_use_the_campaign_stage() {
        let profile = Profile::default();
        let item = |kind| {
            arena_events::BANNER_ITEMS
                .iter()
                .find(|item| item.item_type == kind)
                .unwrap()
                .id
        };
        let battle = Battle::new_arena_pvp(&profile, 21, item(17), item(16), item(18), 7).unwrap();
        assert_eq!(title(&battle), "Arena PvP");
        assert_eq!(music_id(&battle), ENCOUNTERS[battle.stage].music_id);
    }
}
