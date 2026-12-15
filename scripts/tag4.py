# build "4P" sprite tag (3 x 16x16) from the 1P/2P/3P tags
import sys; sys.path.insert(0,__import__('os').path.dirname(__import__('os').path.abspath(__file__))); from gfx import *
def spr(g,code):
    return [[pix8(g,code*128,y,x&7,x>>3) for x in range(16)] for y in range(16)]
def tag(g,base):
    t=[spr(g,base+i) for i in range(3)]
    return [[t[x//16][y][x%16] for x in range(48)] for y in range(16)]
def bg(x,y): return min(9,(x+y-2)//3)
def build(g):
    a,b,c=tag(g,0x575d),tag(g,0x576d),tag(g,0x577d)
    out=[r[:] for r in c]
    diff=set((x,y) for y in range(16) for x in range(48) if not (a[y][x]==b[y][x]==c[y][x]))
    for (x,y) in diff: out[y][x]=bg(x,y)
    for y in range(2,14):
        for x in range(12,25):
            if out[y][x]>9: out[y][x]=bg(x,y)
    # 4 glyph (fill rows 3..12)
    F=["....###.",
       "...####.",
       "..#####.",
       ".###.##.",
       "###..##.",
       "#########",
       "#########",
       "....###.",
       "....###.",
       "....###."]
    fill=set()
    for r,row in enumerate(F):
        y=3+r; sh=(9-r)//2
        for i,ch in enumerate(row):
            if ch=="#": fill.add((14+i+sh,y))
    outl=set()
    for (x,y) in fill:
        for dx in (-1,0,1):
            for dy in (-1,0,1):
                p=(x+dx,y+dy)
                if p not in fill and 2<=p[1]<=13: outl.add(p)
    shadow=set((x+1,y+1) for (x,y) in outl|fill)-fill-outl
    for (x,y) in shadow:
        if 2<=y<=13: out[y][x]=0x8
    for (x,y) in outl: out[y][x]=0xe
    for (x,y) in fill: out[y][x]=0xd
    return out,diff
def apply(g,code=0x1fb):
    out,_=build(g)
    for t in range(3):
        for y in range(16):
            for x in range(16):
                put8(g,(code+t)*128,y,x&7,x>>3,out[y][t*16+x])
if __name__=='__main__':
    g=load()
    a=tag(g,0x575d)
    # check bg formula on 1P non-glyph
    bad=sum(1 for y in range(2,14) for x in range(1,12) if a[y][x]!=bg(x,y))
    print('bg mismatches in x<12:',bad)
    out,diff=build(g)
    for r in out: print(''.join('%x'%v for v in r))
