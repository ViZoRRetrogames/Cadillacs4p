| v0.7 (2): P4 en el recuento de fin de fase, HUD, panel de enemigo, saltar escenas
| ================= recuento de fin de fase (4 columnas) =================
;@ b9b4
	moveq	#0x1f,d0
;@ ba54
	jsr	(t_ba54).l
;@ ba76
	jmp	(t_ba76).l
;@ bad2
	jmp	(t_bad2).l
;@ bbc0
	jmp	(t_bbc0).l
;@ bc96
	jmp	(t_w_hp).l
;@ bdd4
	jmp	(t_w_en).l
;@ bf00
	jmp	(t_w_fb).l
;@ bffc
	jmp	(t_w_10c).l
;@ c1ba
	jmp	(t_w_tot).l
;@ bc8a
	jsr	(t_l1).l
;@ bdc8
	jsr	(t_l2).l
;@ bef4
	jsr	(t_l3).l
;@ bff0
	jsr	(t_l4).l
;@ c118
	jsr	(t_l5).l
	nop
	nop
;@ c1aa
	jsr	(t_l6).l
;@ c38e
	jsr	(t_l7).l
	nop
	nop
	nop
;@ c494
	jsr	(t_l8).l
| ================= HUD: borrar huecos vacios en 4x12, parpadeo P4 =================
;@ 1662c
	jmp	(t_1662c).l
;@ 16656
	jmp	(t_16656).l
;@ 1669e
	jmp	(t_1669e).l
;@ 16712
	moveq	#8,d5
| ================= panel de enemigo: 4a cola =================
;@ 4d08
	jsr	(t_4d08).l
;@ 168fa
	jmp	(t_168fa).l
;@ 16c22
	jmp	(t_16c22).l
;@ 16c98
	jmp	(t_16c98).l
;@ 16cca
	jmp	(t_16cca).l
;@ 1719c
	jmp	(t_1719c).l
;@ 16950
	jmp	(t_d1).l
;@ 16a6e
	jmp	(t_d2).l
;@ 16b40
	jmp	(t_d3).l
| ================= saltar escenas con el P4 =================
;@ dccc
	jmp	(t_dccc).l
;@ e00e
	jmp	(t_e00e).l
;@ 84956
	jmp	(t_84956).l
;@ a6b42
	jmp	(t_a6b42).l
;@ 9e3d8
	jmp	(t_9e3d8).l
;@ f4e8
	jsr	(t_f4e8).l
	nop
	nop
	nop
	nop
| ================= otros bucles P1-P3 =================
;@ ffa0
	jsr	(t_ffa0).l
;@ 747e
	jsr	(t_747e).l
	nop
;@ ee1c
	jmp	(t_ee1c).l
;@ efd2
	jsr	(t_efd2).l
	nop

;@ 6160
	jsr	(t_pof4).l
	nop
;@ 9a8e
	jsr	(t_9a8e).l
	nop
	nop
;@ 2afaa
	jsr	(t_pof4).l
	nop
;@ 2afb8
	lea	0x30f4(a5),a0
	moveq	#3,d1
;@ 4a24e
	jsr	(t_pof4).l
	nop
;@ 4a25c
	lea	0x30f4(a5),a0
	moveq	#3,d1
;@ 32632
	jsr	(t_pof4).l
	nop
;@ 32648
	lea	0x30f4(a5),a0
	moveq	#3,d1
;@ 11146
	jsr	(t_1114a).l
	nop
;@ 1118e
	jsr	(t_11192).l
	nop
;@ 11236
	jsr	(t_11192).l
	nop
;@ 17834
	jmp	(t_17834).l
;@ 62e18
	jmp	(t_62e18).l
;@ 32376
	jmp	(t_32376).l
;@ 1750e
	jmp	(t_1750e).l
;@ 1757a
	.word	0x003c
;@ 1761c
	move.w	#9,d3
;@ 17652
	lea	0x400(a1),a1
;@ 105640
| ---------- recuento ----------
t_ba54:
	clr.l	0x73ea(a5)
	move.l	#0x100,0x73f6(a5)
	move.w	#2,0x44c(a5)
	rts
tl_rec:	.word	0x737e,0x739e,0x73be,0x73de
tl_ply:	.word	0x3274,0x33f4,0x3574,0x30f4
tl_x:	.word	0x120,0,0,0, 0xf0,0x160,0,0, 0xb0,0x120,0x190,0, 0x90,0xf0,0x150,0x1b0
tl_y:	.word	0x68,0x50,0x38,0x20,0x50,0x50,0x50,0x50,0x50,0x50
| out: d4 = present mask (bits 0-3), a0 -> fila de x segun cuantos hay
tl_row:
	moveq	#0,d4
	move.b	0x4e4(a5),d4
	andi.w	#0xf,d4
	moveq	#0,d0
	moveq	#3,d1
