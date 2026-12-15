# Fase 3 — Sector 01: extracción

## Objetivo y recorrido

El objetivo de la mini campaña es conseguir la tarjeta nivel 1 y alcanzar la sala 12, el punto de extracción.

| Sala | Nombre | Conexiones |
| --- | --- | --- |
| 1 | Inicio | Derecha: 2 |
| 2 | Patio | Izquierda: 1; derecha: 3; abajo: 4 |
| 3 | Cruce | Izquierda: 2; derecha: 9; abajo: 5 |
| 4 | Suministros | Arriba: 2; ramificación opcional |
| 5 | Bodega | Arriba: 3; abajo: 6 |
| 6 | Pasarela | Arriba: 5; derecha: 7 |
| 7 | Arsenal | Izquierda: 6; derecha: 8 |
| 8 | Control | Izquierda: 7; arriba: 10, mediante ascensor con tarjeta |
| 9 | Acceso principal | Izquierda: 3; derecha: 10, mediante puerta con tarjeta |
| 10 | Galería | Izquierda: 9; derecha: 11; abajo: 8 |
| 11 | Seguridad | Izquierda: 10; derecha: 12 |
| 12 | Extracción | Izquierda: 11 |

El trayecto de control hacia galería forma un atajo: evita volver por arsenal, pasarela, bodega, cruce y acceso principal. Tanto el acceso principal como el ascensor requieren tarjeta nivel 1.

El mapa y el minimapa representan las 12 salas; los nodos se descubren al explorar. La exploración se calcula sobre 12 salas.

## Entregas

1. Recorrido de 12 salas, objetivo y mapas. Conserva temporalmente el inventario y los encuentros sencillos de la prueba anterior; la tarjeta permanece en la bodega y el locker de equipo en la pasarela.
2. Cuatro encuentros diferentes e inventario inicial de campaña.
3. Tres lockers y redistribución final de la tarjeta y las recompensas.
4. Cierre provisional, ajustes y guía de comprobación.

## Primera entrega

Guardado separado: `madness_fase3_recorrido`. Empezar con START NEW GAME.

En este primer commit la sala de extracción marca el destino del recorrido; su señal de cierre se añadirá en la cuarta entrega. El contenido del sector se completará con los siguientes commits.

Estado: conexiones y datos inspeccionados en el SWF; mapa renderizado. La prueba jugando de esta versión está pendiente.
