# builds 24x16 pixel art for the "4" digit of the "nP" panel logo
import sys; sys.path.insert(0,__import__('os').path.dirname(__import__('os').path.abspath(__file__))); from gfx import *
ART=[
"........d66d",
".......d666d",
"......d6666d",
".....d66d66d",
"....d66dd66d",
"...d66d.d66d",
"..d66d..d66d",
".d666dddd66dd",
"d666666666666d",
"ddddddddd66ddd",
"........d66d",
"........d66d",
"........d66d",
"........dddd",
]
def build(g_ref):
    # background from the "1" tiles: rows 4..10 band color 7, else f
    W,H=24,16
    px=[[0xf if not (4<=y<=10) else 0x7 for x in range(W)] for y in range(H)]
    # band edges as in reference: copy columns 0..7 of tile fa8/fb8 left half? just use plain band
    glyph={}
    for y,row in enumerate(ART):
        yy=y+1
        sh=(14-yy)//3
        for x,ch in enumerate(row):
            if ch=='.': continue
            xx=x+4+sh
            glyph[(xx,yy)]=ch
    # shadow
    for (x,y),ch in list(glyph.items()):
        s=(x+1,y+1)
        if s not in glyph and 0<=s[0]<W and s[1]<H and 4<=s[1]<=10:
            px[s[1]][s[0]]=0x8
    for (x,y),ch in glyph.items():
        px[y][x]={'d':0xd,'6':0x6}[ch]
    return px
if __name__=='__main__':
    g=load(); p=build(g)
    for r in p: print(''.join('%x'%c for c in r))
