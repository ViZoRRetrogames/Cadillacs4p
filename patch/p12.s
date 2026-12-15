| ===================== v0.13 =====================
| ---- JOIN-IN / INSERT COIN del jugador muerto (7e8a): posiciones del HUD de 4 huecos (antes las de 3 huecos; el P4 salía en el sitio viejo del P3) ----
;@ 7ea0
	jsr	(t_7ea0).l
	nop
	nop
	nop
| ---- mando del jugador al elegir personaje al continuar (71fe): el P4 leía el del P3 ----
;@ 7204
	jsr	(t_7204).l
	nop
	nop
	nop
	nop
	nop

;@ 107ee0
t_7ea0:	tst.b	0x4cf(a5)
	bne.s	1f
	moveq	#3,d0
	cmpa.w	#0xb0f4,a6
	beq.s	2f
	move.b	2(a6),d0
2:	add.w	d0,d0
	add.w	d0,d0
	lea	t_7eatab(pc),a1
	movea.l	0(a1,d0.w),a1
	rts
t_7eatab: .long	0x90a010,0x90a610,0x90ac10,0x90b210
1:	move.b	2(a6),d0
	add.w	d0,d0
	add.w	d0,d0
	movea.l	0(a1,d0.w),a1
	rts
t_7204:	cmpa.w	#0xb0f4,a6
	beq.s	1f
	moveq	#0,d0
	move.b	2(a6),d0
	add.w	d0,d0
	add.w	d0,d0
	lea	0x7226,a0
	movea.l	0(a0,d0.w),a0
	move.b	(a0),d0
	rts
1:	move.b	0x19(a5),d0
	rts
