"""Check real Windows SFX voice acceptance/completion beside active music.

Effects use silent PCM in this diagnostic; music may briefly be audible.
Native API acceptance does not establish physical speaker audibility or FMOD parity.
"""
import json
import os
from pathlib import Path
import subprocess
import sys
import time

ROOT = Path(__file__).resolve().parents[1]


def main():
    if os.name != 'nt' and sys.platform != 'darwin':
        raise RuntimeError('Desktop SFX backend check requires Windows or macOS')
    directory = ROOT / 'analysis' / ('smoke-sfx-' + str(time.time_ns()))
    directory.mkdir(parents=True)
    options = {}
    if os.name == 'nt':
        startup = subprocess.STARTUPINFO()
        startup.dwFlags |= subprocess.STARTF_USESHOWWINDOW
        startup.wShowWindow = subprocess.SW_HIDE
        options['startupinfo'] = startup
    binary = ROOT / 'target/release' / ('epic-client.exe' if os.name == 'nt' else 'epic-client')
    result = subprocess.run([str(binary), '--check-sfx'],
                            cwd=directory, capture_output=True, timeout=15, **options)
    output = result.stdout.decode(errors='replace')
    (directory / 'backend.txt').write_text(output + result.stderr.decode(errors='replace'), encoding='utf-8')
    sounds = json.loads((ROOT / 'content/sfx-runtime.json').read_text(encoding='utf-8'))['sounds']
    for sound in sounds:
        if sound['id'] not in ['UI_Gen_Button_Pressed', 'UI_Gen_Button_Released', 'Character_Red_Attack_1',
                               'UI_Combat_WheelOfFortune_Enter', 'ui_combat_wheeloffortune_01',
                               'ui_combat_wheeloffortune_basicprize_01', 'ui_combat_wheeloffortune_mainprize_01']:
            continue
        assert f'{sound["id"]}: accepted' in output, output
    assert 'Music and independent SFX buffers: accepted' in output, output
    assert 'SFX concurrent completion and cleanup: passed' in output, output
    assert result.returncode == 0 and not result.stderr, output
    assert not (directory / 'local.data').exists(), 'Audio check wrote player preferences'
    print('PASS: button, Red attack and all four reward cues accepted as independent native voices beside music.')
    print('PASS: buffers completed, native cleanup succeeded, and no player save was created.')
    print('Evidence:', directory)


if __name__ == '__main__':
    main()
