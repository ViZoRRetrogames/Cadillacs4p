# Notas técnicas e historial de versiones

> Documento de trabajo del desarrollo (en español). Las direcciones son del programa 68000 del set World `dino` (930201). Resumen y compilación: [README](../README.md).


Versión 0.8, 12-12-2026. Partimos del set World `dino` (930201). Las CRC de los ROM de programa se han comprobado.

## Qué funciona

- **Entradas del jugador 4.** El juego lee el puerto P4 de la placa QSound (`0xF1C003`), igual que Slam Masters. START 4 y COIN 4 van a bits libres del sistema.
- **Memoria para el jugador 4.** He reducido una reserva de objetos de 48 a 45 entradas. Así quedan libres 0x180 bytes en `FFB0F4`, donde vive la estructura del jugador 4.
- **Unirse a la partida.** Con un crédito en su ranura, START 4 lanza el "SELECT PLAYER" y el 4º personaje entra en escena ("Need a hand?").
- **Jugar.** El jugador 4 anda en las 8 direcciones, salta y ataca con sus propios controles. La cámara lo tiene en cuenta.
- **Marcador de 4 jugadores (v0.2).** Arriba hay 4 huecos de 12 columnas. Cada uno tiene retrato, vidas, nombre completo, puntos y una barra de vida de 9 tramos, reescalada de 0 a 100. El panel del enemigo también va bajo el hueco de cada jugador. Ver [`hud_4p_v02.png`](../img/hud_4p_v02.png).
- **Pantalla de selección a 4 (v0.3).** 4 paneles de 12 columnas sin el retrato pequeño: nombre, POWER/SPEED/SKILL y la frase en dos líneas. El panel 4P es verde y tiene un "4" dibujado nuevo. Ver [`seleccion_4p_v03.png`](../img/seleccion_4p_v03.png).
- **El jugador 4 en la selección (v0.3).** Mete moneda con COIN 4, entra con START 4 (desde el título o durante la selección) y elige personaje. No puede repetir uno ya cogido. Sobre el personaje lleva su propia etiqueta "4P" verde, que es un sprite nuevo.
- **Avisos a 12 columnas (v0.3).** "PUSH-START", "INSERT COIN", "JOIN-IN", "FREE PLAY" y los textos de monedas caben en su hueco, tanto en la selección como en partida.
- **Título (v0.3).** El logo de ViZoR va a la derecha del logo del juego y debajo pone "4 PLAYERS EDITION". Tras meter moneda salen 4 huecos "PUSH START" con 4 contadores de crédito. Ver [`capturas_v03.png`](../img/capturas_v03.png).
- **Créditos del P4 en RAM fija (v0.3).** Ahora están en `FF6F00`, que el juego no usa. Ya no se borran al reiniciar al jugador.
- **Personaje único al unirse a mitad de partida (v0.4).** La comprobación de personaje repetido (`7262`) ahora recorre a los 4 jugadores por su estructura, no por índice.
- **Fin del tiempo (v0.4).** Cuando el contador de la fase (`$4e8`) llega a 0, el P4 también pierde la vida, como los demás.
- **Dificultad con 4 jugadores (v0.4).** El juego ya escala con el número de jugadores (`$4ef` = jugadores − 1, de 0 a 2, lo usan unas 25 rutinas de enemigos y rango). Con 4 jugadores ahora se queda en 2, es decir, la dificultad original de 3 jugadores (antes podía valer 3 y leer fuera de las tablas). Encima, un plus pequeño mientras el P4 juega: +1 nivel de dificultad del menú (máx. 7) y +2 de rango dinámico (`$5ee`, máx. 31). Se ajustan con `D4BONUS` y `RANKBONUS` en `patch/p5.s`. Con 1 a 3 jugadores el juego no cambia.
- **Monedero 4 desbloqueado (v0.4).** El juego solo gestionaba el bloqueo de los monederos 1-3, así que en (HB)MAME el Coin 4 quedaba bloqueado. Ahora el 4 sigue al 3 (`f1c004`, bit 3).
- **Arreglos de la prueba en Windows (v0.5).**
  - P4 jugando solo: la cámara ahora cuenta al P4 (`20aca`, `2263e`, `20b40`, `226b4`, `22624`), así que el scroll avanza.
  - Enemigos: la elección de objetivo (`32032`, la usan 58 tipos de enemigo) está reescrita para recorrer a los 4 jugadores con la misma puntuación que el original (`patch/p7c.s`). El contador de "enemigos encima de cada jugador" (`3242e`) ya incluye al P4, así que los golpes se reparten. Otros 12 bucles de enemigos que solo miraban P1-P3 se duplican para el P4 con `scripts/gen_dup.py` (`patch/p7a.s`), y unas 20 rutinas de "jugador más cercano / más vida / etc." están en `patch/p7b.s`.
  - Golpes: la lista de cuerpos golpeables de los jugadores tenía 3 huecos (`$672e`). Ahora tiene 4 y vive en `FFF900`.
  - Fin de partida: si P1-P3 están muertos pero el P4 sigue vivo, la partida continúa (`6ce0`, `6d10`).
  - Al empezar la fase el P4 aparece con los demás, un paso más abajo a la izquierda (`aa22`), y se le restaura la vida como al resto (`ac96`).
  - Puertas y transiciones: el P4 entra en la caminata automática (bit 3 de `$4dd`). Probado: los 4 cruzan la puerta del edificio de la fase 1.
  - Continue y unirse a mitad de partida: retrato grande completo en el hueco de 12 columnas de cada jugador, con nombre y frase (`patch/p6.s`).