1:	btst	d1,d4
	beq.s	2f
	addq.w	#1,d0
2:	dbra	d1,1b
	subq.w	#1,d0
	bpl.s	3f
	moveq	#0,d0
3:	lsl.w	#3,d0
	lea	tl_x,a0
	adda.w	d0,a0
	rts
t_ba76:
	movem.l	d0-d4/a0-a1,-(sp)
	bsr	tl_row
	lea	tl_rec,a1
	moveq	#0,d2
1:	btst	d2,d4
	beq.s	2f
	moveq	#0,d0
	move.w	(a0)+,d0
	subi.w	#0x90,d0
	lsl.l	#4,d0
	addi.l	#0x90a018,d0
	move.w	(a1),d1
	move.l	d0,0(a5,d1.w)
2:	addq.l	#2,a1
	addq.w	#1,d2
	cmpi.w	#4,d2
	bne.s	1b
	movem.l	(sp)+,d0-d4/a0-a1
	rts
t_bad2:
	movem.l	d0-d5/a0-a1,-(sp)
	moveq	#0,d5
	move.b	1(a6),d5
	cmpi.w	#0x12,d5
	bls.s	0f
	moveq	#2,d5
0:	lea	tl_y,a0
	move.w	0(a0,d5.w),d5
	bsr	tl_row
	lea	tl_rec,a1
	moveq	#0,d2
1:	btst	d2,d4
	beq.s	2f
	move.w	(a1),d1
	move.w	(a0)+,8(a5,d1.w)
	move.w	d5,10(a5,d1.w)
2:	addq.l	#2,a1
	addq.w	#1,d2
	cmpi.w	#4,d2
	bne.s	1b
	movem.l	(sp)+,d0-d5/a0-a1
	rts
t_bbc0:
	movem.l	d0-d2/a0-a1,-(sp)
	move.b	0x4e4(a5),d0
	lea	tl_rec,a0
	lea	tl_ply,a1
	moveq	#0,d2
1:	btst	d2,d0
	beq.s	2f
	move.w	(a1),d1
	tst.b	4(a5,d1.w)
	beq.s	2f
	move.w	(a0),d1
	move.b	#1,6(a5,d1.w)
2:	addq.l	#2,a0
	addq.l	#2,a1
	addq.w	#1,d2
	cmpi.w	#4,d2
	bne.s	1b
	movem.l	(sp)+,d0-d2/a0-a1
	rts
| ganadores: d4 = tipo (0 vida, 1 enemigos, 2 $10c, 3 total), d5 = byte del registro
tw_gen:
	movem.l	d0-d6/a0-a3,-(sp)
	moveq	#0,d3
	moveq	#1,d6
0:	lea	tl_rec,a0
	lea	tl_ply,a1
	moveq	#3,d2
1:	move.w	(a0)+,d1
	lea	0(a5,d1.w),a2
	move.w	(a1)+,d1
	lea	0(a5,d1.w),a3
	tst.b	6(a2)
	beq.s	5f
	cmpi.w	#3,d4
	bne.s	2f
	move.l	0xc(a2),d0
	bra.s	4f
2:	cmpi.w	#1,d4
	bne.s	3f
	moveq	#0,d0
	move.b	0x10b(a3),d0
	bra.s	4f
3:	tst.w	d4
	bne.s	31f
	move.w	0x6c(a3),d0
	ext.l	d0
	bra.s	4f
31:	move.w	0x10c(a3),d0
	ext.l	d0
4:	tst.w	d6
	beq.s	6f
	cmp.l	d3,d0
	ble.s	5f
	move.l	d0,d3
	bra.s	5f
6:	cmp.l	d3,d0
	bne.s	5f
	move.b	#1,0(a2,d5.w)
5:	dbra	d2,1b
	subq.w	#1,d6
	bpl.s	0b
	movem.l	(sp)+,d0-d6/a0-a3
	rts
t_w_hp:
	tst.b	0x7384(a5)
	beq.s	1f
	moveq	#0,d0
	move.w	0x32e0(a5),d0
	bmi.s	1f
	moveq	#0,d1
	moveq	#0,d2
	jsr	0xd860
1:	movem.l	d4-d5,-(sp)
	moveq	#0,d4
	moveq	#4,d5
	bsr	tw_gen
	movem.l	(sp)+,d4-d5
	rts
t_w_en:
	movem.l	d4-d5,-(sp)
	moveq	#1,d4
	moveq	#5,d5
	bsr	tw_gen
	movem.l	(sp)+,d4-d5
	rts
t_w_10c:
	movem.l	d4-d5,-(sp)
	moveq	#2,d4
	moveq	#0x10,d5
	bsr	tw_gen
	movem.l	(sp)+,d4-d5
	rts
