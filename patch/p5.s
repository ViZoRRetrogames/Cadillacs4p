| ---- v0.4: in-game join must not duplicate a character (checks P1..P4 by struct) ----
;@ 7262
	jmp	(dupchk).l
;@ 107a00
dupchk:
	lea	dup_tab(pc),a1
	moveq	#3,d3
1:	movea.w	(a1)+,a0
	move.w	(a1)+,d2
	btst	d2,0x4cd(a5)
	beq.s	2f
	move.w	a6,d2
	cmp.w	a0,d2
	beq.s	2f
	cmpi.b	#6,0xa2(a0)
	beq.s	3f
	cmpi.b	#4,0xa2(a0)
	bne.s	2f
3:	cmp.b	3(a0),d0
	bne.s	2f
	jmp	0x723e
2:	dbra	d3,1b
	rts
	.even
dup_tab:	.word	0xb274,0, 0xb3f4,1, 0xb574,2, 0xb0f4,3
| ---- v0.4: stage time-out also kills P4 ----
;@ 10460
	jmp	(tout_p34).l
;@ 107a60
tout_p34:
	lea	0x3574(a5),a0
	jsr	0x1046a
	lea	0x30f4(a5),a0
	jmp	0x1046a
| ---- v0.4: difficulty bonus while P4 is playing ----
| The game difficulty (0-7, from the service menu) is packed in $777b(a5) bits 0-2.
| These 3 sites read it for the rank tables; with P4 in the game they get +D4BONUS (max 7).
	.set	D4BONUS, 1
;@ 17fc6
	jsr	(getdiff).l
	nop
;@ 184ee
	jsr	(getdiff).l
	nop
;@ 1852c
	jsr	(getdiff).l
	nop
;@ 107a80
getdiff:
	moveq	#0,d0
	move.b	0x777b(a5),d0
	andi.w	#7,d0
	btst	#3,0x4cd(a5)
	beq.s	1f
	addq.w	#D4BONUS,d0
	cmpi.w	#7,d0
	bls.s	1f
	moveq	#7,d0
1:	rts
| ---- v0.4: dynamic rank bonus while P4 is playing ----
| $5f0(a5) = rank (0-$1f) that the game raises over time and lowers on deaths.
| $5ee(a5) = rank actually used for the enemy tables. With P4 in: +RANKBONUS (max $1f).
	.set	RANKBONUS, 2
;@ 185dc
	jsr	(rankadj).l
	nop
;@ 107ab0
rankadj:
	move.w	0x5f0(a5),d0
	btst	#3,0x4cd(a5)
	beq.s	1f
	addq.w	#RANKBONUS,d0
	cmpi.w	#0x1f,d0
	bls.s	1f
	moveq	#0x1f,d0
1:	move.w	d0,0x5ee(a5)
	rts
| ---- v0.4: coin lockout for COIN 4 follows COIN 3 (f1c004 bit3), otherwise MAME/HBMAME keep coin 4 locked ----
;@ 7fe
	jsr	(coinctl2).l
	nop
	nop
	nop
;@ 107ad0
coinctl2:
	andi.b	#0x30,d1
	lsr.b	#4,d1
	btst	#1,d1
	beq.s	1f
	ori.b	#8,d1
1:	move.w	d1,0xf1c004
	rts
