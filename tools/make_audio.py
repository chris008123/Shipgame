"""Makes every sound in Assets/Audio from scratch. Needs numpy and ffmpeg.
Run from the project folder: python tools/make_audio.py"""
import os, subprocess, wave
import numpy as np
SR = 32000; OUT = 'Assets/Audio'; TMP = os.environ.get('TEMP', '.')
rng = np.random.default_rng(7)
os.makedirs(OUT, exist_ok=True)

def t(sec): return np.arange(int(SR * sec)) / SR
def note(n): return 440 * 2 ** ((n - 69) / 12)
def env(x, attack, decay): return np.minimum(x / attack, 1) * np.exp(-x / decay)

def noise(sec, low, high):
    """Noise limited to a band of frequencies, with soft edges."""
    n = int(SR * sec); f = np.fft.rfftfreq(n, 1 / SR)
    shape = 1 / (1 + (low / np.maximum(f, 1)) ** 4) / (1 + (f / high) ** 4)
    x = np.fft.irfft(np.fft.rfft(rng.standard_normal(n)) * shape, n)
    return x / np.abs(x).max()

def save(name, x, peak):
    x = x / np.abs(x).max() * peak
    path = os.path.join(TMP, name + '.wav')
    with wave.open(path, 'wb') as w:
        w.setnchannels(1); w.setsampwidth(2); w.setframerate(SR)
        w.writeframes((x * 32767).astype('<i2').tobytes())
    subprocess.run(['ffmpeg', '-y', '-loglevel', 'error', '-i', path, '-c:a', 'libvorbis', '-q:a', '4', f'{OUT}/{name}.ogg'], check=True)
    os.remove(path)

def fade(x, sec=0.01):
    k = int(SR * sec); x = x.copy(); x[:k] *= np.linspace(0, 1, k); x[-k:] *= np.linspace(1, 0, k); return x

# --- Effects ---
x = t(.13); save('step_dirt', fade(noise(.13, 90, 900) * env(x, .004, .03), .003), .35)
save('step_stone', fade(noise(.13, 500, 3200) * env(x, .002, .016) + .5 * np.sin(2*np.pi*190*x) * env(x, .002, .02), .002), .3)
x = t(.04); save('blip', fade(np.sin(2*np.pi*520*x) * env(x, .003, .012), .003), .22)
x = t(1.4); save('chime', fade(sum(np.where(x > d, np.sin(2*np.pi*note(n)*(x-d)) * env(np.maximum(x-d, 0), .004, .35), 0) for n, d in ((76, 0), (81, .1), (88, .2)))), .5)
x = t(.5); creak = np.sin(2*np.pi*np.cumsum(170 + 60*np.sin(9*x))/SR) * (rng.random(len(x)) * .4 + .6)
save('door', fade(creak * np.exp(-((x-.16)/.09)**2) * .4 + noise(.5, 60, 420) * np.where(x > .3, env(np.maximum(x-.3, 0), .003, .05), 0), .01), .5)
x = t(.45); save('paper', fade(noise(.45, 1800, 7000) * (np.exp(-((x-.1)/.05)**2) + .8*np.exp(-((x-.27)/.07)**2)), .01), .28)
x = t(.28); cloth = noise(.28, 250, 1500)
save('cover', fade(cloth * np.exp(-((x-.08)/.06)**2), .01), .35); save('uncover', fade(cloth[::-1] * np.exp(-((x-.13)/.07)**2), .01), .3)
x = t(1.7); save('breath', fade(noise(1.7, 350, 1300) * np.sin(np.pi*np.minimum(x/1.6, 1))**2 * np.exp(-x*.8), .05), .4)
x = t(2.2); save('stone_hum', fade(sum(a*np.sin(2*np.pi*f*x) for f, a in ((110, 1), (165.4, .5), (220.7, .4), (331, .15))) * np.minimum(x/.25, 1) * np.exp(-x/.8), .05), .5)
x = t(1.3); crackle = np.convolve((rng.random(len(x)) < .0022) * rng.random(len(x)), np.exp(-np.arange(300)/50) * rng.standard_normal(300))[:len(x)]
save('brambles', fade((crackle / np.abs(crackle).max() + .35*noise(1.3, 400, 2600)) * np.sin(np.pi*x/1.3), .02), .5)
x = t(2.6); save('seal', fade((noise(2.6, 40, 260) * (1 + .4*np.sin(2*np.pi*7*x)) + .4*np.sin(2*np.pi*48*x)) * np.minimum(x/.3, 1) * np.minimum((2.6-x)/.8, 1), .02), .65)

