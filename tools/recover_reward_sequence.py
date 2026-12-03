"""Recover original Unity5.6 wheel curves, separate from the visual reference."""
import hashlib
import json
import math
import struct

from recover_art import ROOT, Extractor
from recover_characters import Scene, Reader, count
from recover_projectiles import game_object
from recover_animations import clip
from recover_ui_motion import literal


def recover():
    scene = Scene(Extractor())
    controller_kind, controller = scene.file('level10')[0][1019]
    if controller_kind != 114 or struct.unpack_from('<iq', controller, 192) != (0, 635):
        raise ValueError('Result controller must bind the spinning Animation')
    reward_animations = [struct.unpack_from('<iq', controller, at) for at in (208, 220, 232)]
    if reward_animations != [(0, 642), (0, 656), (0, 643)]:
        raise ValueError('Unexpected earned reward Animation bindings')
    clips = []
    for phase, identifier, animation_id, owner_id in [
            ('start', 7, 635, 84), ('end', 3, 635, 84), ('gain', 4, 642, 139)]:
        source = 'sharedassets10.assets'
        kind, data = scene.file(source)[0][identifier]
        if kind != 74:
            raise ValueError('Expected original AnimationClip')
        parsed = clip(data)
        records = scene.file('level10')[0]
        k, animation = records[animation_id]
        if k != 111 or struct.unpack_from('<iq', animation) != (0, owner_id) or animation[12:16] != b'\x01\0\0\0':
            raise ValueError('Unexpected wheel Animation owner')
        owner = game_object(scene, 'level10', (0, owner_id))
        if (0, animation_id) not in owner[3]:
            raise ValueError('Animation absent from owner component list')
        reader = Reader(animation, 16)
        refs = [reader.unpack('<iq')]
        refs += [reader.unpack('<iq') for _ in range(count(reader, 100))]
        if reader.read(12) != bytes(12) or reader.pos != len(animation):
            raise ValueError('Unexpected Animation wrap/autoplay/physics/culling flags')
        if not any(scene.resolve('level10', ref, 74)[:2] == (source, identifier)
                   for ref in refs if ref[1]):
            raise ValueError('Original Animation does not reference selected clip')
        curves = []
        for category, entries in parsed['curves'].items():
            if category not in ('rotation', 'float') and entries:
                raise ValueError('Unimplemented wheel curve type')
            for entry in entries:
                axes = [(2, 'rotation.z'), (3, 'rotation.w')] if category == 'rotation' else [(0, entry['attribute'])]
                if category == 'rotation' and any(any(k[field][i] != 0 for field in ('value', 'in_slope', 'out_slope') for i in (0, 1)) for k in entry['keys']):
                    raise ValueError('Wheel rotation must stay in its authored plane')
                for index, prop in axes:
                    keys = [[k['time'], k['value'][index], k['in_slope'][index], k['out_slope'][index]] for k in entry['keys']]
                    if not all(all(isinstance(x, (int, float)) and math.isfinite(x) for x in key) for key in keys):
                        raise ValueError('Nonfinite original wheel curve')
                    curves.append(dict(path=entry['path'], property=prop, keys=keys))
        if parsed['events'] or parsed['wrap_mode'] != 1:
            raise ValueError('Unexpected wheel event/wrap behavior')
        if phase == 'gain' and curves[0]['keys'] != curves[1]['keys']:
            raise ValueError('Highlight halves need separate sampling if their curves differ')
        if phase == 'gain':
            for ref in reward_animations:
                _, _, other = scene.resolve('level10', ref, 111)
                r = Reader(other, 16)
                refs = [r.unpack('<iq')]
                refs += [r.unpack('<iq') for _ in range(count(r, 100))]
                if not any(scene.resolve('level10', p, 74)[:2] == (source, identifier) for p in refs if p[1]):
                    raise ValueError('All earned reward Animations must share the gained clip')
        clips.append(dict(phase=phase, source=source, path_id=identifier, name=parsed['name'],
                          sha256=hashlib.sha256(data).hexdigest(), animation_component=animation_id,
                          owner_id=owner_id, owner_name=owner[2], duration=parsed['max_key_time'],
                          wrap=parsed['wrap_mode'], curves=curves))
    pacing = json.loads((ROOT/'content/pacing.json').read_text(encoding='utf-8'))
    report = dict(source_build='com.rovio.gold 3.0.27463.4821', clips=clips,
                  controller=dict(source='level10', path_id=1019, sha256=hashlib.sha256(controller).hexdigest(),
                                  spinning_animation=635, reward_animations=[list(p) for p in reward_animations]),
                  reward_wait=pacing['values']['m_TimeForShowRewardWheel'],
                  native_method=43664,
                  order=['start', 'end', 'half_reward_wait', 'prize_sound_and_concurrent_gain', 'reward_wait', 'ready'],
                  limitations=['Frame-quantized coroutine resumption is represented by continuous presentation time.',
                               'Receipt geometry/camera and full confirmed-crafting sequence remain adapted.'])
    rust = ['// Generated by tools/recover_reward_sequence.py from original Unity5.6 assets.']
    for c in clips:
        rust.append('const '+c['phase'].upper()+'_DURATION: f32 = '+literal(c['duration'])+';')
    rust += ['#[allow(clippy::excessive_precision)]', '#[rustfmt::skip]', 'static ORIGINAL_CURVES: &[Curve] = &[']
    for c in clips:
        for curve in c['curves']:
            keys = ', '.join('['+', '.join(literal(v) for v in key)+']' for key in curve['keys'])
            rust.append('    Curve { clip: '+json.dumps(c['phase'])+', path: '+json.dumps(curve['path'])+', property: '+json.dumps(curve['property'])+', keys: &['+keys+'] },')
    return report, '\n'.join(rust+ ['];', ''])


if __name__ == '__main__':
    report, rust = recover()
    (ROOT/'content/reward-sequence.json').write_text(json.dumps(report, indent=2)+'\n', encoding='utf-8')
    (ROOT/'crates/epic-client/src/reward_sequence_generated.rs').write_text(rust, encoding='utf-8')
    print('Recovered original wheel sequence:', [(c['phase'], c['duration']) for c in report['clips']])
