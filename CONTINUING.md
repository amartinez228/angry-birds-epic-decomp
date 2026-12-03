Standard combat rage and completion checkpoint (2026-12-03)
Restored source-derived rage behavior across the ordinary player attack and
primary/shared-secondary enemy hit paths. Standard attacks grant10 for the
first processed target-hit, then1 for subsequent resolutions in that action;
dead targets skip, zero/ordinary evaded hits still resolve a grant. Each spray
shot invokes a fresh shared attack and grants10. Ordinary support has no flat8.
Incoming rage uses queued normalized damage before overkill clamping divided
by the immutable initial player BaseHealth sum, then float32(0.65)*100. Each
fighter BaseHealth is truncated individually before summing, before battle buffs.
Operation39 income modifiers precede operation40 reductions; Energize79 is
added afterward, preserving float arithmetic and each effect operation. Fixed
rage consumables/HealAndAddRage bypass income modifiers and retain fractions.
Rage Block restricts the affected bird's pepper use and UI readiness, allowing
income to continue. Rage-scaled damage keeps fractions until normalization.
Owned permanent Golden Chili now starts fresh battles/retries at100 rage without
consuming the item. The pre-damage guard short-circuit is retained so blocked
hits cannot enter the lethal/revival tail. No profile format/economy changes.
Twelve new Rust regressions plus corrected legacy assertions cover these rules,
including multi-hit/AOE, spray, zero/evaded hits, modifiers, Energize, overkill,
blocked-hit revival, caps, fixed grants, initial-health lifetime and Golden Chili.
The source report now pins21 native method bodies,21 direct calls and20 byte
checks; tools/recover_rage.py --check verifies it against supplied source files.
441 Rust tests (339 core/102 client),68 Python checks, Clippy and Windows release
pass. The final executable passes1144 client/save captures across22 launches and
148 pause/HUD captures across2 launches. Final evidence:
analysis/smoke-client-1796300193751407600;
analysis/smoke-hud-1796300304076121100.
Completion planning estimate is now about77%, low confidence, range70-80%.
This reflects completed standard-combat work; it is not measured game parity.
Remaining rage work: periodic/retaliation/death/perk ignoreRage flags, full native
hit-major callback order, chain/mirror/abort handling, profile/environment
availability and enemy-PvP/banner state. Branching progression, scene/camera/
animation/mixer fidelity, Apple packaging/device checks and original-game
playthrough comparison still require substantial work. No full-completion claim.

Fractional rage storage checkpoint (2026-12-02)
Battle now retains a transient float32 rage value alongside the existing whole-
point UI/trace field. Income-modifier gains no longer round on every grant:
two8-point support actions with+6.25% income now retain8.5 then17, rather than
rounding to9 then18. Existing integer grants/reductions preserve the fraction;
pepper spending and retry clear it, clones retain it, and changed public whole-
point fixture overrides supersede cached fractions. The100-point cap remains.
Five regressions cover real modified support actions, cap/spending, blocked and
zero income, reduction, overrides, cloning and retry. No profile format change.
Grant base amounts/timing, pre-existing effect amount conversions, whole-point
rage damage formulas and enemy-PvP rage remain provisional; full native rage
integration is not claimed. In particular fixed action grants remain unchanged.
Extended content/rage.json to10 native method bodies/17 checked direct calls
and the AttackSkillTemplate36525 firstTarget(+0x88) bool passed at0xeb93b8 before
DealDamageFromCurrentTurn0xeb9442. Complete loop/miss/multi-hit paths remain open.
429 Rust tests (327 core/102 client),68 Python recovery checks, Clippy and Windows
release pass. The148-capture campaign pause/HUD suite passes with unchanged save
and music preference: analysis/smoke-hud-1796258954188999500.
Remaining work includes native rage grant/callback/faction initialization,
combat/progression precision, scene/animation/mixer fidelity and macOS/iOS tests.
End-to-end estimate remains about75% (70-80%, low confidence).

Native rage service recovery checkpoint (2026-12-02)
Recovered and pinned9 native method bodies,4 original balancing constants,
15 direct call targets,9 instruction sequences and native field layouts in
content/rage.json. tools/recover_rage.py --check regenerates and verifies the
report against source hashes, ELF instructions, metadata and balancing.pb.
Attack first-AOE flag selects10 versus1; receive-damage base gain is normalized
damage / m_SumOfInitalHealth * float32(0.65) *100 in native operation order.
Attack dispatches trigger13; receiving damage dispatches13 then25. The original
services add fractional gain, cap at100 and store separate float32 faction
meters at BattleGameData+0xe8/+0xec; availability/faction/PvP gates precede gain.
The passive-effect constant3 is data-only here; its call sites remain untraced.
68 Python recovery checks pass. A new regression verifies the reproducible
report and original values. No Rust runtime, binary, save or economy changes;
the previous424 Rust/Windows build/148-capture result remains the runtime baseline.
Current fixed action-level rage grants are still provisional. Integration must
trace per-skill hit/area/miss/passive calls, capture initial-health setup, retain
fractions and recover ordered trigger13/25 effects plus PvP availability before
replacing them. No claim of runtime rage parity or original-game verification.
End-to-end estimate remains about75% (70-80%, low confidence).

