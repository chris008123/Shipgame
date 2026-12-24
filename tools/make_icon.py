"""Draws the app icons from the lantern sprite. Needs Pillow.
Run from the project folder: python tools/make_icon.py"""
import os
from PIL import Image
OUT = 'Assets/Icon'; os.makedirs(OUT, exist_ok=True)
NIGHT, FLAME = (18, 20, 42), (255, 179, 87)
lantern = Image.open('Assets/Sprites/Items/lantern.png').convert('RGBA')
lantern = lantern.crop(lantern.getbbox())

def glow(size, reach):
    small = Image.new('RGB', (64, 64)); px = small.load()
    for y in range(64):
        for x in range(64):
            r = min(1, ((x - 31.5) ** 2 + (y - 31.5) ** 2) ** .5 / reach); a = (1 - r * r) ** 2 * .6
            px[x, y] = tuple(round(n + (f - n) * a) for n, f in zip(NIGHT, FLAME))
    return small.resize((size, size), Image.NEAREST).convert('RGBA')

def center(canvas, scale):
    big = lantern.resize((lantern.width * scale, lantern.height * scale), Image.NEAREST)
    canvas.alpha_composite(big, ((canvas.width - big.width) // 2, (canvas.height - big.height) // 2)); return canvas

center(glow(512, 32), 12).save(f'{OUT}/icon.png')
center(glow(192, 32), 4).save(f'{OUT}/android_icon.png')
# Android trims adaptive icons, so the picture stays in the middle two thirds.
center(Image.new('RGBA', (432, 432)), 7).save(f'{OUT}/android_foreground.png')
glow(432, 26).save(f'{OUT}/android_background.png')
