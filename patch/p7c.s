| v0.5: enemy target choice (routine 32032, 58 callers) rewritten for 4 players.
| Same scoring as the original, looped over P1,P2,P3,P4. Scores kept at FFF910.
;@ 32032
	jmp	(t32032).l
;@ 105e00
t32032:
	movem.l	d4-d5/d7/a1-a3,-(sp)
	lea	0x7910(a5),a3
	clr.l	(a3)
	lea	ptab(pc),a2
	moveq	#0,d6
	moveq	#3,d7
1:	bsr	getp
	tst.b	(a1)
	beq.s	2f
	bset	d7,d6
2:	dbra	d7,1b
	tst.b	d6
	beq	nobody
| 1: least targeted player (+$e0); if fewer than 3 attackers it alone gets 1
	moveq	#0x10,d0
	moveq	#0,d5
	moveq	#0,d7
3:	btst	d7,d6
	beq.s	4f
	bsr	getp
	cmp.b	0xe0(a1),d0
	bcs.s	4f
	move.b	0xe0(a1),d0
	move.w	d7,d5
4:	addq.w	#1,d7
	cmpi.w	#4,d7
	bne.s	3b
	cmpi.b	#3,d0
	bcc.s	s2
	move.b	#1,(a3,d5.w)
	bra	final
| 2: nearest gets 10
s2:	moveq	#-1,d0
	moveq	#0,d5
	moveq	#0,d7
5:	moveq	#-1,d1
	btst	d7,d6
	beq.s	6f
	bsr	getp
	move.w	8(a1),d1
	sub.w	8(a6),d1
	bpl.s	51f
	neg.w	d1
51:	move.w	0x10(a1),d3
	sub.w	0x10(a6),d3
	bpl.s	52f
	neg.w	d3
52:	add.w	d3,d1
6:	tst.w	d7
	beq.s	61f
	cmp.w	d0,d1
	bcc.s	62f
61:	move.w	d1,d0
	move.w	d7,d5
62:	addq.w	#1,d7
	cmpi.w	#4,d7
	bne.s	5b
	move.b	#0x0a,(a3,d5.w)
| 3: highest +$100 long gets 1
	moveq	#0,d0
	moveq	#0,d7
7:	btst	d7,d6
	beq.s	72f
	bsr	getp
	tst.w	d7
	beq.s	71f
	cmp.l	0x100(a1),d0
	bcc.s	72f
71:	move.l	0x100(a1),d0
	move.w	d7,d5
72:	addq.w	#1,d7
	cmpi.w	#4,d7
	bne.s	7b
	addq.b	#1,(a3,d5.w)
| 4: highest hp gets 2
	moveq	#0,d0
	moveq	#0,d7
73:	btst	d7,d6
	beq.s	75f
	bsr	getp
	tst.w	d7
	beq.s	74f
	cmp.w	0x6c(a1),d0
	bcc.s	75f
74:	move.w	0x6c(a1),d0
	move.w	d7,d5
75:	addq.w	#1,d7
	cmpi.w	#4,d7
	bne.s	73b
	addq.b	#2,(a3,d5.w)
| 5: per-player bonuses
	moveq	#0,d7
8:	btst	d7,d6
	beq	89f
	bsr	getp
	move.w	0xa0(a1),d0
	beq.s	83f
	move.w	d0,d1
	andi.w	#0xf00,d0
	cmpi.w	#0x200,d0
	bne.s	83f
	moveq	#3,d2
	cmpi.b	#4,d1
	bcs.s	82f
	cmpi.b	#0xa,d1
	bcc.s	82f
	moveq	#6,d2
82:	add.b	d2,(a3,d7.w)
83:	tst.b	0x24(a6)
	bne.s	84f
	addq.b	#4,(a3,d7.w)
84:	cmpi.w	#0x200,4(a1)
	bne.s	89f
	cmpi.b	#2,6(a1)
	bne.s	89f
	addq.b	#3,(a3,d7.w)
89:	addq.w	#1,d7
	cmpi.w	#4,d7
	bne	8b
final:
	moveq	#0,d5
	move.b	(a3),d0
	moveq	#1,d7
9:	cmp.b	(a3,d7.w),d0
	bcc.s	91f
	move.b	(a3,d7.w),d0
	move.w	d7,d5
91:	addq.w	#1,d7
	cmpi.w	#4,d7
	bne.s	9b
	move.b	(a3),-0x7062(a5)
	move.b	1(a3),-0x7061(a5)
	move.b	2(a3),-0x7060(a5)
	move.b	(a3),d1
	move.b	1(a3),d2
	move.b	2(a3),d3
	move.w	d5,d7
	bsr	getp
	movea.l	a1,a0
	movem.l	(sp)+,d4-d5/d7/a1-a3
	rts
nobody:
	movem.l	(sp)+,d4-d5/d7/a1-a3
	jmp	0x32376
getp:
	move.w	d7,d4
	add.w	d4,d4
	move.w	(a2,d4.w),d4
	lea	(a5,d4.w),a1
	rts
ptab:
	.word	0x3274,0x33f4,0x3574,0x30f4
| per-frame "enemies on this player" counters: copy/clear P4 too
;@ 32440
	jsr	(t32440).l
;@ 105fc0
t32440:
	move.b	0x4fb(a5),0x4f3(a5)
	move.l	0x31d8(a5),0x31d4(a5)
	clr.l	0x31d8(a5)
	rts
| "everyone dead -> continue screen" check: P4 alive keeps the game going
;@ 6ce0
	jmp	(t6ce0).l
	nop
;@ 6d10
	jmp	(t6d10).l
	nop
;@ 104b00
t6ce0:
	cmpi.b	#4,0x3196(a5)
	beq.s	1f
	cmpi.b	#6,0x3196(a5)
	beq.s	1f
	tst.b	0x4cf(a5)
	bne.s	2f
	jmp	0x6ce8
1:	jmp	0x6d4a
2:	jmp	0x6cfc
t6d10:
	cmpi.b	#8,0x3196(a5)
	beq.s	1f
	tst.b	0x4cf(a5)
	bne.s	2f
	jmp	0x6d18
1:	jmp	0x6d22
2:	jmp	0x6d4a
