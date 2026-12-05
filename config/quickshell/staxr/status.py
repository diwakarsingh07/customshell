import datetime
import json
import re
import shutil
import subprocess
import time
from pathlib import Path


def counters():
    fields = list(map(int, Path('/proc/stat').read_text().splitlines()[0].split()[1:9]))
    return sum(fields), fields[3] + fields[4]


def volume():
    if shutil.which('wpctl'):
        try:
            result = subprocess.run(['wpctl', 'get-volume', '@DEFAULT_AUDIO_SINK@'],
                                    capture_output=True, text=True, timeout=0.4)
            match = re.search(r'Volume: ([0-9.]+)', result.stdout)
            if match:
                return 0 if 'MUTED' in result.stdout else min(100, round(float(match[1]) * 100))
        except subprocess.TimeoutExpired:
            pass
    return -1


def brightness():
    if shutil.which('brightnessctl'):
        try:
            result = subprocess.run(['brightnessctl', '-m'], capture_output=True, text=True, timeout=0.4)
            match = re.search(r',(\d+)%,', result.stdout)
            if match:
                return int(match[1])
        except subprocess.TimeoutExpired:
            pass
    return -1


start, idle = counters()
time.sleep(0.12)
end, idle_end = counters()
memory = {line.split(':')[0]: int(line.split()[1]) for line in
          Path('/proc/meminfo').read_text().splitlines() if line.endswith('kB')}
print(json.dumps(dict(CPU=round(100*(1-(idle_end-idle)/max(1,end-start))),
                      RAM=round(100*(1-memory['MemAvailable']/memory['MemTotal'])),
                      VOL=volume(), LUX=brightness(), time=datetime.datetime.now().strftime('%H:%M'))))