# --- Music. Notes that ring past the end wrap to the start, so loops are seamless. ---
def place(track, sound, at):
    i = (int(at * SR) + np.arange(len(sound))) % len(track); np.add.at(track, i, sound)

def box(n, volume=1.0):
    x = t(2.6); f = note(n)
    return volume * fade(np.sin(2*np.pi*f*x)*env(x, .003, .7) + .3*np.sin(2*np.pi*f*3.01*x)*env(x, .002, .18) + .12*np.sin(2*np.pi*f*5.4*x)*env(x, .001, .07))

def reed(n, sec):
    x = t(sec + .5); f = note(n); vibrato = 1 + .004*np.sin(2*np.pi*4.6*x)*np.minimum(x/.6, 1)
    phase = 2*np.pi*np.cumsum(f*vibrato)/SR
    return (np.sin(phase) + .25*np.sin(2*phase) + .08*np.sin(3*phase)) * np.minimum(x/.12, 1) * np.minimum((sec+.5-x)/.5, 1)

# Wickmere's theme: (beat, note, length), 16 bars of 3/4.
TUNE = [(0,69,2),(2,72,1),(3,76,2),(5,74,1),(6,72,2),(8,71,1),(9,69,3),(12,65,2),(14,69,1),(15,72,2),(17,71,1),(18,67,2),(20,71,1),(21,71,3),
        (24,69,2),(26,72,1),(27,76,2),(29,77,1),(30,76,2),(32,74,1),(33,72,3),(36,74,2),(38,72,1),(39,71,2),(41,68,1),(42,69,3),(45,69,2)]
BASS = [45,52,45,52, 41,48,43,50, 45,52,41,48, 38,40,45,45]
MISSING = {2, 5, 10, 13, 17, 19, 23, 26}

def music_box(missing, beat):
    track = np.zeros(int(48 * beat * SR))
    for i, (b, n, _) in enumerate(TUNE):
        if not (missing and i in MISSING): place(track, box(n + 12, .8), b * beat)
    for bar, n in enumerate(BASS):
        if missing and bar % 4 == 3: continue
        place(track, box(n + 12, .45), bar * 3 * beat)
        if not missing:
            for k in (1, 2): place(track, box(n + 24, .22), (bar * 3 + k) * beat)
    return track

def wind(sec, low, high, cycles):
    x = t(sec); w = noise(sec, low, high) # made with an FFT, so it already loops
    return w * (.55 + .3*np.sin(2*np.pi*cycles*x/sec) + .15*np.sin(2*np.pi*(2*cycles+1)*x/sec))

def pad(sec, notes):
    x = t(sec); out = 0
    for n in notes:
        for detune in (-.15, .15):
            f = round((note(n) + detune) * sec) / sec # whole number of waves per loop
            out = out + np.sin(2*np.pi*f*x + rng.random()*6)
    return out / len(notes) / 2

save('music_village', music_box(True, .62), .42)
save('music_restored', music_box(False, .5), .45)
save('music_forest', wind(32, 120, 520, 3) * .8 + pad(32, (45, 52, 59)) * .35 * (.6 + .4*np.sin(2*np.pi*t(32)*2/32)), .32)
save('music_shrine', pad(24, (33, 33, 45)) * (.8 + .2*np.sin(2*np.pi*t(24)/24)), .4)
beat = .85; track = wind(48 * beat, 200, 900, 4)[:int(48*beat*SR)] * .22
for b, n, length in TUNE: place(track, reed(n, length * beat * .95) * .5, b * beat)
for _ in range(16): # birds
    at = rng.random() * 48 * beat; f = rng.uniform(2400, 3600)
    for k in range(rng.integers(2, 5)):
        x = t(.09); place(track, .07 * np.sin(2*np.pi*(f*x + 5200*x*x*rng.uniform(-1, 1.5))) * np.sin(np.pi*x/.09), at + k * .13)
save('music_freed', track, .42)
