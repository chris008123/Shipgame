"""Draws the art the sprite pack does not include: house interiors, a soft
light, a shadow, and the glowing-eye layer for Shades. Needs Pillow.
Run from the project folder: python tools/make_art.py"""
import os
from PIL import Image, ImageDraw
OUT='Assets/Sprites/Interior'; os.makedirs(OUT,exist_ok=True); os.makedirs('Assets/Sprites/Effects',exist_ok=True)
INK='#12142a'; W1,W2,W3,W4='#4a3038','#6e4a42','#92664c','#b88858'
def new(w,h): i=Image.new('RGBA',(w,h)); return i,ImageDraw.Draw(i)
def save(i,n,d=OUT): i.save(f'{d}/{n}.png')
def box(d,x,y,w,h,f,hi=None,lo=None):
    d.rectangle((x,y,x+w-1,y+h-1),f,INK)
    if hi: d.line((x+1,y+1,x+w-2,y+1),hi)
    if lo: d.line((x+1,y+h-2,x+w-2,y+h-2),lo)
def table(w,h=30,top=16):
    i,d=new(w,h)
    for x in (3,w-8): box(d,x,top-2,5,h-top+2,W2)
    box(d,0,h-top-10 if False else 4,w,top,W3,W4,W1)
    for y in (9,14): d.line((3,y,w-4,y),W2)
    return i,d
# tileset: floor x2, wall upper, wall lower
i,d=new(64,16)
for k in range(2):
    x=k*16; d.rectangle((x,0,x+15,15),W2)
    for y in (0,8): d.line((x,y,x+15,y),W3); d.line((x,y+7,x+15,y+7),W1)
    j=5+k*6; d.line((x+j,0,x+j,7),W1); d.line((x+(j+7)%16,8,x+(j+7)%16,15),W1)
d.rectangle((32,0,47,15),'#b3a394'); d.rectangle((32,0,47,3),W2); d.line((32,4,47,4),W1)
for x,y in ((35,8),(42,11),(39,13)): d.line((x,y,x+2,y),'#9c8c84')
d.rectangle((48,0,63,15),'#a59488'); d.rectangle((48,8,63,15),W2); d.line((48,8,63,8),W4); d.line((48,15,63,15),INK)
for x in (48,56): d.line((x,9,x,14),W1)
save(i,'interior_tiles','Assets/Tilesets')
i,d=new(32,48); box(d,0,0,32,14,W3,W4,W1); box(d,1,12,30,32,'#8c3a4c','#b85460','#6a2a40'); box(d,4,14,24,10,'#e4dcd0','#ffffff','#b8b0b8'); d.line((2,28,29,28),'#b85460'); box(d,0,41,32,7,W3,W4); save(i,'bed')
i,d=table(22,28,12); save(i,'nightstand')
i,d=table(48); d.polygon((18,6,29,5,31,14,20,15),'#efe6cf',INK); d.line((21,9,27,8),'#8a7a78'); d.line((22,11,28,10),'#8a7a78'); save(i,'table_note')
i,d=table(52)
for x in (5,20,35): d.ellipse((x,3,x+12,12),'#c88a48',INK); d.line((x+4,5,x+3,9),'#e8b870'); d.line((x+8,5,x+7,9),'#e8b870')
d.ellipse((40,6,43,9),'#92603a'); save(i,'table_bread')
i,d=table(48); d.polygon((12,5,24,7,24,16,12,14),'#e8dcc0',INK); d.polygon((24,7,36,5,36,14,24,16),'#d8c8a8',INK)
for y in (8,10,12): d.line((14,y,21,y+1),'#8a7a78'); d.line((27,y+1,34,y),'#8a7a78')
save(i,'table_ledger')
i,d=table(60); box(d,6,1,8,12,'#5b7f9a','#8fb4c8'); d.rectangle((8,0,11,1),INK); box(d,20,7,12,7,'#b0b4c0','#e0e4ec'); d.polygon((38,6,52,4,55,12,42,14),'#a85058',INK); save(i,'bench')
i,d=new(40,48); box(d,0,6,40,42,'#5b627a','#7c86a0','#3e4460'); box(d,24,0,10,8,'#5b627a','#7c86a0'); d.pieslice((8,18,31,48),180,360,INK); d.rectangle((8,33,31,42),INK)
for x,y in ((13,37),(19,35),(25,38)): d.rectangle((x,y,x+2,y+3),'#a84a38')
for y in (14,24): d.line((2,y,7,y),'#3e4460'); d.line((32,y,37,y),'#3e4460')
save(i,'oven')
i,d=new(36,50); box(d,0,0,36,50,W2,W4,W1); cols=['#8c3a4c','#3c5c84','#48705c','#b88858','#5c4878']
for s,y in enumerate((4,19,34)):
    d.rectangle((3,y,32,y+11),INK)
    for k in range(7):
        if (k+s)%6!=4: d.rectangle((4+k*4,y+2+(k*s)%3,6+k*4,y+11),cols[(k+s*2)%5])
save(i,'shelf')
i,d=new(36,30)
for x,y in ((16,6),(1,3)):
    d.rounded_rectangle((x,y,x+18,y+23),5,'#cfc2a8',INK); d.line((x+5,y+4,x+13,y+4),'#8a7a78'); d.line((x+4,y+9,x+4,y+18),'#e8dcc4')
save(i,'flour_sacks')
i,d=new(22,14); box(d,0,0,22,7,W3,W4)
for x in (4,10,16): d.line((x,5,x,10),'#aeb6cc'); d.point((x+1,10),'#aeb6cc')
save(i,'key_hooks')
i,d=new(26,12); box(d,0,0,26,12,W4,'#d8ac78',W3); d.point([(3,3),(22,3),(3,8),(22,8)],INK); save(i,'floorboard')
i,d=new(32,14); box(d,0,0,32,14,'#4c5c84','#7084a8','#38456c')
for x in range(5,28,5): d.line((x,4,x,9),'#7084a8')
save(i,'doormat')
i,d=new(72,44); d.rounded_rectangle((0,0,71,43),4,'#6a2f48',INK); d.rounded_rectangle((4,4,67,39),3,'#7f3c50','#b88858'); d.polygon((36,10,56,22,36,34,16,22),'#6a2f48','#b88858'); save(i,'rug')
i,d=new(24,22); box(d,0,0,24,22,W3,W4,W1); d.rectangle((3,3,20,18),'#263a62'); d.line((12,3,12,18),W1); d.line((3,11,20,11),W1); d.line((5,8,8,5),'#48689a'); save(i,'window')
# effects
n=192; i=Image.new('RGBA',(n,n)); px=i.load()
for y in range(n):
    for x in range(n):
        r=min(1,((x-n/2+.5)**2+(y-n/2+.5)**2)**.5/(n/2)); px[x,y]=(255,255,255,round(255*(1-r*r)**2))
bg=Image.new('RGBA',(n,n),(0,0,0,255)); bg.alpha_composite(i); save(bg,'light','Assets/Sprites/Effects')
i,d=new(32,12); d.ellipse((0,0,31,11),(12,14,34,110)); save(i,'shadow','Assets/Sprites/Effects')
for who in ('baker','child','elder','eli','grandmother'):
    a=Image.open(f'Assets/Sprites/Characters/shade_{who}.png').convert('RGBA'); e=Image.new('RGBA',a.size)
    for y in range(a.height):
        for x in range(a.width):
            p=a.getpixel((x,y))
            if p[3] and sum(p[:3])>450: e.putpixel((x,y),p)
    save(e,f'shade_{who}_eyes','Assets/Sprites/Characters')