t_w_tot:
	movem.l	d4-d5,-(sp)
	moveq	#3,d4
	moveq	#0x17,d5
	bsr	tw_gen
	movem.l	(sp)+,d4-d5
	rts
t_w_fb:
	movem.l	d0-d2/a0-a2,-(sp)
	moveq	#-1,d0
	lea	tl_rec,a0
	lea	tl_ply,a1
	moveq	#3,d2
1:	move.w	(a0)+,d1
	tst.b	6(a5,d1.w)
	beq.s	2f
	move.w	(a1),d1
	lea	0(a5,d1.w),a2
	tst.b	0xc0(a2)
	beq.s	2f
	move.w	-2(a0),d0
2:	addq.l	#2,a1
	dbra	d2,1b
	tst.w	d0
	bmi.s	3f
	move.b	#1,7(a5,d0.w)
3:	movem.l	(sp)+,d0-d2/a0-a2
	rts
t_l1:
	lea	0x73de(a5),a3
	move.w	#0x50,0x14(a3)
	tst.b	6(a3)
	beq.s	1f
	lea	0x30f4(a5),a4
	jsr	0xbd26
1:	jmp	0xa7e
t_l2:
	lea	0x73de(a5),a3
	tst.b	6(a3)
	beq.s	1f
	lea	0x30f4(a5),a4
	jsr	0xbe54
1:	jmp	0xa7e
t_l3:
	lea	0x73de(a5),a3
	tst.b	6(a3)
	beq.s	1f
	lea	0x30f4(a5),a4
	jsr	0xbf44
1:	jmp	0xa7e
t_l4:
	lea	0x73de(a5),a3
	tst.b	6(a3)
	beq.s	1f
	lea	0x30f4(a5),a4
	jsr	0xc07c
1:	jmp	0xa7e
t_l5:
	lea	0x73de(a5),a3
	tst.b	6(a3)
	beq.s	1f
	jsr	0xc128
1:	addq.b	#2,1(a6)
	move.w	#0xe,4(a6)
	rts
t_l6:
	lea	0x73de(a5),a3
	tst.b	6(a3)
	beq.s	1f
	move.b	#1,0x16(a3)
	lea	0x30f4(a5),a4
	jsr	0xc23a
1:	jmp	0xa7e
t_l7:
	lea	0x73de(a5),a3
	tst.b	6(a3)
	beq.s	1f
	tst.b	0x16(a3)
	beq.s	1f
	lea	0x30f4(a5),a4
	jsr	0xc3ee
	jsr	0xc3a8
1:	move.b	0x7394(a5),d0
	or.b	0x73b4(a5),d0
	or.b	0x73d4(a5),d0
	or.b	0x73f4(a5),d0
	rts
t_l8:
	lea	0x73de(a5),a3
	tst.b	6(a3)
	beq.s	1f
	jsr	0xc4a0
1:	jmp	0xa76
;@ 104fc0
| ---------- HUD ----------
t_1662c:
	tst.b	0x4cf(a5)
	bne.s	9f
	tst.b	0x3574(a5)
	bne.s	1f
	cmpi.b	#6,0x3616(a5)
	beq.s	1f
	moveq	#8,d0
	jsr	0x1664e
1:	tst.b	0x30f4(a5)
	bne.s	9f
	cmpi.b	#6,0x3196(a5)
	beq.s	9f
	moveq	#12,d0
	jsr	0x1664e
9:	rts
t_16656:
	lea	t_clrtab,a0
	adda.w	d0,a0
	jmp	0xf94
t_clrtab:
	.byte	0x00,0x02,0x0c,0x04, 0x0c,0x02,0x0c,0x04, 0x18,0x02,0x0c,0x04, 0x24,0x02,0x0c,0x04
t_1669e:
	lea	0x3574(a5),a6
	jsr	0x166ae
	bcc.s	1f
	jsr	0x16704
1:	lea	0x30f4(a5),a6
	jsr	0x166ae
	bcc.s	2f
	jsr	0x16704
2:	rts
| ---------- panel de enemigo ----------
t_4d08:
	movem.l	d1/a0,-(sp)
	clr.w	0xfff920
	clr.l	0xfff944
	clr.w	0xfff948
	lea	0xfffa00,a0
	moveq	#-1,d0
	moveq	#63,d1
1:	move.l	d0,(a0)+
	dbra	d1,1b
	movem.l	(sp)+,d1/a0
	moveq	#-1,d0
	lea	0x6bde(a5),a0
	rts
t_168fa:
	lea	0x90ac14,a0
	move.l	a0,0xa(a6)
	lea	0xfff930,a0
	clr.l	(a0)
	clr.l	4(a0)
	clr.l	8(a0)
	clr.l	12(a0)
	move.b	#3,(a0)
	move.l	#0x90b214,0xa(a0)
	rts