Authored extra-mode combat music checkpoint (2026-12-02)
Recovered Battle/ChronicleCaveBattle field11 SoundAssetId into generated cave,
event and weekly dungeon definitions. Live battle playback now selects those
mode bindings: all520 cave variants use music_battle_03, all7 daily dungeons
use Music_Combat_Special, and229 events retain their authored eight music IDs.
Expanded the existing music pack to12 sound IDs/15 track bindings, including
Movie and Sonic battle/boss music. Original PCM, looping flags and unity sound
gains are retained. No external assets, dependency or profile format changes.
Arena music routing remains provisional; victory/defeat timing is unchanged.
Recovered all7 dungeon background IDs as metadata, but none directly matches
the60 available physical scenes. Background rendering is unchanged until the
missing assets/alias evidence is found; cave scene mapping also remains open.
424 Rust tests (322 core/102 client),67 Python recovery checks, Clippy and Windows
release pass. Three new recovery checks cover reproducible generated tables,
original music PCM/bindings and the explicit dungeon scene gap. Existing mode
constructor regressions now cover music routing as well as captions.
Native WinMM accepts all15 track buffers; this does not verify speaker output
or FMOD mixer equivalence. The148-capture campaign pause/HUD suite passes with
save/music preferences unchanged: analysis/smoke-hud-1796254167064335500.
Current macOS music and iOS music/session/device verification remain outstanding,
as do native fades/mixing, original combat/progression/scene/animation parity.
End-to-end estimate remains about75% (70-80%, low confidence).

Mode-specific pause captions checkpoint (2026-12-02)
The pause dialog now shares the battle header's mode-aware title resolver:
cave floor/encounter, selected dungeon weekday, event battle ID and Arena PvP.
Previously those modes displayed the first campaign stage while paused.
Five regression tests cover all167 campaign stages,520 cave variants,7 dungeon
days,229 events and Arena. They exercise titles on real mode constructors;
no source asset aliases or original scene mapping are inferred by this fix.
424 Rust tests (322 core/102 client), Clippy and Windows release pass.
The existing148-capture campaign pause/HUD smoke suite passes with its save and
music preference preserved across two launches. Evidence:
analysis/smoke-hud-1796253741388389300. Extra-mode captions have automated
constructor coverage; manual extra-mode visual comparison remains outstanding.
Remaining mode presentation includes cave background resource/scene mapping
and dungeon/music routing. Combat precision, progression, scene/animation/audio
fidelity and macOS/iOS release verification remain unfinished.
End-to-end estimate remains about75% (70-80%, low confidence).

Mode-preserving retry checkpoint (2026-12-02)
The pause Retry action now reconstructs the selected campaign/extra-mode
encounter through Battle::retry. Cave floor/battle, dungeon day, event hotspot,
and Arena opponent level plus all three banner components are retained.
Arena setup is captured at construction, independently of damaged enemy state.
Fresh constructors reset wave/round/rage, fighters and result/reward state and
read the current player profile; the existing client equipment-perk pass runs.
Three regressions cover campaign retry, all520 cave variants/7 dungeons/229 event
selections and multiple Arena banner configurations. Each fresh battle is checked
against its intended mode constructor and accepts a normal attack. Profile data
and the prior battle are checked through the retry operation.
419 Rust tests (322 core/97 client),64 Python recovery checks, Clippy and Windows
release pass. The148-capture pause/HUD suite passes through the normal Retry UI.
Evidence analysis/smoke-hud-1796234826570407800. New Arena setup lives only in
transient battle state and does not add profile serialization fields.
Remaining mode presentation includes cave background resource/scene mapping,
dungeon/music routing and pause captions; original combat precision, progression,
scene/animation parity and Apple release verification remain unfinished.
End-to-end completion estimate remains about75% (70-80%, low confidence).

Cave combat-hotspot selection and estimate checkpoint (2026-12-02)
Playable cave selection now filters native HotspotType::Battle1. The original
312 hotspots include260 Battle hotspots with520 battle variants and52 traversal
Nodes. The51 placeholder battle references on entrance/exit Nodes are excluded
from the selectable encounter list. The generated source data stays intact.
Recovered enum values and original table counts are verified by a recovery test.
A Rust regression checks authored combat ordering on every floor and rejects
traversal placeholders. Live battle indices are transient; profile saves do
not persist them. Boss-variant badges and full traversal/unlock UI remain work.
416 Rust tests (319 core/97 client),64 Python recovery checks, Clippy, Windows
release and52 isolated UI captures pass. Evidence:
analysis/cave-hotspots-ui-1796234343491137800;
analysis/native/cave-hotspots-evidence.json.
The extra-mode sweep now covers757 combat selections, claims711 victories and
reports46 defensive stalemates. Earlier808/571 totals included51 Node links.
Updated end-to-end completion estimate is about75%, range70-80%, low confidence.
It covers the full recreation and Windows/macOS/iOS release verification.
Remaining effort includes combat/status/callback precision, cave/native spawning
and progression rules, scene/camera/animation fidelity, audio mixing, Apple
packages/device tests and a manual original-game playthrough comparison.

