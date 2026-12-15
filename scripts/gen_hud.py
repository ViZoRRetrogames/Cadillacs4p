import struct
d=open('prog.bin','rb').read()
def cr(a):
    idx=(a-0x908000)//4
    return (idx>>5)&0x3f, (idx&0x1f)+((idx>>6)&0x20)
def addr(col,row):
    idx=(row&0x1f)+((col&0x3f)<<5)+((row&0x20)<<6)
    return 0x908000+idx*4
COLFIX={0x90a210:1,0x90a208:1}   # message text at col 4 -> col 0 so 11-char texts fit in 12 columns
def slot_addr(p1,slot):
    c,r=cr(p1)
    c=COLFIX.get(p1,c)
    nc=slot*12+(c if c<=11 else c-4)
    return addr(nc,r)
L=lambda t: struct.unpack('>I',d[t:t+4])[0]
out=[]
def newtab(name,p1):
    out.append(f"{name}:\t.long\t"+",".join(f"0x{slot_addr(p1,s):x}" for s in range(4)))
# A: pattern sites (start of move.b $2(a6),d0 ; table ; dest reg ; index reg)
sites=[(0x7612,0x7640,'a1'),(0x762e,0x7640,'a1'),(0x7ae6,0x7b34,'a0'),(0x7bd2,0x7bf4,'a1'),
       (0x7da0,0x7e20,'a0'),(0x821a,0x824e,'a1'),(0x822e,0x8242,'a1'),(0x82ac,0x82d4,'a1'),(0x1631c,0x1632a,'a0')]
for s,t,r in sites:
    assert d[s:s+8]==bytes.fromhex('102e0002d040d040'),hex(s)
    out.append(f";@ {s:x}\n\tjsr\t(hs_{s:x}).l\n\tnop\n\tnop\n\tnop")
code=[";@ 106800"]
for s,t,r in sites:
    code.append(f"""hs_{s:x}:
	move.b	2(a6),d0
	add.w	d0,d0
	add.w	d0,d0
	lea	ht_{s:x},{r}
	cmpa.w	#0xb0f4,a6
	bne.s	2f
	movea.l	12({r}),{r}
	rts
2:	movea.l	0({r},d0.w),{r}
	rts""")
    p1=L(t)
    code.append(f"ht_{s:x}:\t.long\t"+",".join(f"0x{slot_addr(p1,k):x}" for k in range(4)))
# 7efe: d1 variant, table 7f48, dest a0
assert d[0x7efe:0x7f06]==bytes.fromhex('122e0002d241d241')
out.append(";@ 7efe\n\tjsr\t(hs_7efe).l\n\tnop\n\tnop\n\tnop")
code.append("""hs_7efe:
	move.b	2(a6),d1
	add.w	d1,d1
	add.w	d1,d1
	lea	ht_7efe,a0
	cmpa.w	#0xb0f4,a6
	bne.s	2f
	movea.l	12(a0),a0
	rts
2:	movea.l	0(a0,d1.w),a0
	rts""")
code.append("ht_7efe:\t.long\t"+",".join(f"0x{slot_addr(L(0x7f48),k):x}" for k in range(4)))
# 82fc: move.b,add,add,lea 83d6(pc),a1, movea.l (a1,d0.w),a1  (16 bytes)
assert d[0x82fc:0x830c]==bytes.fromhex('102e0002d040d04043fa00d022710000')
out.append(";@ 82fc\n\tjsr\t(hs_82fc).l\n"+"\tnop\n"*5)
code.append("""hs_82fc:
	move.b	2(a6),d0
	add.w	d0,d0
	add.w	d0,d0
	lea	ht_82fc,a1
	cmpa.w	#0xb0f4,a6
	bne.s	2f
	movea.l	12(a1),a1
	rts
2:	movea.l	0(a1,d0.w),a1
	rts""")
code.append("ht_82fc:\t.long\t"+",".join(f"0x{slot_addr(L(0x83d6),k):x}" for k in range(4)))
# B: 15ab2 block (lea;tst;beq;adda;move.b;add;add;movea;rts) -> jmp
out.append(";@ 15ab2\n\tjmp\t(hs_15ab2).l")
code.append("""hs_15ab2:
	move.b	2(a6),d0
	add.w	d0,d0
	add.w	d0,d0
	tst.b	0x4cf(a5)
	beq.s	1f
	lea	0x15ada,a0
	movea.l	0(a0,d0.w),a0
	rts
1:	lea	ht_15ab2,a0
	cmpa.w	#0xb0f4,a6
	bne.s	2f
	movea.l	12(a0),a0
	rts
2:	movea.l	0(a0,d0.w),a0
	rts""")
