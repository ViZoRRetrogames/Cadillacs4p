| ==== v0.5 ====
| ---- camera: "any player present" and player count also look at P4 (P4 alone could not scroll) ----
;@ 20aca
	jsr	(any4).l
	nop
	nop
	nop
;@ 2263e
	jsr	(any4).l
	nop
	nop
	nop
;@ 20b40
	jsr	(cnt34).l
	nop
	nop
;@ 226b4
	jsr	(cnt34).l
	nop
	nop
| second camera routine (other stages): bounds also include P4
;@ 22624
	jsr	(cam2_34).l
	nop
	nop
;@ 107b00
any4:
	move.b	0x3274(a5),d4
	or.b	0x33f4(a5),d4
	or.b	0x3574(a5),d4
	or.b	0x30f4(a5),d4
	rts
cnt34:
	tst.b	0x3574(a5)
	beq.s	1f
	addq.b	#1,0x5e(a6)
1:	tst.b	0x30f4(a5)
	beq.s	2f
	addq.b	#1,0x5e(a6)
2:	rts
cam2_34:
	lea	0xffb574,a0
	jsr	0x22666
	lea	0xffb0f4,a0
	jmp	0x22666
| ---- in-game join/continue select: 12-column slot layout (portrait cols 0-3, text cols 4-11) ----
;@ 7bde
	jmp	(selname).l
;@ 7624
	jmp	(selquote).l
;@ 8020
	jsr	(selclr).l
	nop
	nop
;@ 107b80
slotk:	| d0 = slot*0x600
	moveq	#0,d0
	move.b	2(a6),d0
	cmpa.w	#0xb0f4,a6
	bne.s	1f
	moveq	#3,d0
1:	mulu.w	#0x600,d0
	rts
selname:
	bsr.s	slotk
	lea	0x90a208,a1
	adda.l	d0,a1
	moveq	#0,d0
	move.b	3(a6),d0
	add.w	d0,d0
	add.w	d0,d0
	lea	sn_tab(pc),a0
	movea.l	0(a0,d0.w),a0
	jmp	0xe68
selquote:
	bsr.s	slotk
	lea	0x90a210,a1
	adda.l	d0,a1
	moveq	#0,d0
	move.b	3(a6),d0
	add.w	d0,d0
	add.w	d0,d0
	lea	sq_tab(pc),a0
	movea.l	0(a0,d0.w),a0
	jmp	0xc9a
selclr:
	bsr.s	slotk
	divu.w	#0x80,d0
	lea	-0x1200(a5),a0	| scratch FF6E00 (unused RAM)
	move.b	d0,(a0)
	move.b	#2,1(a0)
	move.b	#12,2(a0)
	move.b	#4,3(a0)
	jmp	0xf94
	.even
sn_tab:	.long	sn0,sn1,sn2,sn3
sq_tab:	.long	sq0,sq1,sq2,sq3
sn0:	.word	0x0180,0x169,0x160,0x162,0x16a,0x680,0x680,0x680,0x680,0x4040
sn1:	.word	0x0180,0x16c,0x195,0x193,0x194,0x160,0x190,0x167,0x160,0x4040
sn2:	.word	0x0180,0x167,0x160,0x16d,0x16d,0x160,0x167,0x680,0x680,0x4040
sn3:	.word	0x0180,0x16c,0x164,0x193,0x193,0x680,0x680,0x680,0x680,0x4040
sq0:	.word	0x0180,0x47,0x4f,0x4f,0x44,0x20,0x20,0x20,0x20,0x2f2f,0x41,0x42,0x49,0x4c,0x49,0x54,0x59,0x20,0x4040
sq1:	.word	0x0180,0x46,0x4c,0x59,0x49,0x4e,0x47,0x20,0x20,0x2f2f,0x4b,0x49,0x43,0x4b,0x53,0x20,0x20,0x20,0x4040
sq2:	.word	0x0180,0x49,0x54,0x45,0x4d,0x20,0x20,0x20,0x20,0x2f2f,0x53,0x4b,0x49,0x4c,0x4c,0x45,0x44,0x20,0x4040
sq3:	.word	0x0180,0x48,0x49,0x47,0x48,0x20,0x20,0x20,0x20,0x2f2f,0x50,0x4f,0x57,0x45,0x52,0x45,0x44,0x20,0x4040
| ---- scripted walks (doors / screen transitions): P4 uses its own bit 3 in $4dd and is waited for ----
;@ 1db76
	jsr	(dw_btst).l
	nop
