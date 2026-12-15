| ==== v0.5: enemy targeting / selection routines also consider P4 (manual) ====
| target-list builders (list holds 3 entries): P4 is added only if there is room
;@ 3a71a
	jsr	(lb34).l
	nop
	nop
	nop
	nop
	nop
	nop
;@ 44446
	jsr	(lb34).l
	nop
	nop
	nop
	nop
	nop
	nop
;@ 4cd2c
	jsr	(lb34).l
	nop
	nop
	nop
	nop
	nop
	nop
;@ 50d38
	jsr	(lb34).l
	nop
	nop
	nop
	nop
	nop
	nop
;@ 5d5d4
	jsr	(lb34).l
	nop
	nop
	nop
	nop
	nop
	nop
| "if a player is near" checks with a tail call (P3 block ends in bra)
;@ 33bbc
	jmp	(t33bbc).l
;@ 3ba42
	jmp	(t3ba42).l
;@ 45b9a
	jmp	(t45b9a).l
;@ 3248e
	jmp	(t3248e).l
;@ 47f4e
	jmp	(t47f4e).l
;@ 508ba
	jsr	(t508ba).l
	nop
	nop
	nop
	nop
	nop
;@ 539f6
	jmp	(t539f6).l
;@ 53a44
	jmp	(t53a44).l
;@ 58d26
	jmp	(t58d26).l
;@ 63070
	jmp	(t63070).l
;@ 4494a
	jmp	(t4494a).l
;@ 1e648
	jmp	(t1e648).l
;@ 1de1c
	jsr	(t1de1c).l
	nop
	nop
;@ 7118
	jsr	(t7118).l
	nop
	nop
;@ 105400
lb34:
	lea	0x3574(a5),a0
	tst.b	(a0)
	beq.s	1f
	addq.w	#1,d1
	bset	#2,d2
	move.w	a0,(a1)+
1:	cmpi.w	#3,d1
	bcc.s	2f
	lea	0x30f4(a5),a0
	tst.b	(a0)
	beq.s	2f
	addq.w	#1,d1
	bset	#2,d2
	move.w	a0,(a1)+
2:	rts
t33bbc:
	lea	0x3574(a5),a0
	tst.b	(a0)
	beq.s	1f
	jsr	0x33bcc
	bcc.s	1f
	rts
1:	lea	0x30f4(a5),a0
	tst.b	(a0)
	beq.s	2f
	jmp	0x33bcc
2:	rts
t3ba42:
	lea	0x3574(a5),a0
	tst.b	(a0)
	beq.s	1f
	jsr	0x3ba52
	bcc.s	1f
	rts
1:	lea	0x30f4(a5),a0
	tst.b	(a0)
	beq.s	2f
	jmp	0x3ba52
2:	rts
t45b9a:
	lea	0x3574(a5),a0
	tst.b	(a0)
	beq.s	1f
	jsr	0x45baa
	bcc.s	1f
	rts
1:	lea	0x30f4(a5),a0
	tst.b	(a0)
	beq.s	2f
	jmp	0x45baa
2:	rts
t3248e:
	lea	0x3574(a5),a3
	cmpa.l	a3,a2
	beq.s	1f
	lea	0x30f4(a5),a3
	cmpa.l	a3,a2
	beq.s	1f
	jmp	0x32498
1:	jmp	0x324a6
t47f4e:
	lea	0x3574(a5),a0
	tst.b	(a0)
	bne.s	1f
	lea	0x30f4(a5),a0
	tst.b	(a0)
	bne.s	1f
	jmp	0x47ff2
1:	jmp	0x47f5a
t508ba:
	tst.b	0x3574(a5)
	beq.s	1f
	lea	0x3574(a5),a4
	moveq	#2,d2
	jsr	0x508d8
1:	tst.b	0x30f4(a5)
	beq.s	2f
	lea	0x30f4(a5),a4
	moveq	#2,d2
	jsr	0x508d8
2:	rts
t539f6:
	tst.b	0x3574(a5)
	beq.s	1f
	cmp.w	0x357c(a5),d0
	bcc.s	1f
	move.w	0x357c(a5),d0
	lea	0x3574(a5),a0
