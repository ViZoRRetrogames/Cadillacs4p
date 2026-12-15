-- license:GPL_2.0
-- copyright-holders:Robbbert
---------------------------------------------------------------------------
--
--   hbmame.lua
--
--   HBMAME target makefile
--
---------------------------------------------------------------------------

--------------------------------------------------
-- specify available CPU cores
---------------------------------------------------

CPUS["ADSP21XX"] = true
CPUS["ADSP2106X"] = true -- model2
CPUS["ARM"] = true
CPUS["ARM7"] = true
CPUS["CCPU"] = true
CPUS["DSP16"] = true
CPUS["E1"] = true -- vamphalf
CPUS["ES5510"] = true
CPUS["FR"] = true
CPUS["G65816"] = true -- snesb
CPUS["H8"] = true -- seta2
CPUS["H6280"] = true
CPUS["HD6309"] = true
CPUS["I8085"] = true
CPUS["I8089"] = true
CPUS["I86"] = true
CPUS["I960"] = true -- model2
CPUS["KC80"] = true -- ddenlovr
CPUS["K056734"] = true -- konamigx
CPUS["M37710"] = true -- namcona1
CPUS["M6502"] = true
CPUS["M6800"] = true
CPUS["M6805"] = true
CPUS["M6809"] = true
CPUS["M680X0"] = true
CPUS["MB88XX"] = true
CPUS["MB86233"] = true -- model2
CPUS["MB86235"] = true -- model2
CPUS["MCS48"] = true
CPUS["MCS51"] = true
CPUS["MN10200"] = true
CPUS["NEC"] = true
CPUS["PSX"] = true
CPUS["S2650"] = true
CPUS["SCUDSP"] = true -- stv
CPUS["SH"] = true
CPUS["SM510"] = true
CPUS["SPC700"] = true -- snesb
CPUS["SSP1601"] = true
CPUS["TLCS90"] = true
CPUS["TMS320C1X"] = true
CPUS["TMS320C3X"] = true
CPUS["TMS340X0"] = true
CPUS["TMS57002"] = true
CPUS["PIC16C5X"] = true
CPUS["UPD7725"] = true  -- segas32
CPUS["UPD7810"] = true
CPUS["V60"] = true  -- segas32
CPUS["V810"] = true
CPUS["Z180"] = true
CPUS["Z80"] = true
CPUS["Z8000"] = true  -- polepos

--------------------------------------------------
-- specify available sound cores
--------------------------------------------------

SOUNDS["FLOPPYSOUND"] = true

--------------------------------------------------
-- specify available video cores
--------------------------------------------------

--VIDEOS["BUFSPRITE"] = true

--------------------------------------------------
-- specify available machine cores
--------------------------------------------------