t_16c22:
	lea	0x6bc8(a5),a6
	tst.b	0x3574(a5)
	beq.s	1f
	jsr	0x16ce6
	jsr	0x173bc
1:	tst.b	0x30f4(a5)
	beq.s	2f
	lea	0xfff930,a6
	jsr	0x16ce6
	jsr	0x173bc
2:	rts
t_16c98:
	cmpi.w	#3,d0
	beq.s	1f
	subq.w	#1,d0
	beq.s	2f
	bpl.s	3f
	jmp	0x16ca2
2:	jmp	0x16cb0
3:	jmp	0x16cbe
1:	lea	0xfffa00,a0
	moveq	#0,d2
	move.b	0xfff921,d2
	rts
t_16cca:
	cmpi.w	#3,d0
	beq.s	1f
	subq.w	#1,d0
	beq.s	2f
	bpl.s	3f
	jmp	0x16cd4
2:	jmp	0x16cda
3:	jmp	0x16ce0
1:	move.b	d2,0xfff921
	rts
t_1719c:
	cmpi.b	#3,d0
	bne.s	1f
	tst.b	0x30f4(a5)
	beq.s	8f
	tst.w	0x3160(a5)
	beq.s	8f
	jmp	0x171e4
8:	jmp	0x1728e
1:	subq.b	#1,d0
	beq.s	2f
	bpl.s	3f
	jmp	0x171a6
2:	jmp	0x171bc
3:	jmp	0x171d2
| Z=1 si el que pego al objeto a6 es el P4
t_d1:
	cmpi.w	#4,d1
	bne.s	1f
	bsr	t_isp4
	beq	q4a
1:	add.w	d1,d1
	move.l	t_d1t(pc,d1.w),-(sp)
	rts
t_d1t:	.long	0x1695e,0x169b2,0x16a06
t_d2:
	cmpi.w	#4,d1
	bne.s	1f
	bsr	t_isp4
	beq	q4b
1:	add.w	d1,d1
	move.l	t_d2t(pc,d1.w),-(sp)
	rts
t_d2t:	.long	0x16a7c,0x16ab0,0x16ae4
t_d3:
	cmpi.w	#4,d1
	bne.s	1f
	bsr	t_isp4
	beq	q4c
1:	add.w	d1,d1
	move.l	t_d3t(pc,d1.w),-(sp)
	rts
t_d3t:	.long	0x16b4e,0x16b82,0x16bb6
q4a:
	lea	0xfffa00,a4
	moveq	#0,d1
	move.b	0xfff920,d1
	adda.w	d1,a4
	tst.w	(a4)
	bpl.s	9f
	move.b	d0,(a4)+
	move.b	3(a6),(a4)+
	move.w	0x6a(a6),(a4)+
	move.w	0x6e(a6),(a4)+
	move.w	0x6c(a6),(a4)+
	cmpi.b	#2,3(a6)
	bne.s	1f
	move.w	#0x64,0x6a(a6)
	bge.s	1f
	suba.w	#4,a4
	subq.w	#1,(a4)+
	subq.w	#1,(a4)+
1:	move.w	0x26(a6),(a4)+
	move.l	a6,(a4)
	addi.b	#0x10,d1
	move.b	d1,0xfff920
9:	rts
q4b:
	lea	0xfffa00,a4
	moveq	#0,d1
	move.b	0xfff920,d1
	adda.w	d1,a4
	tst.w	(a4)
	bpl.s	9f
	move.b	d0,(a4)+
	move.b	3(a6),(a4)+
	move.w	0x6a(a6),(a4)+
	move.w	0x6e(a6),(a4)+
	move.w	0x26(a6),(a4)+
	move.l	a6,(a4)
	addi.b	#0x10,d1
	move.b	d1,0xfff920
9:	rts
q4c:
	lea	0xfffa00,a4
	moveq	#0,d1
	move.b	0xfff920,d1
	adda.w	d1,a4
	tst.w	(a4)
	bpl.s	9f
	move.b	d0,(a4)+
	move.b	3(a6),(a4)+
	move.w	0x6a(a6),(a4)+
	move.w	0x6e(a6),(a4)+
	move.w	0x6c(a6),(a4)+
	move.l	a6,(a4)
	addi.b	#0x10,d1
	move.b	d1,0xfff920
9:	rts
| ---------- saltar escenas ----------
t_skip34:
	move.l	d1,-(sp)
	moveq	#0,d1
	cmpi.b	#1,0x3574(a5)
	bne.s	1f
	move.b	0x18(a5),d0
	cmp.b	0x1d(a5),d0
	beq.s	1f
	cmpi.b	#0x10,d0
	bne.s	1f
	moveq	#1,d1
