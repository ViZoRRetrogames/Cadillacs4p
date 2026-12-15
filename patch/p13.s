| ===================== v0.14 =====================
| ---- pantalla del jefe con cuenta atras (4d0=$10): el jugador muerto ve INSERT COIN / PUSH START en su hueco, como los que no juegan ----
;@ 7338
	jsr	(t_dead).l
	bne.w	0x73be

;@ 104e44
t_dead:	cmpi.b	#4,0x4d1(a5)
	beq.s	9f
	movem.l	d0-d7/a0-a6,-(sp)
	bsr.s	t_deadmsg
	movem.l	(sp)+,d0-d7/a0-a6
	moveq	#1,d0
9:	rts
t_deadmsg:
	tst.b	0x46b(a5)
	beq.s	1f
	jmp	0x6f5a
1:	tst.b	0x472(a5)
	bne.s	2f
	move.b	3(a4),d0
	move.b	1(a4),d1
	bra.s	3f
2:	move.b	0x46a(a5),d0
	move.b	0x475(a5),d1
3:	tst.b	d0
	bne.s	4f
	tst.b	d1
	bne.s	4f
	jmp	0x6dfc
4:	jmp	0x6edc
