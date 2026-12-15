import sys
v=open(sys.argv[1],'rb').read()
r0,r1=int(sys.argv[2]),int(sys.argv[3]); c0,c1=(int(sys.argv[4]),int(sys.argv[5])) if len(sys.argv)>5 else (0,48)
base=0x8000
for row in range(r0,r1+1):
    out=[]
    for col in range(c0,c1):
        i=(row&0x1f)+((col&0x3f)<<5)+((row&0x20)<<6)
        a=base+i*4
        t=(v[a]<<8)|v[a+1]; at=(v[a+2]<<8)|v[a+3]
        out.append(f"{t:03x}" if '-a' not in sys.argv else f"{t:03x}/{at:02x}")
    print(f"{row:2d} "+' '.join(out))