- **Arreglos de la segunda prueba (v0.6, `patch/p8.s`).**
  - P4 solo en la fase 1: la caída tras romper la ventana sigue al P4 (`211fc`, `8c63c`, `88b86`) y ya no se cuelga el juego en la formación siguiente (`1e18a`; con solo el P4 el bucle original no terminaba).
  - Voces y sonidos: el P4 usa el hueco de voz 2 (`$118`), así suena su personaje. Con 3 leía fuera de las tablas.
  - Intro y escenas: el P4 ya no puede andar mientras los demás están bloqueados (`1dec6` limpia también sus mandos; `$11a` del jefe también para el P4).
  - Flecha "4P" sobre el P4 al unirse a mitad de partida (`93bb2`, tiles nuevos 0x1FE-0x1FF de kanji, `scripts/tag4s.py`).
  - Logo ViZoR redibujado a mano a 40x40 (`scripts/vlogo.py`), ahora legible.
- **Marcador y fin de fase con el P4 (v0.7, `patch/p9.s` y `patch/p10.s`).** Ver [`v07_recuento_y_panel.png`](../img/v07_recuento_y_panel.png).
  - Puntos en directo: el P4 tiene su propio aviso de "redibujar puntos" (`FFF914`). Antes solo se veían al cambiar de escena.
  - Puntos, enemigos abatidos, daño y golpe final de lo que mata el P4 con armas u objetos: el juego los apuntaba al P3 por el índice `$2`. Ahora se mira quién golpeó al objeto (`$70`, o `$68` si está vacío) en `1003e`, `1114a`, `11192`, `1123a`, `2afaa`, `32632`, `4a24e`, `6160` y la voz de `9a8e`. Los repartos "a todos" (`2afb8`, `32648`, `4a25c`, `ffa0`, `747e`) incluyen al P4.
  - Recuento de fin de fase a 4 columnas (cols 0/12/24/36): registro del P4 en `FF73DE`, ganadores de vida, enemigos, M.V.P., golpe final y total recalculados para 4, y el total se suma a sus puntos. Con 1-3 jugadores se ve como el original.
  - Barra de vida del P4 tras el jefe: el borrado de huecos vacíos usaba 3 huecos de 16 columnas y se comía el del P4. Ahora son 4 de 12 (`1662c`, `16656`). El parpadeo de vida baja también vale para el P4 y ya no pisa el hueco de al lado (`1669e`, `16712`).
  - Panel del enemigo del P4: 4ª cola en `FFFA00` (punteros `FFF920`/`FFF921`) y 4º panel en `FFF930`, bajo el hueco del P4. También sale la barra del jefe.
  - Saltar escenas con el botón del P4 (`dccc`, `e00e`, `84956`, `a6b42`, `9e3d8`, `f4e8`).
  - Uniones y estados (`ee1c`, `efd2`) cuentan al P4.
