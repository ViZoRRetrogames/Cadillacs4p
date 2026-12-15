# ViZoR logo -> 40x40 scroll1 tiles (5x5) at codes 0x3a0.., 15 colours + transparent
from PIL import Image
import sys; sys.path.insert(0,__import__('os').path.dirname(__import__('os').path.abspath(__file__))); from gfx import *
CODE=0x3a0; N=5; SZ=N*8
FONT={'V':["X...X","X...X","X...X","X...X",".X.X.",".X.X.","..X.."],
      'I':["XXX",".X.",".X.",".X.",".X.",".X.","XXX"],
      'Z':["XXXXX","....X","...X.","..X..",".X...","X....","XXXXX"],
      'O':[".XXX.","X...X","X...X","X...X","X...X","X...X",".XXX."],
      'R':["XXXX.","X...X","X...X","XXXX.","X.X..","X..X.","X...X"]}
# hand-drawn pixel version of the ViZoR logo (v0.6): the automatic downscale was unreadable
def prepare():
    T=15; K,W,B,P,G,D=0,1,2,3,4,5
    px=[[T]*SZ for _ in range(SZ)]
    c=(SZ-1)/2
    for y in range(SZ):
        for x in range(SZ):
            r=((x-c)**2+(y-c)**2)**0.5
            if r<=c+0.3:
                px[y][x]=K if r<c-2.6 else (B if x<SZ/2 else P)
    def rect(x0,y0,x1,y1,v):
        for y in range(y0,y1+1):
            for x in range(x0,x1+1): px[y][x]=v
    # console tower
    rect(9,7,16,20,W); rect(14,6,16,6,W); rect(13,7,13,20,G); rect(15,7,15,20,G)
    rect(8,20,17,21,W); rect(10,11,12,11,D)
    # lock: shackle + body with pad
    for y in range(9,15):
        for x in range(21,30):
            r=((x-25)**2+((y-13)*1.1)**2)**0.5
            if 2.2<=r<=4.0 and y<=13: px[y][x]=W
    rect(21,13,22,14,W); rect(28,13,29,14,W)
    rect(20,14,30,21,W)
    rect(22,17,24,17,K); rect(23,16,23,18,K)
    px[16][27]=K; px[18][27]=K; px[17][26]=K; px[17][28]=K
    # VIZOR
    x=7
    for ch in "VIZOR":
        g=FONT[ch]
        for yy,row in enumerate(g):
            for xx,cc in enumerate(row):
                if cc=='X': px[24+yy][x+xx]=W
        x+=len(g[0])+1
    # small "hacks & retro" underline
    rect(11,33,28,33,G)
    cols=[0xf000,0xffff,0xf0ae,0xfe07,0xfbbb,0xf666]+[0xf000]*9+[0xf000]
    return px,cols
def apply(g):
    px,cols=prepare()
    for ty in range(N):
        for tx in range(N):
            code=CODE+ty*N+tx
            for y in range(8):
                for x in range(8):
                    for half in (0,1):
                        put8(g,code*64,y,x,half,px[ty*8+y][tx*8+x])
if __name__=='__main__':
    px,cols=prepare()
    print(','.join('0x%04x'%c for c in cols))
    im=Image.new('RGB',(SZ,SZ))
    for y in range(SZ):
        for x in range(SZ):
            c=cols[px[y][x]] if px[y][x]!=15 else 0x0080
            im.putpixel((x,y),(((c>>8)&15)*17,((c>>4)&15)*17,(c&15)*17))
    im.resize((SZ*6,SZ*6),Image.NEAREST).save('vlogo_prev.png')
