# Dependencias de salas y eventos

Este es el inventario de dependencias relevantes encontrado mediante lectura del código. Es una guía para reorganizar la campaña, no una afirmación de que se hayan probado todas las rutas del juego.

| Sala o rango | Dependencia observada | Referencias que habrá que revisar al moverlo |
| --- | --- | --- |
| 71 | Grupo compartido de Jebus, entrada especial, estado `halo` y música | `MainTimeline.frame2`, `nextRoom`, `playMusic`; `GameEngine.enterFromRight`, `jesusEffect`, `acquireHalo` y secuencias `SCREEN_Jesus*` |
| 107 | Tarjeta 3 y combate al recogerla; entrada y recuperación especial al perder | `MainTimeline.getItem`, `nextRoom`; `GameEngine.init`, `key3RoomBattle`, `checkForLose` |
| 150 | Grupo compartido de Tricky, entrada especial, estado `pid` y música | `MainTimeline.frame2`, `nextRoom`, `playMusic`; `GameEngine.enterFromRight`, rutinas `tricky*`, `clown*` y secuencias `SCREEN_Tricky*` |
| 166 | ADN que inicia la batalla final, enemigos por índices, fases, derrota y finalización | `MainTimeline.getItem`, `nextRoom`, `loadLastRoom`; `GameEngine.setupFinalBattle`, `enterFinalRoom`, `checkForWin`, `checkForLose`, `startPlayerTurn`, `finalBossPhase*` |
| 160–176 | Torre, enlaces especiales y sonidos de desplazamiento; música a partir de 160 | `roomdata`, `goUp`, `goDown`, `playMusic` |
| 175 | Excepción de dirección de entrada al bajar | `MainTimeline.goDown` |
| 39 y 74 | Una puerta desbloquea también su pareja | `MainTimeline.unlockDoor` |
| 132 y 158 | Un ascensor desbloquea también su pareja | `MainTimeline.unlockElev` |
| 48 y 133 | Excepción de música | `MainTimeline.playMusic` |
| 51–74, 107–129, 133–143, 155–157 | Selección de música por rango | `MainTimeline.playMusic` |
| 1–176 | Símbolos visuales, bucles de exploración y requisito de exploración completa | `MapMenu`, `MainTimeline.updateMaps`, `makeExploredArray`, `countExplored`; `GameEngine.finalBossPhase5` |

Fuentes de la inspección: `MainTimeline`, `GameEngine` y las clases de secuencias del SWF.

## Datos adicionales que afectan al recorrido

- `isdark` contiene una lista de salas oscuras definida en `frame2`. No la hemos modificado.
- `jesusdata` y `trickydata` son grupos compartidos. El juego mantiene sus referencias compartidas.
- Las salidas se presentan según las conexiones y el tipo de acceso. Una puerta, un ascensor y una pared agrietada tienen controles distintos.
- Los datos iniciales de lockers y accesos se pueden reemplazar al cargar una partida. Moverlos requiere una comprobación con partida nueva y una decisión explícita de compatibilidad.
- La batalla final accede a enemigos concretos como `echar10`, `echar11` y `echar12`; cambiar el orden o tamaño de ese grupo puede afectar la secuencia aunque el encuentro normal sea válido.

## Procedimiento para trasladar un evento

1. Identificar los datos del grupo, la recompensa y el acceso asociados.
2. Localizar las condiciones por sala y estado, las secuencias animadas y los casos de derrota o repetición.
3. Adaptar mapa visual, conexiones, contadores y música que correspondan.
4. Probar entrada, activación, victoria, derrota, salida, regreso y guardado/carga.

La adaptación de esas condiciones y del mapa visual se hará de forma explícita al preparar las siguientes modificaciones del SWF.