code.append("ht_15ab2:\t.long\t"+",".join(f"0x{slot_addr(L(0x15ace),k)-0x2000:x}" for k in range(4)))
# 15cec: move.b;add;add;tst;bne;movea;rts;movea(2p);rts
out.append(";@ 15cec\n\tjmp\t(hs_15cec).l")
code.append("""hs_15cec:
	move.b	2(a6),d0
	add.w	d0,d0
	add.w	d0,d0
	tst.b	0x4cf(a5)
	beq.s	1f
	lea	0x15d12,a0
	movea.l	0(a0,d0.w),a0
	rts
1:	lea	ht_15cec,a0
	cmpa.w	#0xb0f4,a6
	bne.s	2f
	movea.l	12(a0),a0
	rts
2:	movea.l	0(a0,d0.w),a0
	rts""")
code.append("ht_15cec:\t.long\t"+",".join(f"0x{slot_addr(L(0x15d06),k):x}" for k in range(4)))
# C: score immediates (3P mode)
for site,slot in [(0x100fe,0),(0x10122,1),(0x10146,2),(0x101fa,0),(0x10218,1),(0x10236,2)]:
    v=L(site+2); assert v in (0x90a788,0x90af88,0x90b788)
    out.append(f";@ {site+2:x}\n\t.long\t0x{slot_addr(0x90a788,slot):x}")
for site,slot in [(0x168c6,0),(0x168e0,1),(0x168fa,2)]:
    v=L(site+2); assert v in (0x90a014,0x90a814,0x90b014),hex(v)
    out.append(f";@ {site+2:x}\n\t.long\t0x{slot_addr(0x90a014,slot):x}")
# P4 score in 101e6 routine: replace from 1022e (tst P3) with jmp
assert d[0x1022e:0x10232]==bytes.fromhex('4a2d3574')
out.append(";@ 1022e\n\tjmp\t(hs_score34).l")
code.append(f"""hs_score34:
	tst.b	0x3574(a5)
	beq.s	1f
	lea	0x{slot_addr(0x90a788,2):x},a0
	move.l	0x3674(a5),d0
	jsr	0x101b6
	lea	0x3574(a5),a6
	jsr	0x6b98
1:	tst.b	0x30f4(a5)
	beq.s	2f
	lea	0x{slot_addr(0x90a788,3):x},a0
	move.l	0x31f4(a5),d0
	jsr	0x101b6
	lea	0x30f4(a5),a6
	jsr	0x6b98
2:	rts""")
out.append(";@ 1644e\n\tjmp\t(newbar).l")
code.append('''| 9-tile health bar for 12-column HUD slots (3P/4P mode)
newbar:
	jsr	0x1631a
	adda.w	#0x188,a0
	move.w	0x6c(a6),d4
	bpl.s	1f
	moveq	#0,d4
1:	cmpi.w	#100,d4
	ble.s	2f
	moveq	#100,d4
2:	mulu	#18,d4
	divu	#25,d4
	moveq	#0,d5
3:	move.w	d4,d0
	sub.w	d5,d0
	bpl.s	4f
	moveq	#0,d0
4:	cmpi.w	#8,d0
	ble.s	5f
	moveq	#8,d0
5:	tst.w	d5
	bne.s	6f
	| start cap
	cmpi.w	#6,d0
	blt.s	51f
	move.w	#0x90c,d0
	bra.s	9f
51:	add.w	d0,d0
	move.w	tb_start(pc,d0.w),d0
	bra.s	9f
6:	cmpi.w	#64,d5
	bne.s	7f
	| end cap
	cmpi.w	#8,d0
	bne.s	61f
	move.w	#0x983,d0
	bra.s	9f
61:	subq.w	#2,d0
	bpl.s	62f
	moveq	#0,d0
62:	add.w	d0,d0
	move.w	tb_end(pc,d0.w),d0
	bra.s	9f
7:	cmpi.w	#8,d0
	bne.s	71f
	move.w	#0x903,d0
	bra.s	9f
71:	add.w	d0,d0
	move.w	tb_mid(pc,d0.w),d0
9:	move.w	d0,(a0)
	move.w	#0x18d,2(a0)
	adda.w	#0x80,a0
	addq.w	#8,d5
	cmpi.w	#72,d5
	blt.s	3b
	rts
tb_start:	.word	0x982,0x981,0x980,0x90f,0x90e,0x90d
tb_mid:	.word	0x90b,0x90a,0x909,0x908,0x907,0x906,0x905,0x904
tb_end:	.word	0x989,0x988,0x987,0x986,0x985,0x984
''')
open('patch/p3.s','w').write("| ===== HUD 4 x 12 columns (generated by gen_hud.py) =====\n"+"\n".join(out)+"\n"+"\n".join(code)+"\n")
print("ok")