1:	tst.b	0x30f4(a5)
	beq.s	2f
	cmp.w	0x30fc(a5),d0
	bcc.s	2f
	move.w	0x30fc(a5),d0
	lea	0x30f4(a5),a0
2:	jmp	0x53a0e
t53a44:
	tst.b	0x3574(a5)
	beq.s	1f
	cmp.w	0x357c(a5),d0
	bcs.s	1f
	move.w	0x357c(a5),d0
	lea	0x3574(a5),a0
1:	tst.b	0x30f4(a5)
	beq.s	2f
	cmp.w	0x30fc(a5),d0
	bcs.s	2f
	move.w	0x30fc(a5),d0
	lea	0x30f4(a5),a0
2:	jmp	0x53a5c
t58d26:
	tst.b	0x3574(a5)
	beq.s	1f
	move.w	0x35e0(a5),d0
	cmp.w	d1,d0
	bge.s	1f
	lea	0x3574(a5),a0
	move.w	d0,d1
1:	tst.b	0x30f4(a5)
	beq.s	2f
	move.w	0x3160(a5),d0
	cmp.w	d1,d0
	bge.s	2f
	lea	0x30f4(a5),a0
	move.w	d0,d1
2:	rts
t63070:
	btst	#0,0x3574(a5)
	beq.s	1f
	cmp.w	0x357c(a5),d0
	bcs.s	1f
	lea	0x3574(a5),a0
	move.w	8(a0),d0
1:	btst	#0,0x30f4(a5)
	beq.s	2f
	cmp.w	0x30fc(a5),d0
	bcs.s	2f
	lea	0x30f4(a5),a0
	move.w	8(a0),d0
2:	jmp	0x6308a
t4494a:
	movem.l	d3-d4,-(sp)
	move.w	#0x7fff,d3
	tst.b	0x30f4(a5)
	beq.s	1f
	move.w	0x30fc(a5),d3
	sub.w	8(a6),d3
1:	lea	0x3274(a5),a0
	move.w	d0,d4
	cmp.w	d4,d1
	bge.s	2f
	move.w	d1,d4
	lea	0x33f4(a5),a0
2:	cmp.w	d4,d2
	bge.s	3f
	move.w	d2,d4
	lea	0x3574(a5),a0
3:	cmp.w	d4,d3
	bge.s	4f
	lea	0x30f4(a5),a0
4:	move.w	a0,0x76(a6)
	movem.l	(sp)+,d3-d4
	rts
t1e648:
	clr.b	0x31b4(a5)
	tst.b	0x30f4(a5)
	beq.s	1f
	cmp.w	0x30fc(a5),d0
	bgt.s	1f
	lea	0x30f4(a5),a0
1:	move.b	#1,0xc0(a0)
	rts
t1de1c:
	tst.b	0x3574(a5)
	beq.s	1f
	move.b	0x35c5(a5),d2
1:	tst.b	0x30f4(a5)
	beq.s	2f
	or.b	0x3145(a5),d2
2:	rts
t7118:
	tst.b	0x3574(a5)
	beq.s	1f
	addq.w	#1,d0
1:	tst.b	0x30f4(a5)
	beq.s	2f
	addq.w	#1,d0
2:	rts
| ---- stage start: place P4 next to P3 (one step further down-left) ----
;@ aa22
	jsr	(t_aa22).l
	nop
	nop
;@ 8182
	jmp	(t8182).l
;@ 105c00
t_aa22:
	lea	0x3574(a5),a6
	jsr	0x4e0a
	lea	0x30f4(a5),a6
	jsr	0x4e0a
	tst.b	(a6)
	beq.s	1f
	subi.w	#0x10,8(a6)
	addi.w	#0x10,0x10(a6)
1:	rts
t8182:
	cmpi.b	#8,0x3616(a5)
	bne.s	1f
	lea	0x3574(a5),a6
	jsr	0x7ee8
1:	cmpi.b	#8,0x3196(a5)
	bne.s	2f
	lea	0x30f4(a5),a6
	jmp	0x7ee8
2:	rts
| ---- player hurtbox list: 3 slots at $672e -> 4 slots at FFF900 ----
;@ 49ec
	lea	0x7900(a5),a0
;@ 49f4
	moveq	#3,d0
;@ 105ee
	lea	0x7900(a5),a0
;@ 4bc0
	cmpi.w	#4,0x6718(a5)
