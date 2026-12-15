#!/usr/bin/env python3
"""Apply asm patches to dino 68k program. Patch file format:
   ;@ <hexaddr>   starts a block assembled at that address (overwrites ROM)
   lines of GNU as m68k syntax (motorola-ish with %reg? -> we use --register-prefix-optional)
"""
import sys, subprocess, os, tempfile, re, zipfile, zlib
src_prog, patchfile, outdir, origzip = sys.argv[1:5]
prog = bytearray(open(src_prog,'rb').read())
text = open(patchfile).read()
blocks = []
cur=None
for line in text.split('\n'):
    m = re.match(r'\s*;@\s*([0-9a-fA-F]+)', line)
    if m:
        cur=[int(m.group(1),16),[]]; blocks.append(cur); continue
    if cur is not None: cur[1].append(line)
# collect global symbols (labels in any block) by assembling everything in one file with .org-like sections
tmp=tempfile.mkdtemp()
asm=[]
asm.append('.text')
for i,(addr,lines) in enumerate(blocks):
    asm.append(f'.section .p{i:03d},"ax"')
    asm += lines
open(f'{tmp}/p.s','w').write('\n'.join(asm)+'\n')
lds=['SECTIONS {']
for i,(addr,lines) in enumerate(blocks):
    lds.append(f'  .p{i:03d} 0x{addr:x} : {{ *(.p{i:03d}) }}')
lds.append('}')
open(f'{tmp}/l.ld','w').write('\n'.join(lds)+'\n')
subprocess.check_call(['m68k-linux-gnu-as','-m68000','--register-prefix-optional']+(['--defsym','TESTP4=1'] if os.getenv('TESTP4') else [])+['-o',f'{tmp}/p.o',f'{tmp}/p.s'])
subprocess.check_call(['m68k-linux-gnu-ld','-T',f'{tmp}/l.ld','-o',f'{tmp}/p.elf',f'{tmp}/p.o'])
for i,(addr,lines) in enumerate(blocks):
    subprocess.check_call(['m68k-linux-gnu-objcopy','-O','binary','-j',f'.p{i:03d}',f'{tmp}/p.elf',f'{tmp}/b{i}.bin'])
    b=open(f'{tmp}/b{i}.bin','rb').read()
    prog[addr:addr+len(b)]=b
    print(f'block {addr:06x} len {len(b)}')
os.makedirs(outdir,exist_ok=True)
open(f'{outdir}/prog_patched.bin','wb').write(prog)
# split back into ROMs
names=['cde_23a.8f','cde_22a.7f','cde_21a.6f']
zin=zipfile.ZipFile(origzip)
zout=zipfile.ZipFile(f'{outdir}/dino.zip','w',zipfile.ZIP_DEFLATED)
for n in zin.namelist():
    data=zin.read(n)
    if n in names:
        k=names.index(n); seg=prog[k*0x80000:(k+1)*0x80000]
        s=bytearray(len(seg)); s[0::2]=seg[1::2]; s[1::2]=seg[0::2]; data=bytes(s)
    zout.writestr(n,data)
zout.close()
