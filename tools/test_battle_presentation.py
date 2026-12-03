"""Verify extra-mode presentation bindings against original tables and embedded assets."""
import hashlib
import json
import re
import struct
import unittest
from collections import Counter

from recover_content import ROOT, load_tables
from recover_crafting import parse_pb
import recover_chronicle_cave
import recover_arena_events
import recover_schedules


class BattlePresentationTests(unittest.TestCase):
    def test_recovered_mode_tables_are_reproducible(self):
        for module, filename in [
            (recover_chronicle_cave, "chronicle_cave_generated.rs"),
            (recover_arena_events, "arena_events_generated.rs"),
            (recover_schedules, "schedules_generated.rs"),
        ]:
            self.assertEqual(module.generate(), (ROOT / "crates/epic-core/src" / filename).read_text(encoding="utf-8"))

    def test_all_authored_extra_mode_music_is_embedded_with_original_pcm(self):
        tables, _ = load_tables()
        battles = {parse_pb(row)[1][0].decode(): parse_pb(row) for row in tables["BattleBalancingData"]}
        cave = [parse_pb(row) for row in tables["ChronicleCaveBattleBalancingData"]]
        self.assertEqual(Counter(row.get(11, [b""])[0].decode() for row in cave),
                         {"music_battle_03": 520, "": 4})
        generated = (ROOT / "crates/epic-core/src/arena_events_generated.rs").read_text(encoding="utf-8")
        event_ids = re.findall(r'EventBattleDefinition \{ hotspot_id: "[^"]+", battle_id: "([^"]+)"', generated)
        self.assertEqual(len(event_ids), 229)
        wanted = {battles[bid][11][0].decode() for bid in event_ids} | {"music_battle_03"}
        audio = json.loads((ROOT / "content/audio.json").read_text(encoding="utf-8"))
        sounds = {sound["id"]: sound for sound in audio["sounds"]}
        clips = {clip["sha256"]: clip for clip in audio["clips"]}
        runtime = json.loads((ROOT / "content/music-runtime.json").read_text(encoding="utf-8"))
        self.assertEqual(runtime["source_sha256"], hashlib.sha256((ROOT / "content/audio.json").read_bytes()).hexdigest())
        packed = {sound["id"]: sound for sound in runtime["sounds"]}
        self.assertTrue(wanted <= packed.keys())
        source = (ROOT / "crates/epic-client/src/music_generated.rs").read_text(encoding="utf-8")
        for identifier in wanted:
            original = sounds[identifier]
            self.assertTrue(original["primary_music"])
            self.assertFalse(original["muted"])
            self.assertEqual(original["volume"], 1.0)
            self.assertEqual(packed[identifier]["looping"], original["looping"])
            self.assertEqual(packed[identifier]["tracks"], original["asset_names"])
            self.assertIn('id: ' + json.dumps(identifier), source)
            for digest in original["clips"]:
                clip = clips[digest]
                data = (ROOT / clip["wav"]).read_bytes()
                self.assertIn(clip["wav"], source)
                self.assertEqual(data[:4], b"RIFF")
                self.assertEqual(data[8:12], b"WAVE")
                # Decoded files have a canonical PCM header; hash actual sample data.
                self.assertEqual(data[36:40], b"data")
                size = struct.unpack_from("<I", data, 40)[0]
                self.assertEqual(size, len(data) - 44)
                self.assertEqual(hashlib.sha256(data[44:]).hexdigest(), clip["pcm_sha256"])

    def test_weekly_dungeon_background_ids_record_unresolved_scene_gap(self):
        text = (ROOT / "crates/epic-core/src/schedules_generated.rs").read_text(encoding="utf-8")
        bindings = re.findall(r'DailyDungeon \{[^\n]*background_asset_id: "([^"]+)", music_id: "([^"]+)"', text)
        self.assertEqual(len(bindings), 7)
        self.assertEqual({music for _, music in bindings}, {"Music_Combat_Special"})
        scenes = json.loads((ROOT / "content/scenery.json").read_text(encoding="utf-8"))
        # None of the seven resource IDs resolves directly; retain this explicit
        # gap until original scene assets/alias evidence are available.
        self.assertFalse({scene for scene, _ in bindings} & {row["id"] for row in scenes["scenes"]})


if __name__ == "__main__":
    unittest.main()
