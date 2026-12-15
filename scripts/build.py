import sys
src=sys.argv[1]; out=sys.argv[2]
data=bytearray()
for f in ['cde_23a.8f','cde_22a.7f','cde_21a.6f']:
    b=open(src+'/'+f,'rb').read()
    s=bytearray(len(b)); s[0::2]=b[1::2]; s[1::2]=b[0::2]
    data+=s
open(out,'wb').write(data)