1:	cmpi.b	#1,0x30f4(a5)
	bne.s	2f
	move.b	0x19(a5),d0
	cmp.b	0x1e(a5),d0
	beq.s	2f
	cmpi.b	#0x10,d0
	bne.s	2f
	moveq	#1,d1
2:	move.l	d1,d0
	move.l	(sp)+,d1
	tst.w	d0
	rts
t_dccc:
	bsr	t_skip34
	beq.s	1f
	move.w	#1,-0x719a(a5)
1:	jmp	0xdcea
t_e00e:
	bsr	t_skip34
	beq.s	1f
	move.w	#1,-0x719a(a5)
1:	jmp	0xe02c
t_84956:
	bsr	t_skip34
	beq.s	1f
	move.w	#1,0xa4(a6)
1:	jmp	0x84974
t_a6b42:
	move.b	0x18(a5),d0
	cmp.b	0x1d(a5),d0
	beq.s	1f
	cmpi.b	#0x20,d0
	bne.s	1f
	move.w	#1,-0x6ffa(a5)
1:	move.b	0x19(a5),d0
	cmp.b	0x1e(a5),d0
	beq.s	2f
	cmpi.b	#0x20,d0
	bne.s	2f
	move.w	#1,-0x6ffa(a5)
2:	jmp	0xa6b58
t_9e3d8:
	tst.b	0x3574(a5)
	beq.s	1f
	move.b	0x18(a5),d0
	andi.b	#0x30,d0
	bne.s	8f
1:	tst.b	0x30f4(a5)
	beq.s	2f
	move.b	0x19(a5),d0
	andi.b	#0x30,d0
	bne.s	8f
2:	jmp	0x9e414
8:	jmp	0x9e3ec
t_f4e8:
	move.b	0x18(a5),d2
	move.b	0x1d(a5),d3
	not.b	d3
	and.b	d3,d2
	or.b	d2,d1
	move.b	0x19(a5),d2
	move.b	0x1e(a5),d3
	not.b	d3
	and.b	d3,d2
	or.b	d2,d1
	rts
| ---------- otros ----------
t_ffa0:
	lea	0x30f4(a5),a0
	tst.b	(a0)
	beq.s	1f
	tst.b	4(a0)
	beq.s	1f
	jsr	0xffac
	move.b	#1,0x7914(a5)
1:	move.b	#1,-0x7134(a5)
	rts
t_747e:
	lea	0x33f4(a5),a0
	jsr	0x748a
	lea	0x30f4(a5),a0
	jsr	0x748a
	rts
t_ee1c:
	cmpi.b	#4,0x3196(a5)
	beq.s	1f
	subq.w	#1,0x14(a6)
	bne.s	2f
	addq.b	#2,0x4d2(a5)
2:	rts
1:	jmp	0xee28
t_efd2:
	cmpi.b	#0xa,0x3616(a5)
	beq.s	1f
	cmpi.b	#0xa,0x3196(a5)
	beq.s	1f
	rts
1:	addq.l	#4,sp
	jmp	0xefde
;@ 105c50
| ---------- indice $2 -> jugador, con el P4 ----------
t_pof4:
	add.w	d0,d0
	add.w	d0,d0
t_pof:
	cmpi.w	#8,d0
	bne.s	1f
	bsr	t_isp4
	bne.s	1f
	lea	0x30f4(a5),a0
	rts
1:	movea.l	t_ptab(pc,d0.w),a0
	rts
t_ptab:	.long	0xffb274,0xffb3f4,0xffb574
t_9a8e:
	add.w	d0,d0
	add.w	d0,d0
	move.l	a0,-(sp)
	bsr	t_pof
	movea.l	a0,a1
	move.l	(sp)+,a0
	rts
t_1114a:
	add.w	d1,d1
	add.w	d1,d1
	move.l	d0,-(sp)
	move.l	a0,-(sp)
	move.w	d1,d0
	bsr	t_pof
	movea.l	a0,a2
	move.l	(sp)+,a0
	move.l	(sp)+,d0
	rts
t_11192:
	add.w	d0,d0
	add.w	d0,d0
	move.l	a0,-(sp)
	exg	a2,a6
	bsr	t_pof
	exg	a2,a6
	movea.l	a0,a6
	move.l	(sp)+,a0
	rts
| ---------- barra del enemigo: paleta del P4 y 9 tiles ----------
t_17834:
	moveq	#0,d4
	move.b	0(a6),d4
	cmpi.w	#3,d4
	bne.s	1f
	movem.l	d0/a0-a1,-(sp)
	lea	0x9145e0,a0
	lea	0x9147c0,a1
	moveq	#7,d0
0:	move.l	(a0)+,(a1)+
	dbra	d0,0b
	movem.l	(sp)+,d0/a0-a1
