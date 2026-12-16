#!/usr/bin/env python3
"""Grab a waveform from a Rigol DS1000E series scope (DS1102E) over /dev/usbtmc.

No dependencies beyond Python 3. Saves a CSV in the same layout as the
scope's own export (X,CH1 / Second,Volt) plus a .json with the settings,
and prints the pulse width at 10 / 50 / 90 % of the pulse height.

  sudo python3 rigol_grab.py                     # CH1 -> capture_<time>.csv
  sudo python3 rigol_grab.py -o sel1111          # CH1 -> sel1111.csv
  sudo python3 rigol_grab.py -c 2 -o d2_only     # CH2
  sudo python3 rigol_grab.py --sweep             # prompts you through all 16
                                                 # select settings (ui 2..5)
"""
import argparse, json, os, sys, time

DEV = '/dev/usbtmc0'


class Scope:
    def __init__(self, dev=DEV):
        self.fd = os.open(dev, os.O_RDWR)

    def write(self, cmd):
        os.write(self.fd, (cmd + '\n').encode())
        time.sleep(0.1)          # the DS1000E drops commands sent too quickly

    def read(self, n=10000):
        return os.read(self.fd, n)

    def ask(self, cmd):
        self.write(cmd)
        return self.read(300).decode(errors='replace').strip()

    def askf(self, cmd):
        return float(self.ask(cmd))

    def close(self):
        try:
            self.write(':KEY:FORC')      # give the front panel back
        finally:
            os.close(self.fd)


def read_block(s, cmd):
    """Read an IEEE 488.2 definite-length block (#<n><len><data>)."""
    s.write(cmd)
    buf = b''
    t0 = time.time()
    while True:
        try:
            buf += s.read(10000)
        except TimeoutError:
            pass
        if len(buf) >= 2 and buf[0:1] == b'#':
            nd = int(buf[1:2])
            if len(buf) >= 2 + nd:
                length = int(buf[2:2 + nd])
                if len(buf) >= 2 + nd + length:
                    return buf[2 + nd:2 + nd + length]
        if time.time() - t0 > 10:
            raise RuntimeError('timed out reading waveform (%d bytes so far)' % len(buf))


def capture(s, ch=1):
    chs = 'CHAN%d' % ch
    s.write(':STOP')                     # freeze one acquisition
    s.write(':WAV:POIN:MODE NOR')        # the 600 points on screen
    vscale = s.askf(':%s:SCAL?' % chs)
    voff = s.askf(':%s:OFFS?' % chs)
    tscale = s.askf(':TIM:SCAL?')
    toff = s.askf(':TIM:OFFS?')
    probe = s.ask(':%s:PROB?' % chs)
    raw = read_block(s, ':WAV:DATA? %s' % chs)
    s.write(':RUN')
    # DS1000E byte -> volts (the known formula for this family): the screen is
    # 8 divisions of 25 counts, centre at 125, bytes inverted.
    volts = [((255 - b) - 130.0 - voff / vscale * 25) / 25 * vscale for b in raw]
    n = len(volts)
    # the screen spans 12 divisions of time, centred on the trigger offset
    t = [toff - 6 * tscale + i * (12 * tscale) / n for i in range(n)]
    meta = dict(channel=ch, vscale=vscale, voff=voff, tscale=tscale, toff=toff,
                probe=probe, points=n, idn=s.ask('*IDN?'), when=time.strftime('%Y-%m-%d %H:%M:%S'))
    return t, volts, meta


def widths(t, v):
    """Width of the tallest pulse at 10/50/90 % of (peak - baseline)."""
    base = sorted(v[:max(1, len(v) // 3)])[len(v) // 6]       # median of the first third
    ip = max(range(len(v)), key=lambda i: v[i])
    amp = v[ip] - base
    out = {}
    for f in (0.1, 0.5, 0.9):
        lv = base + f * amp
        a = next((t[i - 1] + (lv - v[i - 1]) / (v[i] - v[i - 1]) * (t[i] - t[i - 1])
                  for i in range(ip, 0, -1) if v[i - 1] < lv <= v[i]), None)
        b = next((t[i] + (v[i] - lv) / (v[i] - v[i + 1]) * (t[i + 1] - t[i])
                  for i in range(ip, len(v) - 1) if v[i] >= lv > v[i + 1]), None)
        out[int(f * 100)] = (b - a) if a is not None and b is not None else None
    return out, base, v[ip]


def save(name, t, v, meta):
    with open(name + '.csv', 'w') as f:
        f.write('X,CH%d,\nSecond,Volt,\n' % meta['channel'])
        for ti, vi in zip(t, v):
            f.write('%.7e,%.5e,\n' % (ti, vi))
    w, base, peak = widths(t, v)
    meta.update(widths_ns={k: (round(x * 1e9, 2) if x else None) for k, x in w.items()},
                baseline=base, peak=peak)
    with open(name + '.json', 'w') as f:
        json.dump(meta, f, indent=1)
    ws = '  '.join('%d%%: %s ns' % (k, '%.1f' % (x * 1e9) if x else '-') for k, x in w.items())
    print('%s.csv  %d points  peak %.2f V  %s' % (name, len(v), peak, ws))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('-c', '--channel', type=int, default=1)
    ap.add_argument('-o', '--out', help='file name without extension')
    ap.add_argument('-d', '--device', default=DEV)
    ap.add_argument('--sweep', action='store_true',
                    help='walk through all 16 settings of the selects on ui 2..5')
    a = ap.parse_args()
    s = Scope(a.device)
    try:
        print(s.ask('*IDN?'))
        if a.sweep:
            for bits in range(16):
                sel = ''.join(str((bits >> k) & 1) for k in range(4))   # ui2 ui3 ui4 ui5
                input('set switches 2,3,4,5 = %s (1 = on), then press Enter ' % ' '.join(sel))
                time.sleep(0.5)
                save('sel' + sel, *capture(s, a.channel))
        else:
            save(a.out or time.strftime('capture_%Y%m%d_%H%M%S'), *capture(s, a.channel))
    finally:
        s.close()


if __name__ == '__main__':
    main()