Chronicle Cave wave progression checkpoint (2026-12-02)
Imported the latest Desktop source/evidence into the Git continuation before
making this change. Cave battles now retain their configured wave count and
spawn each successive participant table through the normal battle progression.
A persistent seeded cave-selection stream preserves the existing first draw
and continues through later waves. All tables are validated before entry;
unknown pigs cannot be silently dropped. Pig passives/environment setup rerun
for new enemies; hero environmental effects are applied once on battle entry.
Two new regressions cover every selected cave wave's deterministic participants,
clone continuity, party/rage preservation and victory only after the final wave.
415 Rust tests (318 core/97 client),63 Python checks, Clippy and Windows release
pass. The 808-case extra-mode sweep claims759 victories and reports49 defensive
stalemates. The direct-attack policy now recognizes evasion and Undead alongside
existing healing/Dodge kits; these stalemates are not counted as victories.
The52-frame UI capture passes in analysis/cave-waves-ui-1796233731719828300.
Remaining cave fidelity includes native participant counts, exact Unity RNG,
environment/AI/status interactions, boss markers and manual original comparison.
The inherited three-pig weighted-draw and level/scaling policy remains provisional.
Planning estimates remain76% repository /73% independent, with low confidence.

Extra-mode party and cave-variant checkpoint (2026-12-02)
Fixed every extra-mode battle inheriting the tutorial encounter's single-bird
max_birds: Battle::new_with_party now builds the recovered party size for
Chronicle Cave (per-battle max_birds), events (per-battle max_birds), dungeons
and Arena (three heroes). Chronicle Cave floor_battles now exposes every hotspot
battle_id instead of only the first, and the cave screen paginates12 nodes per
floor page;571 referenced cave battle variants across312 hotspots are selectable.
The full-content sweep now covers808 cave/event/dungeon/arena battles and claims
794 victories, with14 verified defensive stalemates where a direct-attack policy
cannot express the required counterplay. 316 core/97 client Rust tests,58 Python
recovery tests, Clippy, Windows release and the52-frame capture suite pass.
Multi-wave cave battles still only spawn waves.first(); boss markers, remaining
UI cues and the manual playthrough comparison remain. Evidence:
analysis/cave-variants-and-party-fix-1796232903;
crates/epic-core/src/campaign_sweep_tests.rs. Independent end-to-end completion
estimate is now about73% (69-76, low confidence); repository planning estimate
remains76%.

Full self-destruct skill coverage checkpoint (2026-12-02)
Extended the native self-damage pipeline from SelfDestructAndHeal to all four
remaining shipped self-destruct skill coroutines: AttackAndSelfDestruct0xee2237,
SelfDestructAndApplyDot0x141ace7, ApplyEvadeAndSuicideSkill0xed0e1a and
SuicideSkill0x6b6679. Each calls DealDamageFromCurrentTurn with the caster as
target and the same flags (ignoreRage=false, ignoreZeroDamage=true,
ignoreOnDeathEffect=false, ignorePerks=false); enemy.rs now uses the shared
self-destruct helper instead of hp=0 for all five. A regression covers Undead
arming and guard bypass through AttackAndSelfDestruct. 315 core/97 client Rust
tests,58 Python recovery tests, Clippy, Windows release, thirteen diagnostic
voices and the52-frame capture suite pass. Perk-on-hit, receive-damage rage,
ally-death trigger36, SetActive visibility and the SelfDestructOnDamageReceived
effect remain unfinished. Evidence:
analysis/native/self-damage-pipeline-evidence.json.

Full-campaign sweep and popup cues checkpoint (2026-12-02)
Added a full main-island integration sweep: all167 imported encounters are won
with boosted heroes, exercising wave spawning, enemy turns, dodge-style
IgnoreDamage passives, skills, scoring, experience/mastery settlement and the
victory receipt claim. Added authored pause popup enter/leave cues
(ui_gen_popup_enter_01/ui_gen_popup_leave_01) on open and Escape/Continue/Retry/
Map leave, with a one-shot Pause leave-cue flag and regression coverage. Runtime
packs169 definitions/263 verified WAVs; the ui-control mapping now covers6
controls. 314 core/97 client Rust tests,58 Python recovery tests, Clippy, Windows
release, thirteen concurrent one-shot diagnostic voices plus the result-ticker
loop, and the52-frame capture suite pass. Select/station/gate/toaster cues,
mixer/spatialization, Apple device playback and the manual playthrough comparison
remain. Evidence: analysis/campaign-and-popup-audio-1796231768;
content/ui-control-sounds.json.