1:	add.w	d4,d4
	move.w	t_bpal(pc,d4.w),8(a3)
	addi.w	#0x180,8(a3)
	move.w	t_boff(pc,d4.w),d5
	jmp	0x1784c
t_bpal:	.word	0x0d,0x0e,0x0f,0x1e
t_boff:	.word	0x1a0,0x1c0,0x1e0,0x3c0
t_1750e:
	tst.w	d0
	bpl.s	1f
	moveq	#0,d0
1:	mulu.w	#16,d0
	divu.w	#25,d0
	andi.l	#0xffff,d0
	move.w	d0,d3
	tst.w	d2
	bpl.s	2f
	moveq	#0,d2
2:	mulu.w	#16,d2
	divu.w	#25,d2
	andi.l	#0xffff,d2
	subq.w	#6,d2
	bmi.s	3f
	jmp	0x17514
3:	jmp	0x17524
t_32376:
	lea	0x3274(a5),a0
	tst.b	0x4cd(a5)
	beq.s	1f
	btst	#0,0x4cd(a5)
	bne.s	1f
	lea	0x33f4(a5),a0
	btst	#1,0x4cd(a5)
	bne.s	1f
	lea	0x3574(a5),a0
	btst	#2,0x4cd(a5)
	bne.s	1f
	btst	#3,0x4cd(a5)
	beq.s	1f
	lea	0x30f4(a5),a0
1:	rts
t_62e18:
	move.l	a1,-(sp)
	tst.b	0x4cf(a5)
	bne.s	2f
	cmpi.b	#1,0x3574(a5)
	bne.s	2f
	lea	0x3574(a5),a1
	bsr.s	t_bx
	beq.s	3f
2:	cmpi.b	#1,0x30f4(a5)
	bne.s	9f
	lea	0x30f4(a5),a1
	bsr.s	t_bx
	bne.s	9f
3:	movea.l	a1,a0
	movea.l	(sp)+,a1
	move.w	#1,ccr
	rts
9:	movea.l	(sp)+,a1
	or.w	d0,d0
	rts
t_bx:
	move.w	8(a6),d3
	add.w	d0,d3
	sub.w	8(a1),d3
	add.w	d1,d3
	cmp.w	d2,d3
	bhi.s	1f
	move.w	0x10(a6),d3
	add.w	6(a0),d3
	sub.w	0x10(a1),d3
	add.w	8(a0),d3
	cmp.w	0xa(a0),d3
	bhi.s	1f
	cmp.w	d3,d3
	rts
1:	cmp.w	#1,d3
	bne.s	0f
	cmp.w	#2,d3
0:	rts
t_p10_end:

| ---- v0.9: Cadillac (car) ride with P4 ----
;@ 8c284
	jmp	(t_c284).l
;@ 8c2c8
	jsr	(t_c2c8).l
	nop
	nop
	nop
	nop
	nop
	nop
;@ 8c642
	jmp	(t_c642).l
;@ 8c6d6
	jsr	(t_c6d6).l
	nop
;@ 8c730
	jsr	(t_c730).l
	nop
;@ 8c7a2
	jsr	(t_c7a2).l
	nop
	nop
	nop
	nop
;@ 8c174
	jsr	(t_c178).l
	nop
;@ 8c1dc
	jsr	(t_c1dc).l
	nop
	nop
	nop
;@ 8cdc4
	jmp	(t_cdc4).l
;@ 105970
t_c284:
	tst.b	0x3574(a5)
	beq.s	1f
	tst.b	0x3578(a5)
	beq.s	1f
	ori.b	#4,0xa8(a6)
	move.b	#1,0x3634(a5)
1:	tst.b	0x30f4(a5)
	beq.s	2f
	tst.b	0x30f8(a5)
	beq.s	2f
	ori.b	#8,0xa8(a6)
	move.b	#1,0x31b4(a5)
2:	rts
t_c2c8:
	btst	#2,0xa8(a6)
	beq.s	1f
	lea	0x3574(a5),a0
	jsr	0x8c346
1:	btst	#3,0xa8(a6)
	beq.s	2f
	lea	0x30f4(a5),a0
	jsr	0x8c346
2:	cmpi.b	#4,d6
	bne.s	3f
	move.w	0xb0(a6),d0
	asr.w	#2,d0
	move.w	d0,0xb0(a6)
	move.w	0xb2(a6),d0
	asr.w	#2,d0
	move.w	d0,0xb2(a6)
	moveq	#1,d6
3:	rts
t_c63c:
	move.w	d2,0x3584(a5)
	move.w	d0,0x30fc(a5)
	move.w	d1,0x3100(a5)
	move.w	d2,0x3104(a5)
	rts
t_c642:
	movem.l	d0-d1/a1,-(sp)
	move.b	2(a6),d5
	tst.b	0x30f4(a5)
	beq.s	1f
	move.b	3(a6),d0
	cmp.b	0x30f7(a5),d0
	bne.s	1f
	moveq	#3,d5