;@ 1dba4
	jsr	(dw_bclr).l
	nop
	nop
;@ 1d968
	jsr	(dw_clr0).l
	nop
;@ 1da1a
	jsr	(dw_clr0).l
	nop
;@ 1e2d0
	jsr	(dw_clr2).l
	nop
;@ 1dfb0
	jsr	(dw_d8all).l
	nop
	nop
	nop
	nop
	nop
;@ 1dde2
	jsr	(dw_chkdd).l
	nop
	nop
;@ 1e226
	jsr	(dw_chke2).l
	nop
	nop
	nop
	nop
	nop
;@ 1dcea
	jmp	(dw_chk4).l
;@ 1e4fe
	jsr	(dw_form4).l
	nop
;@ 107d00
dw_pb:	moveq	#0,d1
	move.b	2(a6),d1
	cmpa.w	#0xb0f4,a6
	bne.s	1f
	moveq	#3,d1
1:	rts
dw_btst:
	bsr.s	dw_pb
	btst	d1,0x4dd(a5)
	rts
dw_bclr:
	bsr.s	dw_pb
	bclr	d1,0x4dd(a5)
	rts
dw_clr0:
	move.b	d0,0x3644(a5)
	move.b	d0,0x31c4(a5)
	move.b	d0,0x4dd(a5)
	rts
dw_clr2:
	move.b	d0,0x3644(a5)
	move.b	d0,0x31c4(a5)
	clr.b	0x3314(a5)
	clr.b	0x3194(a5)
	clr.b	0x319c(a5)
	rts
dw_d8all:
	moveq	#1,d0
	move.w	d0,0x334c(a5)
	move.w	d0,0x34cc(a5)
	move.w	d0,0x364c(a5)
	move.w	d0,0x31cc(a5)
	rts
dw_chkdd:
	btst	#2,d0
	beq.s	1f
	or.b	0x35c5(a5),d1
1:	btst	#3,d0
	beq.s	2f
	or.b	0x3145(a5),d1
2:	rts
dw_chke2:
	btst	#2,d0
	beq.s	1f
	or.b	0x35c5(a5),d1
	tst.w	0x35e0(a5)
	bne.s	1f
	ori.b	#1,d1
1:	btst	#3,d0
	beq.s	2f
	or.b	0x3145(a5),d1
	tst.w	0x3160(a5)
	bne.s	2f
	ori.b	#1,d1
2:	rts
dw_chk4:
	btst	#3,d0
	beq.s	9f
	tst.b	0x30f4(a5)
	bne.s	1f
	bclr	#3,0x4dd(a5)
1:	cmpi.b	#0x4a,0x31c6(a5)
	bne.s	8f
	or.b	0x3145(a5),d1
	tst.w	0x3160(a5)
	beq.s	8f
	cmpi.b	#2,0x30f4(a5)
	beq.s	8f
9:	move.w	#1,0xd8(a6)
	jmp	0x1dea6
8:	jmp	0x1dcf4
dw_form4:
	cmpa.w	#0xb0f4,a6
	beq.s	1f
	moveq	#0,d0
	moveq	#0,d1
	move.b	2(a6),d0
	rts
1:	addq.l	#4,sp
	move.w	#0x50,0xdc(a6)
	move.w	#0x38,0xde(a6)
	rts