Battle-menu anchor checkpoint (2026-12-02)
Battle HUD anchors now come from recovered level10 transforms: 1_Pause,
2_BattleProgress, 1_Header, 5_RageOMeter, 3_ConsumableButton, 10_Autobattle,
6_ReviveBirdsButton and 8_EnvironmentalEffect are recorded in reference_layout,
with tests cross-checking the existing PROGRESS/RAGE HUD anchors and keeping the
compact consumable row clear of the progress track, pause button and right-hand
enemy column. Consumables moved from the bottom-right row to the native top-right
3_ConsumableButton position using a compact16px button; the row stays limited to
three owned consumables. 313 core/96 client Rust tests, Clippy, Windows release
and the52-frame capture suite pass. Header/environment badge wiring, auto-battle,
exact NGUI pivots/animation endpoints and camera framing remain unfinished.
Independent end-to-end completion estimate is now about70% (66-73, low
confidence); the repository's content-weighted planning estimate remains76%.
Evidence: content/reference-layouts.json; analysis/battle-menu-anchors-1796203974.

Per-control UI sound checkpoint (2026-12-02)
Added four authored per-control cue routes from exact original catalog IDs:
ui_gen_spend_currency_01 on successful gold/LC/FE spends (Dojo, station upgrade,
gear reroll, enchant, unowned hat purchase, gold chest), ui_camp_item_equip_01 on
gear/owned-hat equip, ui_camp_crafting_craft_item_01 on crafting, and
World_TreasureChest_Opened on daily/gold chest opening. content/ui-control-sounds.json
records the mapping and its limitation that original UIInputTrigger/UIPlaySound
bindings are not decoded. The packer emits167 definitions/261 verified WAVs and
records ui_cues_sha256. 313 core/93 client Rust tests,58 Python recovery tests,
Clippy, Windows release, eleven concurrent one-shot diagnostic voices plus the
result-ticker loop, and the52-frame UI capture suite pass. Popup/select/station/
gate/ambient cues, mixer/spatialization and Apple device playback remain pending.
Evidence: content/ui-control-sounds.json; content/sfx-runtime.json;
analysis/control-sfx-check-1796202206.

World Map / Camp reference-anchor checkpoint (2026-12-02)
World Map and Camp navigation now derive from the recovered level6/level7 menu
anchors in content/reference-layouts.json instead of ad-hoc coordinates.
crates/epic-client/src/reference_layout.rs maps the native 1280x720 centred design
space to the 1100x720 canvas, clamps widgets below the global header, and records
the parent-chain anchors for 1_CampButton, 2_ChronicleCaveButton, 3_ArenaButton,
12_EventList, Button_WorldMap and Button_Arena. The map grid uses a six-column
145px pitch left of the right rail; the bottom row adds the native Camp button;
Camp gains the native World Map and Arena buttons. 313 core/92 client Rust tests,
5 reference-layout validation tests, Clippy, the Windows release build and the
full 52-frame UI capture suite pass; map and camp captures visually inspected.
Native pivots, widget sizes, anchoring, animations and the Options/Dojo/Cinema/
credits anchors remain undecoded, so button widths and margins are adaptations.
Evidence: content/reference-layouts.json; tools/test_reference_layouts.py;
analysis/layout-check-1796201489.

Self-destruct caster self-damage checkpoint (2026-12-02)
SelfDestructAndHeal now routes the caster through the native self-damage semantics
modelled today instead of writing hp=0. CurrentHealth is rounded through the recovered
Mathf.RoundToInt NormalizeDamage509d43 path and resolved through the shared lethal tail
(OnAllHealthLost/ReviveOnDeath, HP subtraction, Undead arming). ReceiveDamage34649 only
evaluates DoNotGetKilledByBird77 on trigger24, so the attack-pipeline IgnoreDamage,
immunity and damage-cap guards are intentionally bypassed. New regressions cover Undead
arming, guard bypass and heal-on-death; the existing Healing Flash and zero-heal-order
tests still pass. 313 epic-core/89 epic-client tests, Clippy and the Windows release
build pass. DealDamageFromCurrentTurn perk-on-hit, receive-damage faction rage,
ally-death trigger36 and SetActive(false) view hiding remain unfinished, as do the hp=0
writes in the other self-destruct templates. DoNotGetKilledByBird has no recovered
EffectKind. Evidence: analysis/native/self-damage-pipeline-evidence.json.