1:	bset	d5,0xa8(a6)
	move.b	3(a6),0xa5(a6)
	lea	t_cpl(pc),a1
	moveq	#3,d1
2:	movea.w	(a1)+,a0
	adda.l	a5,a0
	tst.b	(a0)
	beq.s	4f
	move.b	3(a0),d0
	cmp.b	3(a6),d0
	beq.s	4f
	tst.b	0xa6(a6)
	bpl.s	3f
	move.b	d0,0xa6(a6)
	bra.s	4f
3:	tst.b	0xa7(a6)
	bpl.s	4f
	move.b	d0,0xa7(a6)
4:	dbra	d1,2b
	movem.l	(sp)+,d0-d1/a1
	rts
t_cpl:	.word	0x3274,0x33f4,0x3574,0x30f4
t_c6d6:
	lea	0x3574(a5),a6
	jsr	0x8c6e2
	lea	0x30f4(a5),a6
	jmp	0x8c6e2
t_c730:
	lea	0x3574(a5),a6
	jsr	0x8c73c
	lea	0x30f4(a5),a6
	jmp	0x8c73c
t_c7a2:
	tst.b	0x3574(a5)
	beq.s	1f
	move.b	0x3577(a5),d1
	bset	d1,d0
1:	tst.b	0x30f4(a5)
	beq.s	2f
	move.b	0x30f7(a5),d1
	bset	d1,d0
2:	rts
t_bebe:
	move.b	d0,0x368d(a5)
	move.b	d0,0x320d(a5)
	move.w	d0,0x31ee(a5)
	move.b	#1,0x320e(a5)
	move.w	d0,0xb0(a6)
	rts
t_c010:
	move.b	d0,0x368e(a5)
	move.b	d0,0x320e(a5)
	jmp	0xa49e
t_c178:
	clr.b	0x34b4(a5)
	clr.b	0x3634(a5)
	clr.b	0x31b4(a5)
	rts
t_c1dc:
	clr.b	0x3634(a5)
	clr.b	0x31b4(a5)
	move.l	#0x4000000,4(a6)
	rts
t_cdc4:
	tst.b	0x30f4(a5)
	beq.s	1f
	cmp.w	0x30fc(a5),d2
	bgt.s	1f
	move.w	0x30fc(a5),d2
	lea	0x30f4(a5),a1
	move.l	a1,0xa4(a6)
1:	movem.l	d0-d3/a0-a1,-(sp)
	moveq	#0,d0
	jmp	0x8cdca
t_isp4:
	cmpa.w	#0xb0f4,a6		| v0.12: el propio P4
	bne.s	7f
	rts
7:	movem.l	d0-d1/a0,-(sp)
	movea.l	a6,a0
	moveq	#1,d1
1:	cmpi.w	#0x160,0x20(a0)
	bne.s	5f
	tst.b	0x30f4(a5)
	beq.s	5f
	move.b	3(a0),d0
	cmp.b	0x30f7(a5),d0
	bne.s	8f
	move.w	#0xb0f4,d0
	bra.s	2f
5:	move.w	0x70(a0),d0
	bne.s	2f
	move.w	0x68(a0),d0
2:	cmpi.w	#0xb0f4,d0
	beq.s	9f
	tst.w	d0
	beq.s	8f
	cmpi.w	#0xb274,d0
	beq.s	8f
	cmpi.w	#0xb3f4,d0
	beq.s	8f
	cmpi.w	#0xb574,d0
	beq.s	8f
	cmpi.w	#0x8000,d0
	bcs.s	8f
	movea.w	d0,a0
	dbra	d1,1b
8:	moveq	#1,d0
9:	movem.l	(sp)+,d0-d1/a0
	rts
t_car_end:

| ---- v0.10: boss target list (3a6ea) and target check (3a750) know P4 ----
;@ 3a768
	jsr	(t_3a768).l
	nop
	nop
	nop
;@ 105b80
t_3a768:
	subq.w	#1,d0
	lea	0x3574(a5),a1
	cmpa.l	a1,a0
	beq.s	1f
	lea	0x30f4(a5),a1
	cmpa.l	a1,a0
	beq.s	1f
	subq.w	#1,d0
1:	rts

| ---- v0.10: third scripted-walk init (1dac6) also resets P4; walker count includes P4 ----
;@ 1dace
	jsr	(dw_clr0).l
	nop
;@ 1db4a
	moveq	#3,d1
;@ 1db58
	jmp	(t_1db58).l
;@ 105bc0
t_1db58:
	subq.b	#1,0x4ef(a5)
	cmpi.b	#2,0x4ef(a5)
	ble.s	1f
	move.b	#2,0x4ef(a5)