MACHINES["6522VIA"] = true
MACHINES["6821PIA"] = true
MACHINES["6840PTM"] = true -- ginganin
MACHINES["68681"] = true
MACHINES["7200FIFO"] = true
MACHINES["AAKARTDEV"] = true
MACHINES["ACIA6850"] = true -- seta
MACHINES["ACORN_VIDC"] = false -- armdemo, MNW
MACHINES["ADC0804"] = true
MACHINES["ADC0808"] = true
MACHINES["ADC083X"] = true -- seta
MACHINES["ADC0844"] = true
MACHINES["AM9517A"] = true -- model1
MACHINES["AT28C16"] = true -- zn
MACHINES["BANKDEV"] = true
MACHINES["CXD1095"] = true
MACHINES["EEPROMDEV"] = true
MACHINES["ER2055"] = true
MACHINES["FDC_PLL"] = true
MACHINES["I2CMEM"] = true
MACHINES["I8243"] = true
MACHINES["I8251"] = true
MACHINES["I8255"] = true
MACHINES["IDECTRL"] = true
MACHINES["INPUT_MERGER"] = true
MACHINES["INTELFLASH"] = true
MACHINES["GEN_FIFO"] = true
MACHINES["GEN_LATCH"] = true
MACHINES["I8257"] = true
MACHINES["K053252"] = true
MACHINES["K054321"] = true -- mystwarr
MACHINES["LATCH8"] = true
MACHINES["LDPR8210"] = true
MACHINES["MB3773"] = true
MACHINES["MB8421"] = true
MACHINES["MB14241"] = true
MACHINES["MB87078"] = true
MACHINES["MB89352"] = true  -- segas32
MACHINES["MB89374"] = true  -- model1
MACHINES["MCF5206E"] = true -- seta2
MACHINES["MIOT6530"] = true
MACHINES["MSM6242"] = true -- namcona1
MACHINES["MSM6253"] = true
MACHINES["NETLIST"] = true
MACHINES["NSCSI"] = true -- cps3
MACHINES["OUTPUT_LATCH"] = true
MACHINES["PIC8259"] = true -- m92
MACHINES["PIT8253"] = true -- seta
MACHINES["RIOT6532"] = true
MACHINES["RP5C01"] = true
MACHINES["RP5H01"] = true
MACHINES["RSTBUF"] = true -- dynax, ddenlovr
MACHINES["RTC9701"] = true -- cv1k
MACHINES["SEGA_SCU"] = true -- stv
MACHINES["SERFLASH"] = true -- cv1k
MACHINES["SMPC"] = true -- stv
MACHINES["STVCD"] = true -- stv
MACHINES["S_SMP"] = true -- snes
MACHINES["TC0091LVC"] = true
MACHINES["TE7750"] = true
MACHINES["TICKET"] = true
MACHINES["TIMEKPR"] = true
MACHINES["TMP68301"] = true -- seta2
MACHINES["TMS1024"] = true -- docastle
MACHINES["TMS6100"] = true
MACHINES["TTL74153"] = true
MACHINES["TTL74157"] = true
MACHINES["TTL74259"] = true
MACHINES["TTL7474"] = true -- scramble
MACHINES["UPD1990A"] = true
MACHINES["UPD4701"] = true
MACHINES["UPD4992"] = true
MACHINES["UPD7001"] = true
MACHINES["V3021"] = true
MACHINES["WATCHDOG"] = true
MACHINES["WD33C93"] = true
MACHINES["WD33C9X"] = true -- cps3
MACHINES["WD_FDC"] = true
MACHINES["Z80CTC"] = true
MACHINES["Z80DAISY"] = true
MACHINES["Z80PIO"] = true
MACHINES["Z80SIO"] = true -- ddenlovr

--------------------------------------------------
-- specify available bus cores
--------------------------------------------------

BUSES["ATA"] = true
BUSES["GENERIC"] = true
BUSES["NSCSI"] = true
BUSES["NES_CTRL"] = true -- playch10
BUSES["SAT_CTRL"] = true -- stv

--------------------------------------------------
-- this is the list of driver libraries that
-- comprise MAME plus hbmame.lst which contains
-- the list of drivers
--------------------------------------------------

function linkProjects_hbmame_dimo(_target, _subtarget)
	links {
		"capcom",
		"devices",
	}
end

function createHBMAMEProjects(_target, _subtarget, _name)
	project (_name)
	targetsubdir(_target .."_" .. _subtarget)
	kind (LIBTYPE)
	uuid (os.uuid("drv-" .. _target .."_" .. _subtarget .. "_" .._name))
--	addprojectflags() -- no idea if this is needed, seems to work fine without it
	precompiledheaders()

	includedirs {
		MAME_DIR .. "src/osd",
		MAME_DIR .. "src/emu",
		MAME_DIR .. "src/devices",
		MAME_DIR .. "src/hbmame/includes",
		MAME_DIR .. "src/hbmame",
		MAME_DIR .. "src/mame",
		MAME_DIR .. "src/mame/shared",
		MAME_DIR .. "src/lib",
		MAME_DIR .. "src/lib/util",
		MAME_DIR .. "src/lib/netlist",
		MAME_DIR .. "3rdparty",
		MAME_DIR .. "3rdparty/zlib",
		GEN_DIR  .. "mame/layout",
		GEN_DIR  .. "hbmame/layout",
	}
	includedirs {
		ext_includedir("flac"),
		ext_includedir("glm"), -- model1
	}
end

