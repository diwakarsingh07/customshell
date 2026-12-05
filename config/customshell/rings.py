from pathlib import Path

memory = {line.split(':')[0]: int(line.split()[1]) for line in
          Path('/proc/meminfo').read_text().splitlines() if line.endswith('kB')}
used = 1 - memory['MemAvailable'] / memory['MemTotal']
filled = round(used * 8)
print('RAM  ' + '●' * filled + '○' * (8 - filled) + f'  {used:.0%}')