1:	rts

| ---- v0.11: boss-intro walk targets (1e13a) for up to 4 players; the 4th goes behind the 3rd ----
;@ 1e13a
	jmp	(t_1e13a).l
;@ 104a40
t_1e13a:
	lea	0x1f10a,a0
	moveq	#0,d0
	move.b	0x4d9(a5),d0
	lsl.w	#4,d0
	adda.w	d0,a0
	lea	-16(sp),sp
	movea.l	sp,a2
	moveq	#0,d1
	lea	0x3274(a5),a1
	bsr.s	9f
	lea	0x33f4(a5),a1
	bsr.s	9f
	lea	0x3574(a5),a1
	bsr.s	9f
	lea	0x30f4(a5),a1
	bsr.s	9f
	tst.w	d1
	beq.s	8f
	move.w	d1,d3
	subq.w	#2,d3
	bmi.s	4f
1:	moveq	#0,d2
	movea.l	sp,a2
	move.w	d3,d0
2:	movea.l	(a2),a1
	movea.l	4(a2),a3
	move.w	8(a1),d2
	cmp.w	8(a3),d2
	bge.s	3f
	move.l	a3,(a2)
	move.l	a1,4(a2)
3:	addq.l	#4,a2
	dbra	d0,2b
	dbra	d3,1b
4:	movea.l	sp,a2
	cmpi.w	#4,d1
	bne.s	5f
	movea.l	(a2)+,a1
	move.w	(a0),d2
	beq.s	41f
	addi.w	#0x30,d2
41:	move.w	d2,0xdc(a1)
	move.w	6(a0),0xde(a1)
	subq.w	#1,d1
5:	movea.l	(a2)+,a1
	move.w	(a0)+,0xdc(a1)
	move.w	(a0)+,0xde(a1)
	subq.w	#1,d1
	bne.s	5b
8:	lea	16(sp),sp
	rts
9:	tst.b	(a1)
	beq.s	91f
	move.l	a1,(a2)+
	addq.w	#1,d1
91:	rts

| ---- v0.11: weapon panel (2388e) for the P4 panel task ($0=3) uses the P4 struct and its own state ----
;@ 2395c
	jmp	(t_2395c).l
;@ 104b40
t_2395c:
	cmpi.b	#3,(a6)
	beq.s	1f
	lea	0x3574(a5),a2
	tst.w	0xb4(a2)
	beq.s	0f
	jmp	0x23968
0:	jmp	0x23992
1:	lea	0x30f4(a5),a2
	tst.w	0xb4(a2)
	beq.s	2f
	move.w	#1,0xfff944
	move.w	0xfff946,-0x70a8(a5)
	move.w	0xfff948,-0x70a0(a5)
	jsr	0x239b0
	jsr	0x23a24
	move.w	-0x70a0(a5),0xfff948
	move.w	-0x70a8(a5),0xfff946
	jmp	0x239aa
2:	tst.w	0xfff944
	beq.s	3f
	clr.w	0xfff944
	clr.w	0xfff948
	jsr	0x23ec0
3:	jmp	0x239aa

| ---- v0.11: death/continue panel clears (7f86, 7fca) use the 12-column slot of the right player ----
;@ 7f90
	jmp	(t_clr5).l
;@ 7fd4
	jmp	(t_clr4).l
;@ 104c70
t_clr5:
	moveq	#5,d1
	bra.s	1f
t_clr4:
	moveq	#4,d1
1:	jsr	slotk
	divu.w	#0x80,d0
	lea	-0x1200(a5),a0
	move.b	d0,(a0)
	move.b	#2,1(a0)
	move.b	#12,2(a0)
	move.b	d1,3(a0)
	jsr	0xf94
	move.b	#1,-0x7134(a5)
	cmpa.w	#0xb0f4,a6
	beq.s	3f
	moveq	#0,d0
	move.b	2(a6),d0
	lea	-0x7133(a5),a0
	move.b	#1,0(a0,d0.w)
	rts
3:	move.b	#1,0x7914(a5)
	rts

| ---- v0.11: CREDIT / COIN / FREE PLAY line of a slot fits the 12 columns (was 14 + digit, spilling into the next slot) ----
;@ 83eb
	.ascii	"  CREDIT   @"
;@ 83fa
	.word	0x0180,0x43,0x52,0x45,0x44,0x49,0x54,0x20,0x28,0x20,0x2f,0x20,0x29,0x4040
;@ 8394
	.word	0x0300
;@ 839a
	.word	0x0302
;@ 839e
	.word	0x0400
;@ 83a4
	.word	0x0402
;@ 83ac
	.word	0x0500
;@ 83b2
	.word	0x0502
;@ 841b
	.ascii	"   COIN    @"
;@ 842b
	.ascii	" FREE PLAY  @"