function createProjects_hbmame_dimo(_target, _subtarget)
--------------------------------------------------
-- manufacturer-specific groupings for drivers
--------------------------------------------------

--

createHBMAMEProjects(_target, _subtarget, "capcom")
files {
	MAME_DIR .. "src/hbmame/drivers/cps1.cpp",
	MAME_DIR .. "src/hbmame/drivers/cps1_v.cpp",
	MAME_DIR .. "src/hbmame/drivers/cps1mis.cpp",
	MAME_DIR .. "src/mame/capcom/kabuki.cpp",
}







































createHBMAMEProjects(_target, _subtarget, "devices")
files {
	MAME_DIR .. "src/devices/bus/ata/hdd.cpp",
	MAME_DIR .. "src/devices/bus/pccard/ataflash.cpp",
--	MAME_DIR .. "src/devices/bus/rs232/rs232.cpp",
	MAME_DIR .. "src/devices/cpu/z80/mc8123.cpp",
	MAME_DIR .. "src/devices/machine/atahle.cpp",
	MAME_DIR .. "src/devices/machine/atastorage.cpp",
	MAME_DIR .. "src/devices/machine/cat702.cpp",
	MAME_DIR .. "src/devices/machine/ds2430a.cpp",
	MAME_DIR .. "src/devices/machine/mb87030.cpp",
	MAME_DIR .. "src/devices/machine/sega_md_ioport.cpp",
	MAME_DIR .. "src/devices/machine/mos6530.cpp",
	MAME_DIR .. "src/devices/machine/nandflash.cpp",
	MAME_DIR .. "src/devices/machine/nmk112.cpp",
	MAME_DIR .. "src/devices/machine/quadmouse.cpp",
	MAME_DIR .. "src/devices/machine/segacrpt_device.cpp",
	MAME_DIR .. "src/devices/machine/segacrp2_device.cpp",
	MAME_DIR .. "src/devices/machine/z80dma.cpp",
	MAME_DIR .. "src/devices/sound/astrocde.cpp",
	MAME_DIR .. "src/devices/sound/ay8910.cpp",
	MAME_DIR .. "src/devices/sound/beep.cpp",
	MAME_DIR .. "src/devices/sound/bsmt2000.cpp",
	MAME_DIR .. "src/devices/sound/c140.cpp",
	MAME_DIR .. "src/devices/sound/c6280.cpp",
	MAME_DIR .. "src/devices/sound/cdda.cpp",
	MAME_DIR .. "src/devices/sound/dac.cpp",
	MAME_DIR .. "src/devices/sound/digitalk.cpp",
	MAME_DIR .. "src/devices/sound/discrete.cpp",
	MAME_DIR .. "src/devices/sound/dmadac.cpp",
	MAME_DIR .. "src/devices/sound/es5506.cpp",
	MAME_DIR .. "src/devices/sound/esqpump.cpp",
	MAME_DIR .. "src/devices/sound/gew.cpp",
	MAME_DIR .. "src/devices/sound/i5000.cpp",
	MAME_DIR .. "src/devices/sound/ics2115.cpp",
	MAME_DIR .. "src/devices/sound/iremga20.cpp",
	MAME_DIR .. "src/devices/sound/hc55516.cpp",
	MAME_DIR .. "src/devices/sound/k005289.cpp",
	MAME_DIR .. "src/devices/sound/k007232.cpp",
	MAME_DIR .. "src/devices/sound/k051649.cpp",
	MAME_DIR .. "src/devices/sound/k053260.cpp",
	MAME_DIR .. "src/devices/sound/k054321.cpp",
	MAME_DIR .. "src/devices/sound/k054539.cpp",
	MAME_DIR .. "src/devices/sound/k056800.cpp",
	MAME_DIR .. "src/devices/sound/lc7535.cpp",
	MAME_DIR .. "src/devices/sound/mb87077.cpp",
	MAME_DIR .. "src/devices/sound/msm5205.cpp",
	MAME_DIR .. "src/devices/sound/msm5232.cpp",
	MAME_DIR .. "src/devices/sound/mpeg_audio.cpp",
	MAME_DIR .. "src/devices/sound/multipcm.cpp",
	MAME_DIR .. "src/devices/sound/n63701x.cpp",
	MAME_DIR .. "src/devices/sound/namco.cpp",
	MAME_DIR .. "src/devices/sound/nes_apu.cpp",
	MAME_DIR .. "src/devices/sound/okiadpcm.cpp",
	MAME_DIR .. "src/devices/sound/okim6295.cpp",
	MAME_DIR .. "src/devices/sound/okim9810.cpp",
	MAME_DIR .. "src/devices/sound/pokey.cpp",
	MAME_DIR .. "src/devices/sound/qs1000.cpp",
	MAME_DIR .. "src/devices/sound/qsound.cpp",
	MAME_DIR .. "src/devices/sound/qsoundhle.cpp",
	MAME_DIR .. "src/devices/sound/rf5c68.cpp",
	MAME_DIR .. "src/devices/sound/scsp.cpp",
	MAME_DIR .. "src/devices/sound/scspdsp.cpp",
	MAME_DIR .. "src/devices/sound/s_dsp.cpp",
	MAME_DIR .. "src/devices/sound/segapcm.cpp",
	MAME_DIR .. "src/devices/sound/sn76477.cpp",
	MAME_DIR .. "src/devices/sound/sn76496.cpp",
	MAME_DIR .. "src/devices/sound/snkwave.cpp",
	MAME_DIR .. "src/devices/sound/sp0250.cpp",
	MAME_DIR .. "src/devices/sound/spkrdev.cpp",
	MAME_DIR .. "src/devices/sound/spu.cpp",
	MAME_DIR .. "src/devices/sound/spu_tables.cpp",
	MAME_DIR .. "src/devices/sound/spureverb.cpp",
	MAME_DIR .. "src/devices/sound/st0016.cpp",
	MAME_DIR .. "src/devices/sound/ta7630.cpp",
	MAME_DIR .. "src/devices/sound/tc8830f.cpp",
	MAME_DIR .. "src/devices/sound/tms36xx.cpp",
	MAME_DIR .. "src/devices/sound/tms5110.cpp",
	MAME_DIR .. "src/devices/sound/tms5220.cpp",
	MAME_DIR .. "src/devices/sound/upd7759.cpp",
	MAME_DIR .. "src/devices/sound/vlm5030.cpp",
	MAME_DIR .. "src/devices/sound/votrax.cpp",
	MAME_DIR .. "src/devices/sound/x1_010.cpp",
	MAME_DIR .. "src/devices/sound/ymf271.cpp",
	MAME_DIR .. "src/devices/sound/ymopl.cpp",
	MAME_DIR .. "src/devices/sound/ymopm.cpp",
	MAME_DIR .. "src/devices/sound/ymopn.cpp",
	MAME_DIR .. "src/devices/sound/ymz280b.cpp",
	MAME_DIR .. "src/devices/sound/ymz770.cpp",
	MAME_DIR .. "src/devices/sound/zsg2.cpp",
	MAME_DIR .. "src/devices/video/315_5124.cpp",
	MAME_DIR .. "src/devices/video/315_5313.cpp",
	MAME_DIR .. "src/devices/video/avgdvg.cpp",
	MAME_DIR .. "src/devices/video/bufsprite.cpp",
	MAME_DIR .. "src/devices/video/hd44780.cpp",
	MAME_DIR .. "src/devices/video/hd63484.cpp",
	MAME_DIR .. "src/devices/video/k053936.cpp",
	MAME_DIR .. "src/devices/video/mc6845.cpp",
	MAME_DIR .. "src/devices/video/ppu2c0x.cpp",
	MAME_DIR .. "src/devices/video/psx.cpp",
	MAME_DIR .. "src/devices/video/snes_ppu.cpp",
	MAME_DIR .. "src/devices/video/tlc34076.cpp",
	MAME_DIR .. "src/devices/video/tmap038.cpp",
	MAME_DIR .. "src/devices/video/tms34061.cpp",
	MAME_DIR .. "src/devices/video/x1_001.cpp",
	MAME_DIR .. "src/devices/video/x1_020_dx_101.cpp",
}

end

