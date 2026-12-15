| ===================== v0.12 =====================
| ---- continuar en partida: el START del P4 es el bit 5 (antes miraba el bit 2 = START del P3) ----
;@ 73f6
	jsr	(t_73f6).l
| ---- selección de personaje al continuar: máscara de START por jugador ----
;@ 71c4
	jsr	(st_mask).l
	nop
| ---- jugadores juntos (6728): cada jugador mira a los otros 3, también al P4 ----
;@ 6754
	jmp	(t_6754).l
;@ 6762
	jmp	(t_6762).l

;@ 107e00
t_73f6:	cmpa.w	#0xb0f4,a6
	beq.s	1f
	move.b	2(a6),d1
	btst	d1,d0
	rts
1:	btst	#5,d0
	rts

| a1 = tercer contador del jugador a6 (FFF950 + hueco)
t_cnt3:	lea	0xfff950,a1
	cmpa.w	#0xb0f4,a6
	beq.s	1f
	moveq	#0,d1
	move.b	2(a6),d1
	adda.w	d1,a1
	rts
1:	addq.l	#3,a1
	rts

t_6754:	move.w	#0x5a,d0
	move.b	d0,0xc2(a6)
	move.b	d0,0xc3(a6)
	bsr.s	t_cnt3
	move.b	d0,(a1)
	rts

t_pl4:	.word	0x3274,0x33f4,0x3574,0x30f4

t_6762:	movem.l	d2-d3/a2,-(sp)
	lea	t_pl4(pc),a2
	moveq	#0,d2			| contador de compañeros (0..2)
	moveq	#3,d3
5:	move.w	(a2)+,d0
	lea	0(a5,d0.w),a0
	move.w	a0,d0
	cmp.w	a6,d0
	beq.s	8f			| es él mismo
	| contador: $c2, $c3 o FFF950+hueco
	lea	0xc2(a6),a1
	tst.b	d2
	beq.s	1f
	lea	0xc3(a6),a1
	cmpi.b	#1,d2
	beq.s	1f
	bsr.s	t_cnt3
1:	addq.b	#1,d2
	btst	#0,(a0)
	beq.s	6f
	cmpi.b	#0,5(a0)
	bne.s	6f
	cmpi.w	#0x20a,0xb6(a0)
	beq.s	6f
	cmpi.b	#0,0x2e(a0)
	bne.s	6f
	cmpi.b	#0,0xc8(a0)
	bne.s	6f
	tst.b	0xa0(a0)
	bne.s	6f
	move.w	8(a6),d0
	sub.w	8(a0),d0
	addi.w	#0x20,d0
	cmpi.w	#0x40,d0
	bcc.s	6f
	move.w	0x10(a6),d0
	sub.w	0x10(a0),d0
	bcs.s	6f
	cmpi.w	#0x10,d0
	bcc.s	6f
	subq.b	#1,(a1)
	bne.s	8f
	movem.l	(sp)+,d2-d3/a2
	jmp	0x686e
6:	move.b	#0x5a,(a1)
8:	dbra	d3,5b
	movem.l	(sp)+,d2-d3/a2
	rts

| ---- limpiar panel de enemigo: 12 columnas (antes 16: el del P3 borraba el retrato y la 1ª letra del P4) ----
;@ 177fe
	moveq	#11,d5

| ---- récord: el P4 mete sus siglas con su propio mando y su propia ficha (FFF960, 0x20 bytes) ----
;@ 15ae4
	jsr	(t_15ae4).l
;@ 15c96
	jmp	(t_15c96).l
;@ 15cb2
	jmp	(t_15cb2).l
;@ 15bce
	jsr	(t_15bce).l
	nop
	nop
	nop
	nop
	nop
| ---- puesto en el ranking (15948): también el P4 ----
;@ 15964
	jmp	(t_15964).l

;@ 1065e8
	.set	R4, 0xfff960
t_15ae4:
	cmpa.w	#0xb0f4,a6
	beq.s	1f
	move.b	2(a6),d0
	add.w	d0,d0
	rts
