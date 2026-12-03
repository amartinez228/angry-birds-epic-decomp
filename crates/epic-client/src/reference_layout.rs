//! Recovered native menu anchors for the World Map (level6) and Camp (level7).
//!
//! `content/reference-layouts.json` stores saved Unity local transforms in a
//! 1280x720 design space with the origin at the screen centre and +y up. The
//! menu nodes give real relative placement, but pivots, widget sizes, anchoring,
//! animations and runtime script updates are not decoded, so this module maps
//! the anchors onto the 1100x720 canvas and leaves a deliberate margin where a
//! native widget would hang past the edge.
//!
//! Values are parent-chain world anchors, matching the sums recorded by
//! `tools/recover_reference_layouts.py`: for example camp `Button_Arena` is
//! local (125, -12) under an animation rooted at (-570, -290), so its world
//! anchor is (-445, -302).

use macroquad::prelude::{vec2, Rect, Vec2};

pub const DESIGN_WIDTH: f32 = 1280.;
pub const DESIGN_HEIGHT: f32 = 720.;
pub const CANVAS_WIDTH: f32 = 1100.;
pub const CANVAS_HEIGHT: f32 = 720.;
pub const EDGE_MARGIN: f32 = 12.;
/// Title, tabs and wallet occupy the top of every non-battle screen.
pub const HEADER_BOTTOM: f32 = 190.;

/// Convert a recovered native anchor into canvas coordinates (top-left origin).
pub fn native_anchor(native: (f32, f32)) -> Vec2 {
    let (x, y) = native;
    vec2(
        (x + DESIGN_WIDTH / 2.) * (CANVAS_WIDTH / DESIGN_WIDTH),
        DESIGN_HEIGHT / 2. - y,
    )
}

/// Centre a widget on a recovered anchor, clamping it onto the canvas and below
/// the global header.
pub fn anchor_rect(native: (f32, f32), size: (f32, f32)) -> Rect {
    let point = native_anchor(native);
    let x = (point.x - size.0 / 2.).clamp(EDGE_MARGIN, CANVAS_WIDTH - EDGE_MARGIN - size.0);
    let y = (point.y - size.1 / 2.).clamp(HEADER_BOTTOM, CANVAS_HEIGHT - EDGE_MARGIN - size.1);
    Rect::new(x, y, size.0, size.1)
}

/// Compact consumable row anchored to the native `3_ConsumableButton`. The row
/// is right-aligned, clamped below the top edge and clear of the progress track
/// and the right-hand enemy column used by the adapted battle stage.
pub fn consumable_rects(count: usize) -> Vec<Rect> {
    let anchor = native_anchor(battle::CONSUMABLE_BUTTON);
    let size = vec2(120., 36.);
    let right = (anchor.x + size.x / 2.).min(CANVAS_WIDTH - EDGE_MARGIN);
    let y = (anchor.y - size.y / 2. - 7.).clamp(EDGE_MARGIN, CANVAS_HEIGHT - EDGE_MARGIN - size.y);
    (0..count)
        .map(|index| {
            Rect::new(
                (right - size.x - index as f32 * (size.x + 10.)).max(EDGE_MARGIN),
                y,
                size.x,
                size.y,
            )
        })
        .collect()
}

/// Native menu anchors, world-space in the 1280x720 centred design space.
pub mod world_map {
    /// `1_CampButton`
    pub const CAMP_BUTTON: (f32, f32) = (570., -292.);
    /// `2_ChronicleCaveButton`
    pub const CHRONICLE_CAVE_BUTTON: (f32, f32) = (450., -304.);
    /// `3_ArenaButton`
    pub const ARENA_BUTTON: (f32, f32) = (582., -172.);
    /// `12_EventList`
    pub const EVENT_LIST: (f32, f32) = (580., 220.);
}

pub mod camp {
    /// `Button_WorldMap`, world-space under the `1_BackButton` animation root.
    pub const WORLD_MAP_BUTTON: (f32, f32) = (-570., -290.);
    /// `Button_Arena`, world-space under the world-map button animation.
    pub const ARENA_BUTTON: (f32, f32) = (-445., -302.);
}

pub mod battle {
    // Recovered anchors are evidence for the remaining battle-menu parity pass;
    // only the consumable anchor is wired into the HUD so far.
    #![allow(dead_code)]
    /// `1_Pause`
    pub const PAUSE_BUTTON: (f32, f32) = (-585., 305.);
    /// `2_BattleProgress`
    pub const BATTLE_PROGRESS: (f32, f32) = (0., 310.);
    /// `1_Header`
    pub const HEADER: (f32, f32) = (0., 280.);
    /// `5_RageOMeter`
    pub const RAGE_METER: (f32, f32) = (0., -294.);
    /// `3_ConsumableButton`
    pub const CONSUMABLE_BUTTON: (f32, f32) = (585., 305.);
    /// `10_Autobattle`
    pub const AUTO_BATTLE_BUTTON: (f32, f32) = (585., -305.);
    /// `6_ReviveBirdsButton`
    pub const REVIVE_BIRDS_BUTTON: (f32, f32) = (0., 0.);
    /// `8_EnvironmentalEffect`
    pub const ENVIRONMENTAL_EFFECT: (f32, f32) = (-627., 202.);
}

