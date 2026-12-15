# patch graphics ROMs inside a dino.zip: new tiles for "4" panel digit (+ more later)
import sys, zipfile, io
sys.path.insert(0,__import__('os').path.dirname(__import__('os').path.abspath(__file__)))
import gfx, four
zpath=sys.argv[1]
z=zipfile.ZipFile(zpath); files={n:z.read(n) for n in z.namelist()}; z.close()
# build gfx image from zip contents
class Src: pass
g=bytearray(0x400000)
for bank,names in ((0,gfx.B0),(1,gfx.B1)):
    for k,n in enumerate(names):
        r=files[n]
        for i in range(0,len(r),2):
            o=bank*0x200000+(i//2)*8+k*2
            g[o:o+2]=r[i:i+2]
T4=0x3f0
px=four.build(g)
for t in range(6):
    tx=(t%3)*8; ty=(t//3)*8
    for y in range(8):
        for x in range(8):
            for half in (0,1):
                gfx.put8(g,(T4+t)*64,y,x,half,px[ty+y][tx+x])
extra=[m for m in sys.argv[2:]]
for mod in extra:
    __import__(mod).apply(g)
for bank,names in ((0,gfx.B0),(1,gfx.B1)):
    for k,n in enumerate(names):
        r=bytearray(0x80000)
        for i in range(0,0x80000,2):
            o=bank*0x200000+(i//2)*8+k*2
            r[i:i+2]=g[o:o+2]
        files[n]=bytes(r)
zo=zipfile.ZipFile(zpath,'w',zipfile.ZIP_DEFLATED)
for n,d in files.items(): zo.writestr(n,d)
zo.close()
print('gfx patched')
