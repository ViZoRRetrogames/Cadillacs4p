# Cadillacs & Dinosaurs 4 Players Edition en HBMAME (set `dimovzr`)

Este repositorio **no incluye ROM**. El set `dimovzr.zip` lo genera cada uno a partir de su propio volcado del `dino` original (ver "Crear el set"). No compartas el zip resultante: lleva ROM con copyright de Capcom.

## Qué hay aquí

| Archivo | Para qué sirve |
|---|---|
| `../scripts/mkset.py` | Crea `dimovzr.zip` (nombres de HBMAME, más `dl-1425.bin`) desde el `dino.zip` que sale de `scripts/build.sh`, y comprueba las CRC contra el driver. |
| `dimovzr_hbmame.patch` | Añade el juego a HBMAME (`src/hbmame/drivers/cps1mis.cpp` y `src/hbmame/hbmame.lst`). Probado sobre el commit `dd41671b` de HBMAME (11-12-2026). |
| `dimovzr_driver.txt` | Las mismas 3 piezas del parche, por si prefieres pegarlas a mano. |
| `build_rapido/` | Opcional: un "subtarget" que compila solo CPS1 (`dino` y `dimovzr`). Tarda unos 25 minutos en vez de horas. |

## Crear el set

1. Pon tu `dino.zip` (set World 930201 de MAME) en `roms/` y compila el hack: `scripts/build.sh salida`.
2. Crea el set: `python3 scripts/mkset.py salida/dino.zip <tu qsound.zip> dimovzr.zip`.
3. Si todas las CRC salen `OK`, el set coincide con el driver de este repositorio.

## Por qué hay que compilar

HBMAME solo reconoce los juegos que tiene escritos en su código. Un zip con un nombre nuevo no aparece hasta que el driver lo declara. El driver nuevo hace dos cosas:

1. Declara `dimovzr` como clon de `dino`, con las CRC de los ROM parcheados.
2. Activa el **puerto del jugador 4** (`IN3`, en `0xF1C003`). El `dino` original lo declara "no usado" y por eso en MAME normal el P4 no se puede controlar.

## Pasos (Windows, con el entorno MSYS2 de HBMAME)

1. Descarga el código de HBMAME (https://github.com/Robbbert/hbmame) y prepara el entorno de compilación como explica su README.
2. Desde la carpeta del código, aplica el parche:
   ```
   git apply dimovzr_hbmame.patch
   ```
   Si no aplica (HBMAME cambia a menudo), pega a mano las 3 piezas de `dimovzr_driver.txt` en `src/hbmame/drivers/cps1mis.cpp`:
   - el bloque `INPUT_PORTS_START( dimovzr )` junto a los otros `INPUT_PORTS` del principio,
   - el bloque `ROM_START( dimovzr )` junto a `ROM_START( dino001 )`,
   - la línea `GAME( 2026, dimovzr, ...)` junto a `GAME( 1993, dino001, ...)`.

   Añade también la línea `dimovzr` en `src/hbmame/hbmame.lst`, en la sección `@source:cps1mis.cpp`.
3. Compila HBMAME como siempre:
   ```
   make TARGET=hbmame SYMBOLS=0 NO_SYMBOLS=1 DEPRECATED=0
   ```
   **Versión rápida (opcional):** copia `build_rapido/dimo.lua` a `scripts/target/hbmame/` y `build_rapido/dimo.lst` a `src/hbmame/`. Después:
   ```
   make TARGET=hbmame SUBTARGET=dimo SYMBOLS=0 NO_SYMBOLS=1 DEPRECATED=0
   ```
   Así sale un ejecutable `hbmamedimo` que solo trae `dino` y `dimovzr`.
   Con GCC 13 o superior, añade `ARCHOPTS_CXX="-Wno-changes-meaning"` si falla en `dsp16core.h`.
4. Copia el `dimovzr.zip` que has creado a la carpeta `roms` de HBMAME.
5. Comprueba el set: `hbmame -verifyroms dimovzr` debe decir `romset dimovzr [dino] is good`.
6. Juega: `hbmame dimovzr`.

## Controles del jugador 4

Ya vienen mapeados en el driver como "P4". Si no tienes teclas o mandos asignados, ve a la pestaña TAB > Input (this Machine) y asigna:

- P4 Up / Down / Left / Right
- P4 Button 1 (ataque) y P4 Button 2 (salto)
- Coin 4 y 4 Players Start

El P4 mete moneda con **Coin 4** y entra con **4 Players Start**, en el título, en la selección o a mitad de partida.

## Lo que he comprobado aquí (Linux)

- HBMAME compila con el parche y reconoce el set: `romset dimovzr [dino] is good`.
- Con los mandos reales del P4 (no con trucos de memoria): entran 3 jugadores, el P4 mete Coin 4, pulsa 4 Players Start, entra a mitad de partida con un personaje libre (Mess) y se mueve y ataca con sus controles. Captura: [`hbmame_dimovzr_v04.png`](../img/hbmame_dimovzr_v04.png).
- Arreglo de la v0.4 que hacía falta en HBMAME: el juego original dejaba bloqueado el monedero 4 (coin lockout). Ahora el bloqueo del 4 sigue al del 3.

## Si cambia el hack

Cada versión nueva cambia las CRC de los ROM. Hay que actualizar las CRC del bloque `ROM_START( dimovzr )` (las imprime `scripts/mkset.py`) y recompilar (con la versión rápida son pocos minutos, porque solo se recompila `cps1mis.cpp`).