- **Barras de enemigo (v0.8, `patch/p10.s`).** El 4º panel usa su propia paleta de scroll1 (30, copia de la 15; en v0.8 era la 26, que pisaba los retratos de velociraptor/triceratops) en vez de leer fuera de la tabla (`17834`), así que ya no sale gris y troceada. Todas las barras de enemigo se escalan a 16/25 (100 → 64 px, 9 tramos) para caber en el hueco de 12 columnas (`1750e`, `1757a`, `1761c`, `17652`). Ver [`v08_paneles_y_recuento_4p.png`](../img/v08_paneles_y_recuento_4p.png).
- **Coche (v0.9, `patch/p10.s`).** El Cadillac del episodio 3 solo conocía a P1-P3 (máscara de ocupantes `$a8` bits 0-2 y volante leído por índice, así que el P4 movía el coche con los mandos del P3). Ahora el P4 usa el bit 3: subir y bajar del coche (`8c6d6`, `8c730`), máscara (`8c284`), volante (`8c2c8`, con 4 ocupantes se promedia /4), asientos por personaje en vez de por índice (`8c642`), banderas `$c0` (`8c174`, `8c1dc`), "jugador más adelantado" (`8cdc4`). El coche solo dibuja 3 asientos: con 4 jugadores el cuarto va dentro y conduce, pero no se ve sentado. Ver [`v09_coche_4p.png`](../img/v09_coche_4p.png).
- **Puntos al P3 por error (v0.9).** `t_isp4` sigue la cadena de quién golpeó (hasta 2 saltos: objeto → enemigo → jugador) y reconoce el coche ($20=0x160) conducido por el P4. También el P4 entra en la colisión de agarre de enemigos (`62e18`) y en "primer jugador presente" (`32376`).
- **Jefes y paseos guiados (v0.10).** El jefe que elige a quién atacar (`3a750`) tenía una comprobación que provocaba ADDRESS ERROR si el objetivo era el P4; ahora lo acepta. La tercera inicialización de paseos guiados (`1dac6`) no reiniciaba el estado del P4 (seguía andando hacia delante al llegar al jefe). El recuento de jugadores `$4ef` de `1db40` ya cuenta al P4 (con el P4 solo quedaba en $FF) y se limita a 2.
- **v0.11.** Llegada a los jefes (`1e13a`): el reparto de posiciones solo conocía 3 jugadores y el P4 andaba hacia un destino viejo; ahora se reparten entre los 4 (el 4º va 0x30 por delante del primero, porque la cámara del jefe 1 espera a que el grupo avance). Cartel de arma del P4 (`2395c`): usaba el arma y el estado del P3; ahora tiene los suyos (RAM FFF944-FFF949). Borrados del panel de continuar/muerte (`7f90`, `7fd4`) con la geometría de 12 columnas y repintado de la puntuación; línea CREDIT/COIN/FREE PLAY recortada a 12 columnas (`83ea`-`8440`, tabla `ht_82fc` en columna 0).
- **v0.12 (`patch/p11.s`).** Continuar con el P4 (`73f6`): miraba el START del P3 (bit 2); ahora el suyo (bit 5), también en la pantalla de fin de partida. Selección de personaje al continuar (`71c4`) con la máscara de START del P4. Juntarse dos jugadores ("Let's fly!", `6728`/`6762`): cada jugador mira a los otros 3 (tercer contador en FFF950+hueco). Borrado del panel de enemigo (`177fe`) a 12 columnas: el del P3 borraba el retrato y la primera letra del panel del P4. Récord: el P4 mete sus siglas con su mando (`$19`/`$1e`) y su ficha propia en FFF960 (`15ae4`, `15c96`, `15cb2`, `15bce`), puesto en el ranking (`15964`), borrado de 12 columnas (`15df0`) y contador en las columnas 10-11 (`15e0c`). Más sitios índice→jugador que daban el P3: puntos (`11214`), fuerza `$c6` (`2baae`, `4ad3e`), mando del jugador objetivo (`32b94`), siguiente jugador libre P1-P2-P3-P4 (`60d8a`); `t_isp4` reconoce al propio P4. En las pruebas (`TESTP4`) `hk_prev` no copia `$19`→`$1e` para que Lua pueda simular pulsaciones del P4.
- **v0.13 (`patch/p12.s`).** Carteles del jugador muerto (JOIN-IN / INSERT COIN / CONTINUE?, `7ea0`): usaban la tabla de posiciones del marcador de 3 huecos (`8242`), así que el del P4 salía en el sitio viejo del P3; ahora van en la columna 0 de cada hueco de 12. Selección de personaje al continuar (`7204`, rutina `71fe`): el P4 leía el mando del P3 por índice; ahora lee `$19`, así que puede cambiar y confirmar con su botón.
- **v0.14 (`patch/p13.s`).** Pantalla del jefe con la cuenta atrás (`4d0=$10`): en el original el hueco del jugador que acaba de morir se queda vacío; ahora los 4 jugadores muertos ven INSERT COIN / JOIN-IN (o PUSH START si hay créditos) en su hueco, con la misma lógica que los que no juegan (`7338` → `t_dead`, que reutiliza `6dfc`/`6edc`/`6f5a`).
- **Versión en el título.** Bajo el logo ViZoR sale "VER x.y" (`VERSION=0.9` al compilar, `scripts/gen_sel.py`).
- **Set para HBMAME (v0.4).** `hbmame/` trae la entrada del driver `dimovzr` con los controles del P4 mapeados (ver `hbmame/LEEME_HBMAME.md`). Probado con los mandos reales del P4 en HBMAME: ver [`hbmame_dimovzr_v04.png`](../img/hbmame_dimovzr_v04.png). El `dimovzr.zip` lo genera cada uno con sus propias ROM (`scripts/mkset.py`); no se distribuye.
- **Pruebas.** 3 jugadores sin P4 y 4 jugadores (el P4 entra desde el título) probados hasta el frame 9000 sin cuelgues.

