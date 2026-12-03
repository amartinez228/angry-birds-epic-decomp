"""Verify victory-star gain curves and bindings against original Unity5.6 assets."""
import hashlib
import json
import struct

from recover_art import ROOT, Extractor
from recover_audio import sound_manager
from recover_characters import Scene, Reader, count
from recover_projectiles import game_object
from recover_animations import clip


def sha256(data):
    return hashlib.sha256(data).hexdigest()


def recover():
    scene = Scene(Extractor())
    source = 'sharedassets10.assets'
    clip_kind, clip_data = scene.file(source)[0][2]
    if clip_kind != 74:
        raise ValueError('Expected original star AnimationClip')
    parsed = clip(clip_data)
    if (parsed['name'], parsed['max_key_time'], parsed['wrap_mode']) != ('Star_Gained', 1.0, 1):
        raise ValueError('Unexpected original star gain clip')
    if parsed['events'] or parsed['pointer_curves']:
        raise ValueError('Unexpected star gain events or pointer curves')
    if any(entries for kind, entries in parsed['curves'].items() if kind not in ('scale', 'float')):
        raise ValueError('Unsupported star gain curve type')
    scales = parsed['curves']['scale']
    floats = parsed['curves']['float']
    if len(scales) != 1 or scales[0]['path'] != '':
        raise ValueError('Expected one root star scale curve')
    if len(floats) != 1 or (floats[0]['path'], floats[0]['attribute']) != ('Star', '_Saturation'):
        raise ValueError('Expected original star saturation curve')

    visual_path = ROOT / 'content/victory-stars.json'
    visual = json.loads(visual_path.read_text(encoding='utf-8'))
    channels = []
    for name, curve, axis in [('gain_x', scales[0], 0), ('gain_y', scales[0], 1),
                               ('saturation', floats[0], 0)]:
        keys = [[key['time'], key['value'][axis], key['in_slope'][axis], key['out_slope'][axis]]
                for key in curve['keys']]
        matches = [channel for channel in visual['channels'] if channel['key'] == name]
        if len(matches) != 1 or matches[0]['keys'] != keys:
            raise ValueError('Visual reference differs from original star gain channel: ' + name)
        channels.append(dict(key=name, path=curve['path'], keys=keys,
                             matches_visual_reference=True))

    kind, controller = scene.file('level10')[0][1019]
    if kind != 114:
        raise ValueError('Expected original result controller')
    owners = []
    for position, animation_id, owner_id, owner_name in [
            (408, 630, 28, 'Star_1'), (420, 627, 7, 'Star_2'), (432, 631, 31, 'Star_3')]:
        if struct.unpack_from('<iq', controller, position) != (0, animation_id):
            raise ValueError('Unexpected ordered star Animation reference')
        kind, animation = scene.file('level10')[0][animation_id]
        if kind != 111 or struct.unpack_from('<iq', animation) != (0, owner_id):
            raise ValueError('Unexpected star Animation owner')
        owner = game_object(scene, 'level10', (0, owner_id))
        if owner[2] != owner_name or (0, animation_id) not in owner[3]:
            raise ValueError('Star GameObject must own its Animation')
        reader = Reader(animation, 16)
        default = reader.unpack('<iq')
        references = [reader.unpack('<iq') for _ in range(count(reader, 100))]
        if scene.resolve('level10', default, 74)[:2] != (source, 2):
            raise ValueError('Star Animation must default to Star_Gained')
        if not any(scene.resolve('level10', ref, 74)[:2] == (source, 2)
                   for ref in references if ref[1]):
            raise ValueError('Star Animation must reference Star_Gained')
        owners.append(dict(source='level10', animation_id=animation_id,
                           animation_sha256=sha256(animation), game_object=owner_id,
                           game_object_name=owner_name, controller_pointer_offset=position))

    manager_data = scene.file('level1')[0][111][1]
    original_sounds = sound_manager(manager_data)['sounds']
    catalog = json.loads((ROOT / 'content/audio.json').read_text(encoding='utf-8'))
    clips = {entry['sha256']: entry for entry in catalog['clips']}
    sounds = []
    for identifier in ['UI_Star_1', 'UI_Star_2', 'UI_Star_3']:
        original = next(sound for sound in original_sounds if sound['id'] == identifier)
        recovered = next(sound for sound in catalog['sounds'] if sound['id'] == identifier)
        parameters = [list(parameter) for parameter in original['parameters']]
        if (original['muted'] or parameters != [[1, 0.0]] or original['volume'] != 1.0
                or original['asset_names'] != recovered['asset_names']):
            raise ValueError('Unexpected original star sound configuration')
        if len(recovered['clips']) != 1:
            raise ValueError('Expected one original star sound clip')
        sound_clip = clips[recovered['clips'][0]]
        sounds.append(dict(id=identifier, gain=original['volume'], channel=original['channel'],
                           parameters=parameters, asset_names=original['asset_names'],
                           clip_sha256=sound_clip['sha256'], frames=sound_clip['sample_count'],
                           sample_rate=sound_clip['sample_rate'],
                           runtime_status='Original cue configuration verified against the audio catalog.'))

    return dict(source_build='com.rovio.gold 3.0.27463.4821',
                clip=dict(source=source, path_id=2, name=parsed['name'], duration=parsed['max_key_time'],
                          wrap=parsed['wrap_mode'], sha256=sha256(clip_data)),
                controller=dict(source='level10', path_id=1019, sha256=sha256(controller)),
                owners=owners, channels=channels, sounds=sounds,
                sound_manager=dict(source='level1', path_id=111, sha256=sha256(manager_data)),
                limitations=['Native star trigger timing and frame-quantized playback require separate recovery.',
                             'Curve equality preserves separate original Unity5.6 and Unity6 visual provenance.',
                             'Sound configurations are recorded for future routing; this recovery packs no audio.'])


if __name__ == '__main__':
    manifest = recover()
    (ROOT / 'content/star-gain-original.json').write_text(
        json.dumps(manifest, indent=2) + '\n', encoding='utf-8')
    print('Verified three original star gain channels, three Animation owners and three sound definitions.')