Victory playback and star sound checkpoint (2026-12-02)
Frame-driven playback now records count start on the actual post-intro resume,
awards at most one threshold star per counting update and flushes remaining
eligible awards on completion. Stored event times drive both star gain animation
and UI_Star_1/2/3 one-shot sounds. Reward collection waits one second after the
actual completion update. Intro stalls postpone counting, with regression coverage.
The native count/animation/audio event clock now replaces nominal gain sampling.
398 Rust tests (310 core/88 client),61 recovery tests, Clippy, Windows release,
seven concurrent native diagnostic voices and1292 captures across24 launches pass.
The score capture advances real render/update frames and rejects early collection
clicks before the ordinary button claims once. Save/reload reward checks pass.
Runtime contains162 definitions/256 original WAVs. Star source manifest and packer
regeneration reproduce their outputs. Separate DisplayScore, scoring loop, particles,
full native frame scheduler, automatic victory/wheel choreography and Apple device
verification remain unfinished. Renderer updates approximate coroutine resumes.
Malformed nonpositive thresholds use bounded fallback behavior, with regression tests.
Evidence analysis/victory-playback-checks and score-counting-evidence.json.

Victory star threshold checkpoint (2026-12-02)
Star gain timing now follows native43652 >=P,2P,3P score thresholds on the
continuous presentation clock. With shipped pacing2.5, normal gains begin
at1.625/2.25/2.875 seconds after victory visibility. A score belowP receives
its minimum first star on counting completion, including an explicit zero
score fallback. The previous .75+.25*index schedule is superseded.
Original Star_Gained clip2 is exactly equivalent to the three existing scale/
saturation channels. Original ordered Animation bindings630/627/631 and all
three available UI_Star sound definitions are recorded by recover_star_gain.py
and content/star-gain-original.json. Star sound playback remains pending.
392 Rust tests,61 recovery tests, Clippy, Windows release and148 HUD captures
across two launches pass. Captures use the recovered nominal gain times.
Evidence analysis/smoke-hud-1796198915003633200 and score-counting-evidence.json.
Native in-progress counting awards one star per coroutine resume and completion
can flush several. Current rendering uses nominal times, so frame-stall parity,
victory-transition gating and scoring/star sound lifetimes remain unfinished.

Score duration checkpoint (2026-12-02)
Victory counting starts after the original one-second entrance and now uses
ScoringAnimationMaxTime * score / (4 * points_per_star). The shipped pacing
value is2.5 seconds. Native43652 truncates needed-three-star-score/3 to obtain
the threshold, then multiplies that threshold by4. ResultScore.per_star feeds
the live display. Regression cases cover score-dependent and threshold-dependent
durations, fractional truncation, zero score and an invalid-threshold fallback.
391 Rust tests,60 recovery tests, Clippy, Windows release and148 HUD captures
across two launches pass. Evidence analysis/smoke-hud-1796198640457288400.
Native fields and instructions are checked in score-counting-evidence.json,
43652.asm and fields-43592-34763.json. The earlier fixed timing is superseded.
Unity frame quantization, star trigger timing, separate native DisplayScore,
and the scoring sound loop remain unfinished. Invalid nonpositive thresholds
show the final score after entrance to avoid division by zero.

Score counter precision checkpoint (2026-12-01)
The displayed victory score now truncates fractional contributions, matching
native43652 cvttss2si at0xa48d4f/0xa48d6d. A regression covers3 points at25%
progress, which must display0. Source391 Rust tests,59 recovery tests, Clippy,
Windows release and HUD checks pass (148 captures/two launches).
Evidence lives in analysis/native/score-counting-evidence.json and43652.asm.
The fixed score animation duration remains provisional. Native43652 derives
its duration from score ratios and ScoringAnimationMaxTime2.5, which needs
further tracing before changing timing or the score-counting sound loop.
HUD evidence analysis/smoke-hud-1796183085809660800.

Original wheel sequence milestone (2026-12-01): replaced the provisional
1.4-second cubic spin with original Unity5.6 quaternion and alpha curves
(3 clips,12 scalar channels,95 keys) and the recovered native43664 phase order.
Start0.75s -> End0.75s -> pacing/2 wait0.375s -> main/basic prize sound and
concurrent RewardGained highlight0.25s -> pacing wait0.75s -> controls ready.
Nominal prize at1.875s and controls at2.875s after spin start. Original coroutine
polling adds frame quantization; the Rust clock uses continuous boundaries.
The index+1 landing snap is retained with a constant rebase for the adapted
marker layout. Original absolute scene/camera geometry and confirmed-crafting
follow-up remain unfinished. The missing UI_Wheel key and score ticker loop
remain unresolved. Reroll availability now shares receipt readiness/leave state.
391 Rust tests (310 core/81 client),58 Python recovery tests, Clippy, Windows
release, seven native audio diagnostic voices and both UI smoke suites pass
(1292 captures/24 launches). Final captures rerun after the index+1 correction.
Original source identity, clip ownership, serialized controller bindings, gains,
native jump-table states, wait calls and constants are checked. No loot, gold,
simulation RNG or save format change. Active Desktop runtime/saves preserved.
Evidence: content/reward-sequence.json; analysis/native/reward-sequence-evidence.json;
helper-work/wheel-sequence-native. Earlier provisional wheel timing notes are
superseded by this milestone. Full recreation remains unfinished; planning
estimate stays roughly76% (70-80%, low confidence), not measured code coverage.

