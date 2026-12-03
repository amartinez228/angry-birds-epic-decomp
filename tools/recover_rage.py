"""Recover native rage constants and service ordering without changing combat.

The remaining action-based grant policy cannot directly substitute the full
native float/hit-based model. Preserve the evidence and explicit integration boundaries.
"""
import argparse
import hashlib
import json
import struct

from native_field_layout import layouts
from recover_content import ROOT, load_tables, one


CONSTANTS = [
    "RageMeterIncreasePerHitInPercent",
    "RageMeterIncreasePerHiAfterFirstAOEInPercent",
    "RageMeterIncreasePerPassiveEffectInPercent",
    "RageMeterFullOnTotalHealthLostFactor",
]


def recover():
    native = (ROOT / "analysis/libil2cpp-x86.so").read_bytes()
    metadata = (ROOT / "analysis/global-metadata.dat").read_bytes()
    linked = json.loads((ROOT / "analysis/native-methods.json").read_text(encoding="utf-8"))
    for key, data in [("native_sha256", native), ("metadata_sha256", metadata)]:
        if hashlib.sha256(data).hexdigest() != linked[key]:
            raise ValueError("Native registration does not match supplied source bytes")
    phoff = struct.unpack_from("<I", native, 28)[0]
    phsize, phcount = struct.unpack_from("<HH", native, 42)
    segments = [struct.unpack_from("<8I", native, phoff + i * phsize) for i in range(phcount)]

    def offset(address, size):
        for kind, start, virtual, _, length, *_ in segments:
            if kind == 1 and virtual <= address and address + size <= virtual + length:
                return start + address - virtual
        raise ValueError("Instruction lies outside a file-backed ELF segment")

    methods = []
    by_index = {row["metadata_index"]: row for row in linked["methods"] if not row.get("analysis_id")}
    for index in [39971, 39972, 39973, 40979, 40980, 40981, 40965, 34817, 34818, 36525]:
        row = by_index[index]
        filename = f"{index}.asm"
        text = (ROOT / "analysis/native" / filename).read_text(encoding="utf-8")
        methods.append(dict(metadata_index=index, **{k: row[k] for k in ["class", "method", "address"]},
                            disassembly=filename, sha256=hashlib.sha256(text.encode()).hexdigest()))

    # Relative calls are checked against actual ELF instructions, independently
    # of the human-readable disassembly annotations.
    calls = []
    for address, method_index in [
        (0x509071, 40981), (0x509E7F, 40979), (0x50C2BA, 40979),
        (0x50C3A3, 39971), (0x50C3EE, 39972), (0x509F8B, 39973),
        (0x509FD8, 40978), (0x509FF8, 40978), (0x50C421, 40978),
        (0x50C512, 34818), (0x50C58B, 34817),
        (0x50A0EB, 34818), (0x50A164, 34817),
        (0x50C56F, 19584), (0x50A148, 19584),
        (0xEB93B8, 40980), (0xEB9442, 40965),
    ]:
        at = offset(address, 5)
        target = address + 5 + struct.unpack_from("<i", native, at + 1)[0]
        if native[at] != 0xE8 or target != by_index[method_index]["address"]:
            raise ValueError(f"Unexpected native rage call at {address:#x}")
        calls.append(dict(address=address, method_index=method_index, target=target))

    instructions = []
    for address, encoded in [
        (0x509F9F, "f30f5ec8"),       # damage / initial total health
        (0x509FA3, "f30f594c2438"),   # multiply by balancing factor
        (0x509FA9, "f30f598bd4039bff"),  # then multiply by 100
        (0x509FCC, "c74424080d000000"),  # receive: trigger13 first
        (0x509FF0, "c744240819000000"),  # receive: trigger25 second
        (0x50C415, "c74424080d000000"),  # attack: trigger13
        (0x50C365, "84d2744b"),       # first-AOE boolean chooses getter
        (0x50C560, "c74424080000c842"),  # attack: float upper cap100
        (0x50A139, "c74424080000c842"),  # receive: float upper cap100
        (0xEB9396, "0fb6b788000000"),  # shared attack reads firstTarget
    ]:
        expected = bytes.fromhex(encoded)
        at = offset(address, len(expected))
        if native[at:at + len(expected)] != expected:
            raise ValueError(f"Unexpected native rage instruction at {address:#x}")
        instructions.append(dict(address=address, bytes=encoded))

    tables, _ = load_tables()
    values = {}
    for name in CONSTANTS:
        rows = [row for row in tables["GameConstantsBalancingData"] if one(row, 1) == name.encode()]
        if len(rows) != 1:
            raise ValueError(f"Missing or ambiguous rage constant: {name}")
        payload = one(rows[0], 3)
        values[name] = dict(value=struct.unpack("<f", payload)[0], float32_hex=payload.hex())
    declared = layouts([34776])["layouts"][0]["fields"]
    field = next(f for f in declared if f["offset"] == 0x30)
    if field["name"] != "m_SumOfInitalHealth":
        raise ValueError("Receive-damage denominator field does not match native layout")
    storage = [f for f in declared if f["name"] in ["m_CurrentRage", "m_CurrentPvPEnemyRage"]]
    if [(f["offset"], f["type_kind"]) for f in storage] != [(0xE8, 12), (0xEC, 12)]:
        raise ValueError("Native faction rage must have two float32 storage fields")
    first_target = next(f for f in layouts([36525])["layouts"][0]["fields"] if f["offset"] == 0x88)
    if first_target["name"] != "<firstTarget>__0" or first_target["type_kind"] != 2:
        raise ValueError("Shared attack rage flag does not match native bool layout")
    constant_address = linked["global_offset_table"] - 0x64FC2C
    if struct.unpack_from("<f", native, offset(constant_address, 4))[0] != 100.0:
        raise ValueError("Unexpected percentage multiplier")

    return dict(
        source="com.rovio.gold 3.0.27463.4821 bundled x86 native and balancing data",
        native_sha256=linked["native_sha256"], metadata_sha256=linked["metadata_sha256"],
        balancing_sha256=hashlib.sha256((ROOT / "analysis/unity/balancing.pb").read_bytes()).hexdigest(),
        disassembly_hash_format="UTF-8 text with LF line endings", methods=methods,
        verified_calls=calls, verified_instructions=instructions, constants=values,
        initial_health_field=dict(name=field["name"], offset=field["offset"], method_index=34776),
        faction_rage_fields=[{k: f[k] for k in ["name", "offset", "type_kind"]} for f in storage],
        shared_attack_flag={k: first_target[k] for k in ["name", "offset", "type_kind"]},
        percentage_constant=dict(address=constant_address, got_offset=-0x64FC2C, value=100.0),
        findings=[
            "AddRageForAttack40980 selects RageMeterIncreasePerHitInPercent=10 when its first-AOE boolean is true, otherwise RageMeterIncreasePerHiAfterFirstAOEInPercent=1. The caller determines this boolean; this is not a per-action grant.",
            "AddRageForReceiveDamage40981 starts at0 for non-positive damage; positive damage is converted to float and divided by BattleGameData.m_SumOfInitalHealth(+0x30), multiplied by RageMeterFullOnTotalHealthLostFactor(float32 0x3f266666), then by100, in that order.",
            "DealDamageFromCurrentTurn40965 passes its normalized integer damage, converted back to float, to AddRageForReceiveDamage before the lethal health-subtraction stage. It does not pass the later clamped amount of HP removed.",
            "Attack gain passes through ApplyEffectsOnTriggerType13. Receive-damage gain passes through trigger13, then trigger25, preserving callback order even with a zero base gain.",
            "Both services require IsRageAvailiable40979/GetRageAvailable for the recipient faction. The faction getter(slot47) and IsPvP test reject non-bird-faction gains outside PvP.",
            "Both services add the resulting float to current faction rage, take Mathf.Min(value,100), call SetFactionRage and register the increase. They do not round each gain to an integer.",
            "RageMeterIncreasePerPassiveEffectInPercent=3 is recovered as data only; its call sites were not traced in this checkpoint.",
            "AttackSkillTemplate.MoveNext36525 reads firstTarget(+0x88) for AddRageForAttack at0xeb93b8, followed by DealDamageFromCurrentTurn at0xeb9442. Full loop/miss/multi-hit paths remain to be traced.",
        ],
        runtime_status="Rust now preserves fractional income-modifier gains in transient player rage storage; integer presentation, existing base grants, amount conversions, callback timing and enemy-PvP rage remain provisional. No save/economy changes.",
        integration_remaining=[
            "Replace fixed action-level attack/support/receive grants only after tracing all relevant skill and passive call sites, first-AOE flags, zero/miss and multi-hit rules.",
            "Extend fractional storage to enemy-PvP rage and rage-based damage formulas; capture initial-health denominator at the native setup boundary rather than recomputing living health. Existing whole-point UI/test overrides remain supported.",
            "Recover trigger13/25 effect ordering, blocking, modifiers and energized bonuses; preserve damage queue, perk and revival ordering.",
            "Recover faction availability initialization and enemy-PvP rage; validate original-game battles and presentation before claiming runtime parity.",
        ],
    )


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    path = ROOT / "content/rage.json"
    text = json.dumps(recover(), indent=2) + "\n"
    if args.check:
        if path.read_text(encoding="utf-8") != text:
            raise SystemExit("OUT OF DATE: content/rage.json")
        print("OK: native rage evidence matches original sources.")
    else:
        path.write_text(text, encoding="utf-8")
        print("Wrote content/rage.json (source evidence; no runtime files written).")


if __name__ == "__main__":
    main()
