| ===== P4 player struct at FFB0F4 ($30f4(a5)), credit record at $3264(a5) =====
	.set	P1, 0x3274
	.set	P2, 0x33f4
	.set	P3, 0x3574
	.set	P4, 0x30f4
	.set	P4REC, -0x1100

| --- init calls ---
;@ a774
	jsr	(init_p3p4).l
;@ a8c0
	jsr	(init_p3p4).l
;@ 7080
	jsr	(init_by_idx).l

| --- idle/join state machine per player (6c7e: lea P3; lea $49a,a4; bsr 6d60) ---
;@ 6c7e
	jsr	(st_6c7e).l
	nop
	nop
	nop

| --- per-player loop at 7562 ---
;@ 7574
	jmp	(st_7574).l

| --- edge-triggered input fetch by index (7062 = idx 2 path) ---
;@ 7062
	jmp	(st_7062).l

| --- start-button mask by index ---
;@ 6fc6
	jsr	(st_mask).l
	nop
;@ 7522
	jsr	(st_mask).l
	nop

| --- in-game: input latch/handler per player (018872: lea P3; jsr 9a146) ---
;@ 18872
	jsr	(st_18872).l
	nop
	nop
| --- in-game update loops ---
;@ 188be
	jmp	(st_188be).l
;@ 18930
	jmp	(st_18930).l

| --- per-player loop 6714..: (671c: lea P2; bsr 6728; lea P3) ---
;@ 671c
	jsr	(st_671c).l
	bra.w	0x6900

| --- active player count (6584) ---
;@ 6584
	jsr	(st_6584).l
	nop
	nop
	nop
	nop
	nop
	nop

| --- camera bounds (020ab0: lea $ffb574.l,a0; bsr 20af2) ---
;@ 20ab0
	jsr	(st_20ab0).l
	nop
	nop

;@ 106480
init_p4:
	lea	P4(a5),a0
	jsr	0x4d8e
	move.b	#2,2(a0)		| share P3's index: all per-index tables reuse P3 entries
	move.b	#0x30,0x5e(a0)
	move.b	#2,0x118(a0)		| v0.6: P3 voice slot (3 read past the per-character sound tables)
	jmp	0x4dd6
init_p3p4:
	jsr	0x4d76
	bra.s	init_p4
init_by_idx:
	cmpa.w	#0xb0f4,a6
	beq.s	init_p4
	jmp	0x4d76

st_6c7e:
	lea	P3(a5),a6
	lea	0x49a(a5),a4
	jsr	0x6d60
	move.b	#2,P4+2(a5)
	lea	P4(a5),a6
	lea	P4REC(a5),a4
	jsr	0x6d60
	rts

st_7574:
	lea	P3(a5),a6
	jsr	0x7580
	lea	P4(a5),a6
	jsr	0x7580
	movea.w	(a7)+,a6
	rts

st_7062:
	cmpa.w	#0xb0f4,a6
	beq.s	1f
	move.b	0x18(a5),d0
	move.b	0x1d(a5),d1
	eor.b	d1,d0
	and.b	0x18(a5),d0
	rts
1:	move.b	0x19(a5),d0
	move.b	0x1e(a5),d1
	eor.b	d1,d0
	and.b	0x19(a5),d0
	rts

| entered with Z from "subq.b #1,d2" (d2 = idx-1)
st_mask:
	beq.s	1f
	move.b	#4,d1
	cmpa.w	#0xb0f4,a6
	bne.s	2f
	move.b	#0x20,d1
2:	rts
1:	move.b	#2,d1
	rts

st_18872:
	lea	P3(a5),a6
	jsr	0x9a146
	lea	P4(a5),a6
	jmp	0x9a146

st_188be:
	lea	P3(a5),a6
	tst.b	(a6)
	beq.s	1f
	cmpi.b	#0xe,0x2e(a6)
	beq.s	1f
	jsr	0x18952
1:	lea	P4(a5),a6
	tst.b	(a6)
	beq.s	2f
	cmpi.b	#0xe,0x2e(a6)
	beq.s	2f
	jmp	0x18952
2:	rts

st_18930:
	lea	P3(a5),a6
	tst.b	(a6)
	beq.s	1f
	cmpi.b	#0xe,0x2e(a6)
	bne.s	1f
	jsr	0x18952
1:	lea	P4(a5),a6
	tst.b	(a6)
	beq.s	2f
	cmpi.b	#0xe,0x2e(a6)
	bne.s	2f
	jmp	0x18952
2:	rts

st_671c:
	lea	P2(a5),a6
	jsr	0x6728
	lea	P3(a5),a6
	jsr	0x6728
	lea	P4(a5),a6
	jmp	0x6728

st_6584:
	tst.b	P3(a5)
	beq.s	1f
	tst.b	P3+4(a5)
	beq.s	1f
	addq.w	#1,d0
1:	tst.b	P4(a5)
	beq.s	2f
	tst.b	P4+4(a5)
	beq.s	2f
	addq.w	#1,d0
2:	cmpi.w	#3,d0		| v0.4: with 4 players behave like 3 ($4ef max 2; the game's tables only go to 2)
	bls.s	3f
	moveq	#3,d0
3:	rts

st_20ab0:
	lea	0xffb574,a0
	jsr	0x20af2
	lea	0xffb0f4,a0
	jmp	0x20af2

| --- HUD redraw loop (162be): add P4 after P3 ---
;@ 162e6
	jmp	(st_hud34).l
;@ 106700
st_hud34:
	tst.b	P3(a5)
	beq.s	1f
	lea	P3(a5),a6
	jsr	0x162f8
1:	tst.b	P4(a5)
	beq.s	2f
	lea	P4(a5),a6
	jmp	0x162f8
2:	rts
