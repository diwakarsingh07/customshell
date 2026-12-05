"""Play local feedback and crossfade wallpapers on Hyprland events."""
import os
import socket
import subprocess
import time
from pathlib import Path

assets = Path(__file__).resolve().parent
endpoint = Path(os.environ['XDG_RUNTIME_DIR'], 'hypr',
                os.environ['HYPRLAND_INSTANCE_SIGNATURE'], '.socket2.sock')
player = None


def wallpaper(number):
    image = assets / f'field-{number % 2}.png'
    subprocess.run(['swww', 'img', str(image), '--transition-type', 'fade',
                    '--transition-duration', '0.35'], check=False)


def feedback(event):
    global player
    if player is None or player.poll() is not None:
        player = subprocess.Popen(['pw-play', str(assets / f'{event}.wav')])


while True:
    try:
        with socket.socket(socket.AF_UNIX) as stream:
            stream.connect(str(endpoint))
            wallpaper(1)
            with stream.makefile(encoding='utf-8', errors='replace') as events:
                for line in events:
                    event, _, value = line.rstrip().partition('>>')
                    if event == 'workspacev2':
                        number = value.partition(',')[0]
                        if number.lstrip('-').isdigit():
                            wallpaper(int(number))
                            feedback('workspace')
                    elif event in ('openwindow', 'closewindow'):
                        feedback(event)
    except (ConnectionError, FileNotFoundError):
        pass
    time.sleep(1)
