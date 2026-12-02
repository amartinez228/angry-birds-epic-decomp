"""Pin recovered rage service ordering and balancing to the supplied native build."""
import json
import unittest

from recover_content import ROOT
from recover_rage import recover


class RageRecoveryTests(unittest.TestCase):
    def test_native_rage_report_is_reproducible_and_uses_original_constants(self):
        report = recover()
        self.assertEqual(report, json.loads((ROOT / "content/rage.json").read_text(encoding="utf-8")))
        constants = report["constants"]
        self.assertEqual(constants["RageMeterIncreasePerHitInPercent"]["value"], 10.)
        self.assertEqual(constants["RageMeterIncreasePerHiAfterFirstAOEInPercent"]["value"], 1.)
        self.assertEqual(constants["RageMeterIncreasePerPassiveEffectInPercent"]["value"], 3.)
        self.assertEqual(constants["RageMeterFullOnTotalHealthLostFactor"]["float32_hex"], "6666263f")
        self.assertEqual(report["initial_health_field"]["name"], "m_SumOfInitalHealth")
        self.assertEqual(report["initial_health_field"]["offset"], 48)


if __name__ == "__main__":
    unittest.main()
