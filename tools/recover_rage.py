"""Recover native rage constants and service ordering without changing combat.

Pin service ordering, shared attack flow and model boundaries. The runtime
implements ordinary attack/receive paths; special callbacks remain incomplete.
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
    for index in [39971, 39972, 39973, 40979, 40980, 40981, 40965, 34817, 34818, 36525,
                  40915, 36138, 36473, 37304, 37340, 38804, 41076, 41077, 41078, 34706, 41044]:
        if index == 34706:
            row = next(m for m in linked["methods"] if m.get("analysis_id") == "34706-generic-1443")
            filename = "34706-generic-1443.asm"
        else:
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
        (0x6B385C, 36519), (0x4F9F4A, 34817),
        (0x516AA2, 40979), (0x516D0F, 34817),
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
        (0xEB5A31, "c6868800000001"),  # firstTarget true before shared loops
        (0xEB9A64, "c6878800000000"),  # false after a processed target
        (0x4F9D99, "f30f2c44"),       # truncate each BaseHealth to integer
        (0x4F9DA7, "894130"),         # retain initial-health integer sum
        (0x1605E8A, "83f81c"),        # pepper getter tests RageBlocked28
        (0x51AF49, "f30f59c8"), (0x51AF55, "f30f58c8"),
        (0x51B054, "f30f59c8"), (0x51B060, "f30f58c8"),
        (0x51B0FB, "f30f584c241c"),    # Energize adds after income modifiers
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
    methods_at = struct.unpack_from("<I", metadata, 48)[0]
    base_health_getter = by_index[35292]
    if base_health_getter["method"] != "get_BaseHealth" or struct.unpack_from(
            "<H", metadata, methods_at + 35292 * 56 + 52)[0] != 21:
        raise ValueError("Initial-health interface slot must be BaseHealth21")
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
            "AttackSkillTemplate36525 initializes firstTarget at0xeb5a31, grants before damage at0xeb93b8/0xeb9442, and clears firstTarget at0xeb9a64. Outer hit loop0xeb9c0d does not reset it. Dead targets skip to0xeb9a9f without consuming it. Zero amounts reach the grant through0xeb8e2f/0xeb91de; aborted execution is separate.",
            "SprayAttackSkill36473 calls a new AttackSkillTemplate.DoAction36519 for each sampled shot at0x6b385c. Each shot therefore starts with a first-target grant. Ordinary TauntAndDefend support38804 has no generic grant; authored IncreaseRage/HealAndAddRage paths are distinct.",
            "GenerateBattle40915 sums the initial player combatants BaseHealth(slot21): cvttss2si at0x4f9d99 truncates each value before adding/storing m_SumOfInitalHealth at0x4f9da7. Temporary faction buffs follow this sum. Existing standard next-wave handling retains it.",
            "Trigger13 operation39 IncreaseRage41076 uses gain + value*gain/100; operation40 ReduceRage41077 uses gain + value*gain/-100. The dispatcher sorts operations, so39 precedes40. Trigger25 operation79 IncreaseRageOnAttacked41078 adds its raw value afterward.",
            "RageBlocked28 is authored on trigger3 by36138. BaseCombatant.get_IsRageAvailiable34706 tests operation28 at0x1605e8a and disallows pepper use. Rage income services evaluate faction availability and trigger13/25, not this per-combatant use restriction.",
            "AddFixRage41044 gates faction availability, adds its float amount and caps at100 through SetFactionRage at0x516d0f. It does not dispatch trigger13/25, so authored fixed gains bypass income modifiers/Energize.",
            "GenerateBattle40915 reads permanent_golden_chili inventory ownership and initializes player rage100 through SetFactionRage at0x4f9f4a. No item is consumed.",
        ],
        runtime_status="Standard player attack target-hit grants, per-shot spray grants, ordinary support no-grant behavior, primary/secondary enemy damage-received rage, ordered modifiers/Energize, fractional rage-based damage and per-bird pepper blocking are integrated. Initial base-health sum is captured once; owned permanent Golden Chili starts rage100. No profile format/economy changes.",
        integration_remaining=[
            "Extend the shared receive path to remaining periodic, retaliation, death/perk and special damage coroutines after validating their ignoreRage flags and effect ordering; restore native hit-major callback ordering where the current engine groups targets first.",
            "Complete enemy-PvP rage and original player-banner party representation; existing whole-point UI/test overrides remain supported.",
            "Trace profile-to-BattleStart availability, environmental disabling, reflection/mirror/chain/perk callbacks, and all execution-abort conditions.",
            "Validate original-game battles and Apple platforms before claiming complete native parity.",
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
