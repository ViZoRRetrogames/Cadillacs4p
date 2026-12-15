| ---- P4 input reading ----
;@ 74a
	jsr	(hk_prev).l
;@ 7b4
	jsr	(hk_read).l
	nop
;@ 18848
	jsr	(hk_latch).l
;@ 18978
	jsr	(hk_tab).l
	nop
| ---- shrink 0x80-byte object pool 48 -> 45 to free FFB0F4..FFB273 for P4 ----
;@ 4ca6
	.word	0x002c
;@ 4cc6
	.word	0x002d
;@ 237b4
	.word	0x002d
;@ 237c2
	.word	0x002c
| ---- new code in free ROM ----
;@ 106400
hk_prev:
	move.b	0x18(a5),0x1d(a5)
	.ifndef TESTP4
	move.b	0x19(a5),0x1e(a5)
	.endif
	rts
hk_read:
	move.b	0xf1c001,0x18(a5)
	.ifndef TESTP4
	move.b	0xf1c003,0x19(a5)
	not.b	0x19(a5)
	.endif
	| start4 -> $1a bit5 (bit3 is junk in the original code), coin4 -> $20 bit3  (P4 byte is active-high after not)
	btst	#7,0x19(a5)
	beq.s	1f
	bset	#5,0x1a(a5)
1:	btst	#6,0x19(a5)
	beq.s	2f
	bset	#3,0x20(a5)
2:	rts
hk_latch:
	move.b	0x18(a5),0x77a6(a5)
	move.b	0x19(a5),0x77a7(a5)
	rts
hk_tab:
	lea	tab4(pc),a0
	cmpa.w	#0xb0f4,a6
	bne.s	1f
	moveq	#12,d0
1:	movea.l	0(a0,d0.w),a0
	rts
	.even
tab4:	.long	0xfff7a4,0xfff7a5,0xfff7a6,0xfff7a7
