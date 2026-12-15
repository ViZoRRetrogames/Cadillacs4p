import sys, zipfile
orig=zipfile.ZipFile(sys.argv[1]); new=zipfile.ZipFile(sys.argv[2]); outdir=sys.argv[3]
for n in orig.namelist():
    a=orig.read(n); b=new.read(n)
    recs=[]; i=0
    while i<len(a):
        if a[i]!=b[i]:
            j=i
            while j<len(a) and (a[j]!=b[j] or (j+1<len(a) and a[j+1]!=b[j+1])) and j-i<0xffff: j+=1
            recs.append((i,b[i:j])); i=j
        else: i+=1
    if not recs: continue
    out=bytearray(b'PATCH')
    for off,data in recs:
        out+=off.to_bytes(3,'big')+len(data).to_bytes(2,'big')+data
    out+=b'EOF'
    open(f'{outdir}/{n}.ips','wb').write(out); print(n,len(recs),'records',len(out),'bytes')