Puedes verlo en [`p4_demo.gif`](../img/p4_demo.gif) (en tiempo real, aprox.) y en [`capturas_p4.png`](../img/capturas_p4.png). En las imágenes hay dos Mustapha: el de la bazuca que se mueve solo es el jugador 4.

## Truco clave

El jugador 4 usa internamente el **mismo índice que el jugador 3** (`$2 = 2`). Así, las ~100 tablas indexadas por jugador (posiciones del HUD, textos, colores...) no se salen de rango y no cuelgan el juego. Solo en los puntos donde importa la identidad se distingue al jugador 4 comparando `a6 == FFB0F4`:

- de qué puerto lee los controles,
- qué botón START le corresponde,
- su registro de créditos.

## Limitaciones conocidas (lo que falta)

| Problema | Por qué pasa | Solución prevista |
|---|---|---|
| Los gráficos nuevos (el "4", la etiqueta "4P" y el logo) ocupan tiles de kanji | La ROM de gráficos está llena y esos kanji solo los usa la versión japonesa | Nada en el set World. No usar estos cambios sobre `dinoj` |
| Solo están enganchados los bucles que se ejecutan en la fase 1 (unas 12 de las ~104 rutinas que recorren jugadores) | Las demás se ejecutan en otras fases, continues, game over, final y ranking | Revisarlas una a una (es la mayor parte del trabajo restante) |
| En MAME estándar no se puede jugar a mano con el P4 | El driver `dino` declara el puerto P4 como "no usado" | Usar HBMAME con el set `dimovzr` (ver `hbmame/LEEME_HBMAME.md`) |
| La dificultad con 4 es un primer ajuste | Solo toca rango y dificultad, no la vida de los enemigos | Afinarlo tras probarlo a mano |

## Contenido