Reward sound and resumed-reaction milestone (2026-12-01): original wheel
entrance, spin, main-prize and basic-prize sounds are now routed in the receipt.
Original level10 SoundTriggerList1021 and entry clip18 supply exact IDs/timing;
native43664 supplies the eight-slot/performance-star prize condition. The spin
and prize phases still follow the adapted receipt's provisional choreography.
The separate native UI_Wheel key is absent from the source catalog and is not
aliased. Score ticker looping and full native spin/camera sequence are pending.
Fixed retained resurrection reactions losing later audio after an overriding
attack: hidden cues stay suppressed, resumed cues fire once on their original
clock. The failing-before-fix regression uses real ZombiePig/Mummy assets.
389 Rust tests (310 core/79 client),57 Python recovery tests, Clippy, Windows
release, all seven native diagnostic voices and both UI smoke suites pass
(1292 captures/24 launches). Runtime packs159 definitions/253 original WAVs.
Evidence: analysis/native/reward-sfx-evidence.json; helper-work/reward-sfx-native.
Apple SDK builds/device checks and full original mixer/source lifecycle remain
unverified. No loot/economy/save format change; active Desktop runtime preserved.

Completion projection: approximately76% overall, with a broad70-80% range and
low confidence. This is a planning estimate for the full recreation on the
three requested platforms, not measured recovered native code or test coverage.
Major remaining effort: original combat callback/status/fractional precision;
world-map/camp/battle layout and camera, blending/effects/scenery; progression,
auxiliary-mode and reward edge-case fidelity; remaining sound routing/mixing;
Apple platform builds/signing/device tests; full original-game playthrough
comparison. Small sound milestones do not justify a large percentage increase.

Authored animation sound milestone (2026-12-01): exact original
TriggerSoundByBoneAnimation mappings now drive presentation-timed combat sounds.
Recovered sound components on21 of22 actors bind153 sound IDs/247 clips; with
buttons the runtime packs155 definitions/249 verified original WAV clips.
Raw tag equality and duplicate matches are preserved; no prefix/typo guessing.
Ready cues survive frame jumps and wave changes; interrupted future layers are
cancelled. Variant randomness is cosmetic and independent of combat RNG.
385 Rust tests (310 core/75 client),56 Python recovery tests, Clippy, Windows
release and native audio/UI checks pass. See helper-work/animation-sfx-native.
Apple AVAudioPlayer source is included with portable WAV tests; Apple SDK
compilation, linking, device playback, iOS music/session policy and packaging
remain unverified. Full native mixer, looping/ambient/per-control routing and
animation interruption parity remain unfinished. Active Desktop runtime and
saves are preserved; only the separate Codex Preview executable is updated.

# Continuing Epic Rust Port

Latest UI sound-effect milestone (2026-12-01): Windows now plays original
button press/release clips with recovered gains on independent native voices.
S toggles effects separately from M/music; both preferences persist. Captures
remain silent. Five new client regressions and two recovery checks bring the
suite to376 Rust tests (310 core,66 client) and55 recovery tests. Clippy,
Windows release, native audio acceptance/completion/cleanup and both UI suites
pass (1292 captures/24 launches). Evidence: analysis/native/ui-sfx-evidence.json;
content/sfx-runtime.json; helper-work/ui-sfx-native againstcb514c0.
Exact authored control/combat/animation/ambient routing and macOS/iOS SFX
backends remain unfinished. Active Desktop runtime/saves are preserved.

Scope update (2026-12-01): required release platforms are Windows, macOS and
iOS only. Linux, Android and browser releases are out of scope. Sound effects
are now authorized and part of the remaining work. Earlier exclusions in
historical notes are superseded by this instruction. English-only, easier
gold and every bundled hat purchasable for gold remain in force.

Latest native revival correction (2026-11-29): Reborn and Save Me! use a
one-use wearer revival on lethal damage. Removed the incorrect ally-healing
death-scan behavior. Native float HP basis, raw heal queue, minus-one/residual
arithmetic and standard-healing-effect bypass are preserved. Nine regressions
bring the suite to371 Rust tests (310 core,61 client);53 recovery tests,
Clippy and Windows release pass. Evidence: analysis/native/revive-on-death-evidence.json.
Self-damage investigation is recorded in self-damage-pipeline-evidence.json.
Integration patch against8a1cbec: helper-work/revive-on-death-native.
Native delayed cleanup, full death/ally-death ordering and Healing Flash
caster self-damage remain unfinished. Desktop runtime/saves are preserved.

Both UI smoke suites pass:1,292 captures across24 launches. Evidence:
analysis/smoke-client-1796007635412384100 and
analysis/smoke-hud-1796007635373158900.

Latest self-destruct healing continuation (2026-11-29): Healing Flash and
Healing Egg preserve recipient fractional maximum health, always resolve
queued healing including zero percent, and no longer inherit other templates'
health-base/bonus/cleanse options. Seven regressions bring the suite to362
Rust tests (301 core,61 client);51 Python recovery tests, Clippy and Windows
release pass. Native evidence: analysis/native/self-destruct-healing-evidence.json.
Integration patch against f63281f: helper-work/self-destruct-healing-native.
Caster hp=0 disappearance is still an approximation of native queued self-
damage, death/perk resolution and GameObject hiding. Existing living-target
filter and charge clock remain. Desktop runtime/saves are preserved.