1:	addq.l	#4,sp
	lea	R4,a0
	clr.b	5(a0)
	move.w	#0x1a4,2(a0)
	move.w	#0x14,(a0)
	move.w	#0x3c,0xa(a0)
	move.b	0x10a(a6),4(a0)
	move.l	#0x20202020,6(a0)
	move.l	#0x20202020,0x10(a0)
	clr.b	0xf(a0)
	clr.b	0x17(a0)
	clr.b	0x18(a0)
	move.w	0(a5),0x14(a0)
	rts
t_15c96:
	cmpa.w	#0xb0f4,a6
	beq.s	1f
	moveq	#0,d0
	move.b	2(a6),d0
	add.w	d0,d0
	add.w	d0,d0
	lea	0x15ca6,a4
	movea.l	0(a4,d0.w),a4
	rts
1:	lea	R4,a4
	rts
t_15cb2:
	cmpa.w	#0xb0f4,a6
	beq.s	1f
	moveq	#0,d0
	move.b	2(a6),d0
	add.w	d0,d0
	add.w	d0,d0
	lea	0x15cd2,a0
	movea.l	0(a0,d0.w),a0
	move.b	(a0),0xc(a4)
	addi.w	#0xc,d0
	lea	0x15cd2,a0
	movea.l	0(a0,d0.w),a0
	move.b	(a0),0xd(a4)
	rts
1:	move.b	0x19(a5),0xc(a4)
	move.b	0x1e(a5),0xd(a4)
	rts
t_15bce:
	cmpa.w	#0xb0f4,a6
	beq.s	1f
	moveq	#0,d0
	move.b	2(a6),d0
	lsl.w	#5,d0
	lea	-0x711c(a5),a0
	lea	0(a0,d0.w),a0
	rts
1:	lea	R4,a0
	rts
t_15964:
	lea	0x3574(a5),a6
	tst.b	(a6)
	beq.s	1f
	jsr	0x15974
1:	lea	0x30f4(a5),a6
	tst.b	(a6)
	beq.s	2f
	jmp	0x15974
2:	rts
| ---- siglas del récord: el borrado ocupa 12 columnas (antes 16) y el contador va en las columnas 10-11 del hueco ----
;@ 15df0
	moveq	#11,d5
;@ 15e0c
	.long	0x4fc

| ---- más sitios que pasaban de índice (2) a jugador y daban el P3 en vez del P4 ----
| puntos (11214, igual que 11146)
;@ 11214
	jsr	(t_1114a).l
	nop
| fuerza del jugador ($c6) al golpear (2baae y 4ad3e)
;@ 2baae
	jsr	(t_11192).l
	nop
	nop
	nop
;@ 4ad3e
	jsr	(t_11192).l
	nop
	nop
	nop
| mando del jugador objetivo (32b94): con el P4 leía el joystick del P3
;@ 32b94
	jmp	(t_32b94).l
| siguiente jugador libre (60d8a): ronda P1-P2-P3-P4
;@ 60d8a
	jmp	(t_60d8a).l

;@ 106724
t_32b94:
	moveq	#0,d0
	movea.w	0x76(a6),a0
	cmpa.w	#0xb0f4,a0
	bne.s	1f
	move.b	0x19(a5),d0
	move.b	0x1e(a5),d1
	rts
1:	jmp	0x32b9a
t_60d8a:
	move.l	d1,-(sp)
	moveq	#2,d1
1:	move.w	a0,d0
	cmpi.w	#0xb274,d0
	bne.s	2f
	lea	0x33f4(a5),a0
	bra.s	5f
2:	cmpi.w	#0xb3f4,d0
	bne.s	3f
	lea	0x3574(a5),a0
	bra.s	5f
3:	cmpi.w	#0xb574,d0
	bne.s	4f
	lea	0x30f4(a5),a0
	bra.s	5f
4:	lea	0x3274(a5),a0
5:	tst.b	(a0)
	bne.s	9f
	dbra	d1,1b
9:	move.l	(sp)+,d1
	jmp	0x60dd0
