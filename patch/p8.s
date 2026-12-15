| v0.6 fixes
| ---- vertical camera (falling scene after the window): lowest +$c also P4 ----
;@ 211fc
	jmp	(t211fc).l
;@ 8c63c
	jmp	(t8c63c).l
;@ 88b86
	jmp	(t88b86).l
;@ 104c00
t211fc:
	tst.b	0x3574(a5)
	beq.s	1f
	cmp.w	0x3580(a5),d0
	bcs.s	1f
	move.w	0x3580(a5),d0
1:	tst.b	0x30f4(a5)
	beq.s	2f
	cmp.w	0x3100(a5),d0
	bcs.s	2f
	move.w	0x3100(a5),d0
2:	rts
t8c63c:
	move.w	d2,0x3584(a5)
	move.w	d0,0x30fc(a5)
	move.w	d1,0x3100(a5)
	move.w	d2,0x3104(a5)
	rts
t88b86:
	tst.b	0x3574(a5)
	beq.s	1f
	jmp	0x88b8c
1:	tst.b	0x30f4(a5)
	beq.s	2f
	move.w	0x30fc(a5),8(a6)
	move.w	0x3100(a5),0xc(a6)
	move.w	0x3104(a5),0x10(a6)
	move.l	0x3148(a5),0x54(a6)
2:	jmp	0x88ba4
| ---- formation sort (script command 1e): P4 fills the third slot when P3 is absent
| (with P4 alone the original looped forever and the game froze)
;@ 1e18a
	jsr	(t1e18a).l
	nop
	nop
	nop
;@ 104d00
t1e18a:
	lea	0x3574(a5),a3
	tst.b	(a3)
	bne.s	1f
	lea	0x30f4(a5),a3
	tst.b	(a3)
	bne.s	1f
	movea.l	d0,a3
1:	rts
| ---- cutscene input lock ($11a): also P4 (P4 could walk during the intro) ----
;@ 8bee6
	jsr	(t11a).l
	nop
;@ 8c00c
	jsr	(t11a).l
	nop
;@ 104d40
t11a:
	move.b	d0,0x350e(a5)
	move.b	d0,0x368e(a5)
	move.b	d0,0x320e(a5)
	rts
| ---- scripted walks clear every player's input (1dea6): also P4 ----
;@ 1dec6
	jmp	(t1dec6).l
;@ 104d60
t1dec6:
	clr.b	0x3630(a5)
	clr.b	0x3194(a5)
	clr.b	0x319c(a5)
	clr.b	0x31b0(a5)
	rts
| ---- boss-intro setup (8be66): P4 copies of $119/$fa ----
;@ 8beba
	jsr	(t8bebe).l
	nop
;@ 8bed8
	jsr	(t8bedc).l
	nop
;@ 104d80
t8bebe:
	move.b	d0,0x350d(a5)
	move.b	d0,0x368d(a5)
	move.b	d0,0x320d(a5)
	rts
t8bedc:
	move.w	d0,0x34ee(a5)
	move.w	d0,0x366e(a5)
	move.w	d0,0x31ee(a5)
	rts
| ---- in-game join arrow: "4P" for P4 (anim index from $2 would show "3P") ----
;@ 93bb2
	jsr	(t93bb2).l
	nop
;@ 104e00
t93bb2:
	movea.w	0x58(a6),a0
	cmpa.w	#0xb0f4,a0
	beq.s	1f
	moveq	#0,d0
	move.b	2(a6),d0
	addq.b	#2,d0
	rts
1:	addq.l	#4,sp
	lea	arr4(pc),a0
	jsr	0x160a
	jmp	0x93bc0
arr4:	.word	0x7fe0,0x8000,0x0100,0x0004,0x0000
	.word	0x7fe0,0x8000,0x0100,0x0004,0x0000
	.word	0x7fe0,0x8000,0x0100,0x0084,0x0000,0xffe2