Both UI smoke suites pass:1,292 captures across24 launches. Evidence:
analysis/smoke-client-1796006664331412700 and
analysis/smoke-hud-1796006664296294900.

Latest charged-healing continuation (2026-11-29): HealChargeSkill now uses
fractional source/recipient maximum health, skips resolution for zero percent,
and selects all before self by parameter presence. Seven regressions bring
the suite to355 Rust tests (294 core,61 client);50 Python recovery tests,
Clippy and Windows release pass. Native evidence:
analysis/native/charged-healing-evidence.json. Integration patch against
f774f28: helper-work/charged-healing-native. The existing living-target filter,
charge clock and Undead revival model remain; full native participation,
revive/trigger/initiative/visual parity is still unfinished. Work stays in
the isolated branch; Desktop runtime/saves and gold/hat settings are preserved.

Both UI smoke suites pass:1,292 captures across24 launches. Evidence:
analysis/smoke-client-1796006162360250600 and
analysis/smoke-hud-1796006162324248700.

Latest HealAndCleanse continuation (2026-11-29): shared bird/pig healing now
preserves float health bases, applies the native zero-base guard and selected
bonus, consumes eligible inclusive cleanse rolls, and cleanses before healing
resolution. Seven regressions bring the suite to348 Rust tests (287 core,
61 client);49 Python recovery tests, Clippy and Windows release pass.
Evidence: analysis/native/heal-cleanse-evidence.json. Integration patch against
313ca79: helper-work/heal-cleanse-native. Work remains isolated; the active
Desktop runtime/saves are preserved. Full recreation/native fidelity remains
unfinished; see the evidence limitations and existing next-work list.

Both native UI smoke suites pass:1,292 captures across24 launches.
Evidence: analysis/smoke-client-1796005723080174500 and
analysis/smoke-hud-1796005723044081000.

Latest isolated continuation (2026-11-29): source is now also preserved in
C:\Users\Adria\Downloads\epic-rust-continuation on branch
codex/desktop-healing-precision. Commit9d0eec8 checkpoints the Desktop agents'
source/data/assets;335 Rust tests were independently verified on that snapshot.
The Desktop copy remains untouched because other agents may still edit it.
The335-test report below describes that imported baseline, not proof of full
native equivalence or the imported80-85% planning estimate.

This continuation fixes fractional maximum-health bases in HealAndHotSkill
immediate/periodic healing and weakest-ally targeting through the existing
effective_max_hp accessor. Six regressions bring the Rust suite to341 tests.
Native basis and remaining limits are in
analysis/native/fractional-healing-evidence.json. Integer HP/caps, other health
bases, full buffs/trigger/initiative order remain unfinished. English-only,
no sound effects and existing gold/hat overrides remain in force.
Verified:341 Rust tests (280 core,61 client),48 recovery tests, Clippy and the
Windows release build pass. Both native UI suites pass:1,292 captures across
24 launches. Evidence: analysis/smoke-client-1796005044882701500 and
analysis/smoke-hud-1796005044320602300 (ignored).
Do not package over the active Desktop project. A separate preview is at
C:\Users\Adria\Desktop\Epic Rust - Codex Preview. The integration handoff and
three-file code/test patch are in helper-work/codex-healing-precision under
both this worktree and the active Desktop project. The patch is against the
imported335-test checkpoint; inspect current Desktop changes before applying.


