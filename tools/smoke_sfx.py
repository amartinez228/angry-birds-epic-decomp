"""Check real Windows SFX voice acceptance/completion beside active music.

Effects use silent PCM in this diagnostic; music may briefly be audible.
Native API acceptance does not establish physical speaker audibility or FMOD parity.
"""
import json
import os
from pathlib import Path
import subprocess
import time

ROOT = Path(__file__).resolve().parents[1]


def main():
    if os.name != 'nt':
        raise RuntimeError('Initial SFX backend requires Windows')
    directory = ROOT / 'analysis' / ('smoke-sfx-' + str(time.time_ns()))
    directory.mkdir(parents=True)
    startup = subprocess.STARTUPINFO()
    startup.dwFlags |= subprocess.STARTF_USESHOWWINDOW
    startup.wShowWindow = subprocess.SW_HIDE
    result = subprocess.run([str(ROOT / 'target/release/epic-client.exe'), '--check-sfx'],
                            cwd=directory, capture_output=True, timeout=15, startupinfo=startup)
    output = result.stdout.decode(errors='replace')
    (directory / 'backend.txt').write_text(output + result.stderr.decode(errors='replace'), encoding='utf-8')
    sounds = json.loads((ROOT / 'content/sfx-runtime.json').read_text(encoding='utf-8'))['sounds']
    for sound in sounds:
        assert f'{sound["id"]}: accepted' in output, output
    assert 'Music and independent SFX buffers: accepted' in output, output
    assert 'SFX concurrent completion and cleanup: passed' in output, output
    assert result.returncode == 0 and not result.stderr, output
    assert not (directory / 'local.data').exists(), 'Audio check wrote player preferences'
    print('PASS: both original button cues accepted as independent native voices beside music.')
    print('PASS: buffers completed, native cleanup succeeded, and no player save was created.')
    print('Evidence:', directory)


if __name__ == '__main__':
    main()