- `patch/p6.s`, `p7a.s`, `p7b.s`, `p7c.s` (v0.5): cámara, retrato al continuar, puertas, enemigos, golpes y fin de partida con el P4. `p7a.s` lo genera `scripts/gen_dup.py` desde `patch/dup_sites.txt`.
- `patch/p5.s` (v0.4): personaje único, fin del tiempo y dificultad con el P4.
- `patch/p4.s`: selección a 4, avisos a 12 columnas, título, monedas y bits de jugador del P4. Lo genera `scripts/gen_sel.py`.
- `scripts/gfxpatch.py`, `four.py`, `tag4.py`, `vlogo.py`: dibujan el "4" del panel, la etiqueta "4P" y el logo de ViZoR en la ROM de gráficos. `scripts/build.sh` lo hace todo de una vez.
- `img/logo_vizor.png`: logo de ViZoR (original del autor).
- `patch/p1.s`: entradas P4 y memoria libre. `patch/p2.s`: estructura del jugador 4 y ganchos en los bucles. `patch/p3.s`: marcador de 4 huecos, generado con `scripts/gen_hud.py`. Ensamblador 68000 (GNU as).
- `scripts/build.py`: une los 3 ROM de programa en una imagen lineal.
- `scripts/patcher.py`: ensambla, aplica los parches y genera un `dino.zip` nuevo.
- `scripts/*.lua`: arnés de pruebas para MAME, que inserta monedas, empieza la partida y simula al jugador 4.

## Cómo reconstruir

Ver la sección "Cómo compilarlo" del [README](../README.md). En resumen: `scripts/build.sh salida` con tu `roms/dino.zip`, y `scripts/build.sh salida test` para la versión de pruebas (el P4 se controla escribiendo en `FF8019` desde Lua). Variables: `VERSION`, `GFXMODS="tag4 vlogo tag4s"`, `TXTPAL=28`.

`scripts/gen_hud.py` regenera `patch/p3.s`, pero ya no hace falta (ver la nota de v0.7 sobre `168fc`).

MAME avisará de "WRONG CHECKSUMS" en los ROM modificados. Es normal.

## Notas técnicas

- `a5 = FF8000` en todo el juego. Jugadores en `FFB274`, `FFB3F4` y `FFB574` (0x180 bytes cada uno). P4 en `FFB0F4`.
- Entradas: `$16/$17/$18(a5)` son P1-P3 y P4 va a `$19`. Frame anterior: `$1b..$1e`. Copias fijas: `FFF7A4..A7`.
- Bit 3 de `$1a`: es basura en el código original (sale de un `lsr.w` sobre un registro sucio). Por eso START 4 usa el bit 5.
- Código nuevo a partir de `0x106400`, en un relleno de ceros de ~7 KB. He comprobado que no se lee durante la partida. Quedan unos 3 KB libres.
- v0.5: más código en `0x104800`-`0x105fff` (comprobado que nada lo lee en 12.000 fotogramas de demo, selección y partida). RAM nueva: lista de golpeables en `FFF8F8`-`FFF900` y puntuaciones de objetivo en `FFF910`-`FFF913` (zona que siempre estaba a cero).
- v0.7: código en `0x104fc0`, `0x105640` y `0x105c50`. RAM nueva: `FFF914` (puntos P4), `FFF920`-`FFF93F` (panel P4), `FFFA00`-`FFFAFF` (cola P4); nada escribe de `FFF920` a `FFFFFF` en partida. `patch/p3.s` ya no lleva `168fc` (lo hace `p10.s`); si se regenera con `gen_hud.py` hay que quitarlo. Pruebas automáticas: `scripts/t_fast.lua` (MODE=4p|solo4|3p).
- El P4 tiene su propio bit (bit 3) en `$4cd`, `$4e4` y `$4df`. Las rutinas que copian datos por hueco tratan el bit 3 como el hueco 3.
- Selección: estructura en `FF862C`. El registro del P4 está en `+$30`. La etiqueta "4P" es el objeto 0x110 con `$26 = $C`, y su sprite se sirve con un índice especial (`$7FF0`) en el constructor de sprites (`14244`).
- Dificultad: el menú guarda la dificultad (0-7) en los bits 0-2 de `$777b`. El rango dinámico es `$5f0` (0-31); `$5ee` es la copia que usan las tablas.
- Gráficos nuevos: tiles de scroll1 `0x3A0-0x3B8` (logo) y `0x3F0-0x3F5` (el "4"), y sprites `0x1FB-0x1FD` (etiqueta "4P") y `0x1FE-0x1FF` (flecha "4P" en partida). Paletas: scroll1 3 (panel 4P), 28 (texto) y 29 (logo); sprite 23 (etiqueta "4P").