- **Verified State**: `335` tests passing (`274 epic-core`, `61 epic-client`), `cargo clippy --workspace --all-targets --offline --locked -- -D warnings` clean, `cargo build -p epic-client --release --offline --locked --target-dir target/verify-release` green.
- **Unique Skill Templates**: `217 / 217` (`44 / 44` bird class templates complete, `0` remaining).
- **Recent Work**:
  - Fixed simultaneous trigger ordering & precision (removed duplicate `StunAttacker` roll in `class_actions.rs`, guarded thorns/on-hit blessings on misses, moved `BurnBuffsOnAttack` purge/cleanse after `receive_normalized_damage`, routed `Poison` through `receive_normalized_damage` + lethal guard in `periodic_effects_turn`, switched `Retaliation::Reflected` & `collateral.rs` to `combat_math::normalize` / `attack_float_value`, added `check_death_passives` in `Battle::resolve`) and added `CharacterArt::blended_pose` / `draw_clip_blended` in `characters.rs`.
  - Added Arena PvP Banner victory + 2-round knockout auto-revival (`revival.rs` / `lib.rs`), `MusicPlayer` fade-in/fade-out & gain control (`music.rs`), and SmoothMoves pose cross-fade blending (`animation::blend_transforms`).
  - Added 89-row `HotspotBalancingData` gates/prerequisites (`HOTSPOT_GATES`, `Profile::hotspot_requirements_met`, World Map `GATE` badges), Event environmental effects (`BattleBalancingData.field 14` + Battle HUD display), Camp party gear level/quality display, 40-row `PigTypePowerLevelBalancingData` (`Battle::new_scaled_replay`), Chronicle Cave floor environmental effects, Arena Flag/Tip/Emblem cyclers + PvP Objectives pagination, and TinkerBoss `ChangeSkillByHealth` tier routing.
  - Wired all 229 Event Mini-Campaign battles (`181` `EVENT_PIGS`, `Battle::new_event_battle`, `Screen::Events`), Arena PvP (`Battle::new_arena_pvp` with `BannerItemBalancingData` flag/tip/emblem passives, `Screen::Arena`), `121`-row `EnchantingBalancingData` (`crafting::enchanting_cost`, `Profile::enchant_gear_balanced`, Equipment UI gold+shard buttons), `31`-day Daily Login Gifts (`Profile::claim_daily_login` + Camp Daily Gift button), and multi-target ranged projectile flights (`presentation.rs::plan_flights`) + Event scenery routing.
  - Recovered `ABH.Services.Logic.BattleService::CheckForBonusLoot` (`40933`, `0x4fff40`), first-clear `battle.additional` story loot, `1 FE` `Battle::reroll_victory_wheel` (campaign, cave & dungeon), and `battle_dungeon_levels_00..09` `{levelrange}` routing (`VictoryRewards::roll_dungeon`) into `loot.rs`, `victory_rewards.rs`, `lib.rs`, and the Rewards UI.
  - Recovered `ChangeHealthBar::MoveNext` (`43892.asm`), `CharacterHealthBar::GetSpacerAmount` (`0x8f7187` + `GameConstantsBalancingData`), `SetModel` (`43875.asm`) `hogrider` boss check, 9-slice parchment header/map/cave signposts, active nav/bird/equipped-hat highlights, Equipment 0-3 quality stars + gold equipped border, Hat Shop full skill kits, Camp mastery progress bars, Battle active skill names/status pills/mode frame, World Map boss badges / Frontier jump / Chronicle Cave & Dungeons buttons, and victory score counting into `crates/epic-client/src/health_display.rs`, `ui_motion.rs`, `victory_stars.rs`, and `main.rs`.
  - Preserved fractional `base_hp_f32` and `base_attack_f32` across `Fighter::attack_float_value` and `hp_ratio` in `crates/epic-core/src/lib.rs`, `summon.rs`, and `defeat_rewards.rs`.
  - Recovered 26 Chronicle Cave floors/312 hotspots/524 battles/1895 wave tables/180 `CAVE_PIGS` + `Battle::new_chronicle_cave` + `Screen::ChronicleCave` UI, 7 weekly dungeons/5 `DUNGEON_PIGS` + `Battle::new_daily_dungeon` + `Screen::DailyDungeons` UI, 100 `PowerLevel` rows/31-day `DailyLoginGifts` (`schedules.rs`), and 111 PvP objectives/484 Banner items/11 Mini-Campaigns (`arena_events.rs`).
  - Enforced NPC guest class exclusions (`is_npc_guest_class`) alongside `ALL`/`bird_*`/`class_*` mastery scopes, 6 `star_rewards` milestones, and 40 Mighty Eagle Dojo offers in `crates/epic-core/src/mastery.rs` and `scoring.rs`.
  - Recovered `CraftingRecipeBalancingData` (`148`), `ResourceCostPerLevelBalancingData` (`528`), `CraftingItemBalancingData` (`33`), `GetQuality`/`QualityStrategy` (`41460`/`41461`), `GenerateScrapLoot` (`41465`), `ScrapEquipment` (`41466`), `GetScrapResultFactor` (`41468`), `ExecuteRerollCost`/`RerollItemQuality` (`41456`/`41464`), and Forge/Cauldron `1..3` upgrades (`125`/`700` LC) into `crates/epic-core/src/crafting.rs`, `inventory.rs`, `resources.rs`, and `crates/epic-client/src/main.rs`.
  - Recovered `ALL`/`bird_*`/`class_*` mastery scopes, all 6 `star_rewards` milestone claims, and 40 Mighty Eagle Dojo offers (`Profile::buy_dojo_mastery`) into `crates/epic-core/src/mastery.rs`, `scoring.rs`, `victory_rewards.rs`, and Camp UI.
  - Recovered all 26 Chronicle Cave floors/312 hotspots/524 battles/1895 wave tables (`chronicle_cave.rs`) and 7 weekly dungeons, 100 `PowerLevelBalancingData` rows, and 31-day `DailyLoginGifts` (`schedules.rs`).
- **Constraints**:
  - English-only localization.
  - Do not work on sound effects.
- **Next**:
  - Remaining `RECONSTRUCTION.json` `next_work` (client UI/scene layout parity, auxiliary modes, fractional stat precision).