#[cfg(test)]
mod tests {
    use super::*;

    fn close(a: f32, b: f32) -> bool {
        (a - b).abs() < 0.01
    }

    #[test]
    fn native_design_space_maps_onto_the_canvas() {
        let centre = native_anchor((0., 0.));
        assert!(close(centre.x, CANVAS_WIDTH / 2.));
        assert!(close(centre.y, CANVAS_HEIGHT / 2.));
        let camp = native_anchor(world_map::CAMP_BUTTON);
        assert!(close(camp.x, 1039.84));
        assert!(close(camp.y, 652.));
        let back = native_anchor(camp::WORLD_MAP_BUTTON);
        assert!(close(back.x, 60.16));
        assert!(close(back.y, 650.));
        let arena = native_anchor(camp::ARENA_BUTTON);
        assert!(close(arena.x, 167.58));
        assert!(close(arena.y, 662.));
    }

    #[test]
    fn battle_anchors_match_the_recovered_level10_layout() {
        let progress = native_anchor(battle::BATTLE_PROGRESS);
        assert!(close(progress.x, 550.) && close(progress.y, 50.));
        let rage = native_anchor(battle::RAGE_METER);
        assert!(close(rage.x, 550.) && close(rage.y, 654.));
        let consumable = native_anchor(battle::CONSUMABLE_BUTTON);
        assert!(close(consumable.x, 1052.73) && close(consumable.y, 55.));
        let pause = native_anchor(battle::PAUSE_BUTTON);
        assert!(close(pause.x, 47.27) && close(pause.y, 55.));
        let environment = native_anchor(battle::ENVIRONMENTAL_EFFECT);
        assert!(close(environment.x, 11.17) && close(environment.y, 158.));
        let autobattle = native_anchor(battle::AUTO_BATTLE_BUTTON);
        assert!(close(autobattle.x, 1052.73) && close(autobattle.y, 665.));
    }

    #[test]
    fn battle_consumable_row_stays_clear_of_hud_and_enemy_columns() {
        let rects = consumable_rects(3);
        assert_eq!(rects.len(), 3);
        let overlaps = |a: Rect, b: Rect| {
            a.x < b.x + b.w && b.x < a.x + a.w && a.y < b.y + b.h && b.y < a.y + a.h
        };
        // Worst-case authored progress span and the top-right enemy head.
        let progress = Rect::new(467.5, 33.5, 165., 33.);
        let pause = Rect::new(4., 4., 102., 102.);
        let enemy = Rect::new(855., 68., 180., 200.);
        for rect in &rects {
            assert!(rect.x >= EDGE_MARGIN);
            assert!(rect.y >= EDGE_MARGIN);
            assert!(rect.x + rect.w <= CANVAS_WIDTH - EDGE_MARGIN + 0.001);
            assert!(rect.y + rect.h <= CANVAS_HEIGHT - EDGE_MARGIN + 0.001);
            assert!(!overlaps(*rect, progress));
            assert!(!overlaps(*rect, pause));
            assert!(!overlaps(*rect, enemy));
        }
        assert!(rects[0].x > rects[1].x && rects[1].x > rects[2].x);
    }

    #[test]
    fn right_rail_widgets_stay_inside_the_canvas_and_below_the_header() {
        let arena = anchor_rect(world_map::ARENA_BUTTON, (160., 42.));
        let events = anchor_rect(world_map::EVENT_LIST, (160., 42.));
        for rect in [arena, events] {
            assert!(rect.x >= EDGE_MARGIN);
            assert!(rect.y >= HEADER_BOTTOM);
            assert!(rect.x + rect.w <= CANVAS_WIDTH - EDGE_MARGIN + 0.001);
            assert!(rect.y + rect.h <= CANVAS_HEIGHT - EDGE_MARGIN + 0.001);
        }
        // The native arena sits below the event list on the right rail.
        assert!(arena.y > events.y);
    }

    #[test]
    fn camp_navigation_preserves_the_native_left_to_right_order() {
        let back = native_anchor(camp::WORLD_MAP_BUTTON);
        let arena = native_anchor(camp::ARENA_BUTTON);
        assert!(arena.x > back.x);
        assert!(arena.y > back.y); // native y = -302 is 12 px below -290.
    }
}
