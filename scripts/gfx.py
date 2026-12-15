import os
S=os.environ.get('DINO_SRC','dino_src')+'/'
B0=['cd-1m.3a','cd-3m.5a','cd-2m.4a','cd-4m.6a']; B1=['cd-5m.7a','cd-7m.9a','cd-6m.8a','cd-8m.10a']
def load():
    g=bytearray(0x400000)
    for bank,names in ((0,B0),(1,B1)):
        for k,n in enumerate(names):
            r=open(S+n,'rb').read()
            for i in range(0,len(r),2):
                o=bank*0x200000+(i//2)*8+k*2
                g[o:o+2]=r[i:i+2]
    return g
def save(g,outdir):
    os.makedirs(outdir,exist_ok=True)
    for bank,names in ((0,B0),(1,B1)):
        for k,n in enumerate(names):
            r=bytearray(0x80000)
            for i in range(0,0x80000,2):
                o=bank*0x200000+(i//2)*8+k*2
                r[i:i+2]=g[o:o+2]
            open(os.path.join(outdir,n),'wb').write(r)
def getbit(g,off): return (g[off>>3]>>(7-(off&7)))&1
def setbit(g,off,v):
    m=1<<(7-(off&7))
    if v: g[off>>3]|=m
    else: g[off>>3]&=~m
PL=(24,16,8,0)
def pix8(g,base,row,x,half):  # base byte offset of 8x8 record (64 bytes)
    o=base*8+row*64+half*32+x
    return sum(getbit(g,o+PL[k])<<(3-k) for k in range(4))
def put8(g,base,row,x,half,c):
    o=base*8+row*64+half*32+x
    for k in range(4): setbit(g,o+PL[k],(c>>(3-k))&1)
