# Cadillacs & Dinosaurs: 4 Players Edition

<p align="center"><img src="img/logo_vizor.png" width="140" alt="ViZoR Hacks & Retro"></p>

**[Español](#español) · [English](#english)**

> **Aviso / Disclaimer.** Hack de fans no oficial, sin relación con Capcom. *Cadillacs & Dinosaurs* © Capcom. **Este repositorio no incluye ROM** ni datos del juego: solo el código del parche, las herramientas y el driver. Necesitas tu propio volcado de la placa original.
> Unofficial fan hack, not affiliated with Capcom. *Cadillacs & Dinosaurs* © Capcom. **No ROMs or game data are included**: only the patch source, tools and driver. You need your own dump of the original board.

![Título, selección y partida a 4 jugadores](img/capturas_v03.png)

![Marcador de 4 jugadores y recuento de fin de fase](img/v08_paneles_y_recuento_4p.png)

---

## Español

### Qué es

Un hack del arcade *Cadillacs & Dinosaurs* (Capcom, CPS1, 1993) que añade un **cuarto jugador**. El original admite 3. La placa QSound de Capcom ya tenía un puerto para el jugador 4 (lo usa Slam Masters), pero el juego no lo leía. Este hack modifica el programa 68000 y la ROM de gráficos para que los 4 jugadores jueguen a la vez. La **dificultad está adaptada a 4 jugadores**: con el cuarto jugador en partida el juego usa la dificultad de 3 jugadores más un pequeño plus, para compensar que hay uno más.

Versión actual: **0.14**, sobre el set World `dino` (930201). Se juega en **HBMAME** con el set `dimovzr`, porque el MAME estándar declara el puerto del P4 como "no usado".

### Qué cambia

- **Jugador 4 completo:** sus propios controles (`0xF1C003`), COIN 4 y START 4. Entra desde el título, en la selección o a mitad de partida.
- **Marcador a 4 huecos** de 12 columnas: retrato, vidas, nombre, puntos y barra de vida. El panel del enemigo sale bajo el hueco de cada jugador.
- **Selección de personaje a 4** con un panel 4P verde, un "4" dibujado nuevo y la etiqueta "4P" sobre el personaje. No se puede repetir personaje.
- **Título** con el logo de ViZoR, "4 PLAYERS EDITION", la versión, y 4 huecos PUSH START con sus créditos.
- **Juego:** cámara, puertas, paseos guiados, jefes, enemigos que eligen objetivo entre los 4, lista de golpes de 4 jugadores, el Cadillac del episodio 3 (el P4 sube y conduce), voces, "Let's fly!" en pareja, continuar y fin de partida.
- **Puntos y recuento de fin de fase a 4 columnas**, con M.V.P. y golpe final. Récord con las siglas del P4.
- **Dificultad:** con 4 jugadores se usa la del juego a 3, más un plus pequeño mientras juega el P4 (ajustable en `patch/p5.s`). Con 1 a 3 jugadores el juego no cambia.

Más capturas en [`img/`](img/) (por ejemplo [`p4_demo.gif`](img/p4_demo.gif) y el [coche con el P4](img/v09_coche_4p.png)). El historial detallado por versión y las direcciones de memoria están en [`docs/NOTAS_TECNICAS.md`](docs/NOTAS_TECNICAS.md).

### Novedades

- **0.14:** en la pantalla del jefe con la cuenta atrás, el hueco del jugador que acaba de morir muestra INSERT COIN / JOIN-IN (o PUSH START si hay créditos), igual para los 4 jugadores. En el original ese hueco se quedaba vacío.
- **0.13:** los carteles JOIN-IN / INSERT COIN / CONTINUE? del P4 salen en su propio hueco. Al continuar, el P4 cambia y elige personaje con su mando y su botón.
- **0.12:** el P4 continúa con su START; "Let's fly!" en pareja con el P4; el panel del enemigo ya no se corta con el P3 y el P4; siglas del récord para el P4.

### Cómo funciona (resumen)

El jugador 4 vive en una estructura nueva en `FFB0F4`, liberada al reducir una reserva de objetos de 48 a 45. Internamente usa el **mismo índice que el jugador 3**, así las ~100 tablas indexadas por jugador no se salen de rango. Solo donde importa quién es (mandos, START, créditos, puntos, marcador, objetivos de los enemigos...) se distingue al P4 comparando con `FFB0F4`. El código nuevo va en rellenos de ceros del programa. Los gráficos nuevos van en tiles de kanji que solo usa la versión japonesa.

### Cómo compilarlo

Necesitas Linux (o WSL/MSYS2), `python3` con Pillow, `binutils-m68k-linux-gnu` y **tu propio** `dino.zip` (set World 930201 de MAME).

```bash
sudo apt install binutils-m68k-linux-gnu python3-pil unzip
mkdir roms && cp /ruta/a/tu/dino.zip roms/
scripts/build.sh salida            # crea salida/dino.zip parcheado (nombres de MAME)
python3 scripts/mkset.py salida/dino.zip /ruta/a/tu/qsound.zip dimovzr.zip
```

`mkset.py` crea el set `dimovzr.zip` para HBMAME y comprueba sus CRC contra el driver. Si todas salen `OK`, tienes la versión 0.14 exacta.

Después hay que añadir el set a HBMAME y compilarlo: aplica [`hbmame/dimovzr_hbmame.patch`](hbmame/dimovzr_hbmame.patch) sobre el código de [HBMAME](https://github.com/Robbbert/hbmame). Los pasos, la compilación rápida (solo CPS1) y los controles del P4 están en [`hbmame/LEEME_HBMAME.md`](hbmame/LEEME_HBMAME.md).

`scripts/build.sh salida test` genera la versión de pruebas, donde los scripts Lua de `scripts/` controlan al P4 en MAME.

### Qué hay en el repositorio

| Carpeta | Contenido |
|---|---|
| `patch/` | El hack en ensamblador 68000 (GNU as), `p1.s` a `p11.s`. |
| `scripts/` | Montaje (`build.sh`, `build.py`, `patcher.py`, `gfxpatch.py`, `mkset.py`), generadores de código y gráficos, y el arnés de pruebas Lua para MAME. |
| `hbmame/` | Driver `dimovzr` para HBMAME (parche y texto) y un subtarget para compilar solo CPS1. |
| `docs/` | Notas técnicas e historial de versiones. |
| `img/` | Capturas y logo. |

### Estado y pendiente

Probado con partidas automáticas de 3 y 4 jugadores en MAME y con mandos reales del P4 en HBMAME. Falta revisar el final del juego y afinar la dificultad con más partidas a mano. Ver las limitaciones en las [notas técnicas](docs/NOTAS_TECNICAS.md#limitaciones-conocidas-lo-que-falta).

### Licencia

[CC BY-NC-SA 4.0](LICENSE): puedes compartir y modificar este trabajo citando a ViZoR, sin uso comercial y con la misma licencia. Cubre solo el código, las herramientas, los gráficos nuevos y la documentación del hack; *Cadillacs & Dinosaurs* y sus datos son de Capcom. Los archivos derivados de HBMAME siguen su licencia.

### Créditos

Hack de **ViZoR (ViZoR Hacks & Retro)**. Juego original de Capcom. HBMAME es de Robbbert y sus colaboradores; `hbmame/build_rapido/dimo.lua` deriva de su `hbmame.lua` (GPL-2.0).

---

## English

### What it is

A hack of the arcade game *Cadillacs & Dinosaurs* (Capcom, CPS1, 1993) that adds a **fourth player**. The original supports 3. Capcom's QSound board already had a player 4 input port (Slam Masters uses it), but this game never read it. The hack changes the 68000 program and the graphics ROM so all 4 players can play at once. **Difficulty is adapted for 4 players**: with the fourth player in the game it uses the 3-player difficulty plus a small extra bonus, to make up for the additional player.

Current version: **0.14**, based on the World set `dino` (930201). It runs in **HBMAME** as the `dimovzr` set, because stock MAME marks the P4 port as "unused".

### What changes

- **Full player 4:** own controls (`0xF1C003`), COIN 4 and START 4. Joins from the title screen, at character select or mid-game.
- **4-slot HUD**, 12 columns each: portrait, lives, name, score and health bar. The enemy panel appears under each player's slot.
- **4-player character select** with a green 4P panel, a newly drawn "4" and a "4P" tag over the character. Characters can't be repeated.
- **Title screen** with the ViZoR logo, "4 PLAYERS EDITION", the version, and 4 PUSH START slots with their credits.
- **Gameplay:** camera, doors, scripted walks, bosses, enemies choosing targets among all 4, 4-player hit list, the episode 3 Cadillac (P4 can ride and drive), voices, "Let's fly!" team-ups, continue and game over.
- **Scoring and end-of-stage tally in 4 columns**, with M.V.P. and final blow. High score entry for P4.
- **Difficulty:** with 4 players it uses the 3-player setting, plus a small bonus while P4 is playing (tunable in `patch/p5.s`). With 1 to 3 players the game is unchanged.

More screenshots in [`img/`](img/) (for example [`p4_demo.gif`](img/p4_demo.gif) and [P4 in the car](img/v09_coche_4p.png)). The detailed per-version history and memory addresses are in [`docs/NOTAS_TECNICAS.md`](docs/NOTAS_TECNICAS.md) (Spanish).

### What's new

- **0.14:** on the boss countdown screen, the slot of the player who just died shows INSERT COIN / JOIN-IN (or PUSH START with credits), the same for all 4 players. In the original that slot stayed empty.
- **0.13:** P4's JOIN-IN / INSERT COIN / CONTINUE? messages appear in its own slot. When continuing, P4 changes and picks a character with its own stick and button.
- **0.12:** P4 continues with its own START; "Let's fly!" team-ups with P4; the enemy panel no longer gets cut when P3 and P4 play; high score initials for P4.

### How it works (short version)

Player 4 lives in a new structure at `FFB0F4`, freed by shrinking an object pool from 48 to 45 entries. Internally it shares **player 3's index**, so the ~100 per-player tables never go out of range. Only where identity matters (inputs, START, credits, score, HUD, enemy targeting...) is P4 told apart by comparing against `FFB0F4`. New code goes into zero-filled padding in the program ROM. New graphics use kanji tiles that only the Japanese version needs.

### How to build

You need Linux (or WSL/MSYS2), `python3` with Pillow, `binutils-m68k-linux-gnu` and **your own** `dino.zip` (MAME World set 930201).

```bash
sudo apt install binutils-m68k-linux-gnu python3-pil unzip
mkdir roms && cp /path/to/your/dino.zip roms/
scripts/build.sh out               # writes the patched out/dino.zip (MAME names)
python3 scripts/mkset.py out/dino.zip /path/to/your/qsound.zip dimovzr.zip
```

`mkset.py` builds the HBMAME set `dimovzr.zip` and checks its CRCs against the driver. If they all say `OK`, you have exactly version 0.14.

Then add the set to HBMAME and compile it: apply [`hbmame/dimovzr_hbmame.patch`](hbmame/dimovzr_hbmame.patch) to the [HBMAME](https://github.com/Robbbert/hbmame) source. The steps, the fast CPS1-only build and the P4 controls are in [`hbmame/LEEME_HBMAME.md`](hbmame/LEEME_HBMAME.md) (Spanish).

`scripts/build.sh out test` builds the test version, where the Lua scripts in `scripts/` drive P4 in MAME.

### Repository layout

| Folder | Contents |
|---|---|
| `patch/` | The hack in 68000 assembly (GNU as), `p1.s` to `p11.s`. |
| `scripts/` | Build tools (`build.sh`, `build.py`, `patcher.py`, `gfxpatch.py`, `mkset.py`), code and graphics generators, and the Lua test harness for MAME. |
| `hbmame/` | The `dimovzr` HBMAME driver (patch and plain text) and a subtarget that builds CPS1 only. |
| `docs/` | Technical notes and version history. |
| `img/` | Screenshots and logo. |

### Status and to do

Tested with automated 3- and 4-player runs in MAME and with real P4 controls in HBMAME. Still to do: check the game ending and fine-tune difficulty after more hands-on play. See the known limitations in the [technical notes](docs/NOTAS_TECNICAS.md#limitaciones-conocidas-lo-que-falta).

### License

[CC BY-NC-SA 4.0](LICENSE): you may share and adapt this work with credit to ViZoR, for non-commercial use only and under the same license. It covers only the hack's code, tools, new graphics and documentation; *Cadillacs & Dinosaurs* and its data belong to Capcom. Files derived from HBMAME follow its license.

### Credits

Hack by **ViZoR (ViZoR Hacks & Retro)**. Original game by Capcom. HBMAME is by Robbbert and contributors; `hbmame/build_rapido/dimo.lua` is derived from its `hbmame.lua` (GPL-2.0).
