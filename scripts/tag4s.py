# in-game "4P" join arrow tag: digit "4" at sprite 0x1fe, copy of the "P" (0x57fe) at 0x1ff
# (kanji font tiles, only used by the Japanese set). Style copied from the "3P" tag (0x57fd).
import sys; sys.path.insert(0,__import__('os').path.dirname(__import__('os').path.abspath(__file__)))
from gfx import *
D=["ffffff......ffff",
   "fffff.aaaaaa.fff",
   "ffff.aa4444a.fff",
   "fff.aa44444a.fff",
   "ff.aa444444a.fff",
   "f.aa44aa444a.fff",
   ".aa44a.a444a.fff",
   ".a44aa.a444aa..f",
   ".a444aaa44444a.f",
   ".a44444444444a.f",
   ".aaaaaaa444aaa.f",
   "f......a444a...f",
   "fffffff.a444a.ff",
   "fffffff.a444a.ff",
   "ffffffff.aaa..ff",
   "fffffffff...ffff"]
def apply(g,code=0x1fe):
    for y in range(16):
        for x in range(16):
            c=D[y][x]; v={'f':0xf,'.':0,'a':0xa,'4':4}[c]
            put8(g,code*128,y,x&7,x>>3,v)
    for y in range(16):
        for x in range(16):
            put8(g,(code+1)*128,y,x&7,x>>3,pix8(g,0x57fe*128,y,x&7,x>>3))
