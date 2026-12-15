| v0.7: P4 HUD / end of stage
| ---- live score update: P4 gets its own "redraw score" flag (FFF914) ----
;@ ffe8
	jsr	(t_ffe8).l
;@ 1013e
	jsr	(t_1013e).l
	nop
;@ 1003e
	jmp	(t_1003e).l
;@ 104f00
t_ffe8:
	cmpa.w	#0xb0f4,a2
	beq.s	1f
	move.b	#1,-0x7131(a5)
	rts
1:	move.b	#1,0x7914(a5)
	rts
t_1013e:
	tst.b	0x7914(a5)
	beq.s	1f
	lea	0x90b788,a0
	move.l	0x31f4(a5),d0
	jsr	0x101b6
	clr.b	0x7914(a5)
	lea	0x30f4(a5),a6
	jsr	0x6b98
1:	tst.b	-0x7131(a5)
	beq.s	2f
	rts
2:	addq.l	#4,sp
	jmp	0x10162
t_1003e:
	cmpa.w	#0xb0f4,a6
	beq.s	2f
	move.b	2(a6),d2
	bmi.s	1f
	cmpi.b	#2,d2
	bne.s	0f
	jsr	t_isp4
	beq.s	2f
0:	move.b	2(a6),d2
	jmp	0x10046
1:	jmp	0x100d8
2:	lea	-0x7138(a5),a1
	lea	0x31f8(a5),a2
	move.l	d1,(a1)+
	andi.b	#0,ccr
	abcd	-(a1),-(a2)
	abcd	-(a1),-(a2)
	abcd	-(a1),-(a2)
	abcd	-(a1),-(a2)
	bcc.s	3f
	move.l	#0x99999999,(a2)
3:	move.b	#1,-0x7134(a5)
	move.b	#1,0x7914(a5)
	rts
