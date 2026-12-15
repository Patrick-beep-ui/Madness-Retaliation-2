# Fase 2 — Sector de seis salas

## Recorrido

```mermaid
flowchart LR
    A["1. Inicio"] <--> B["2. Cruce"]
    B <--> C["3. Acceso cerrado"]
    C <-->|Tarjeta nivel 1| D["4. Sala final"]
    B <--> E["5. Bodega: tarjeta"]
    E <--> F["6. Armería: recompensa"]
```

| Sala | Cómo llegar | Contenido |
| --- | --- | --- |
| 1. Inicio | START NEW GAME | Sala segura para revisar equipo |
| 2. Cruce | Derecha desde 1 | Dos enemigos básicos; bifurcación |
| 3. Acceso | Derecha desde 2 | Puerta derecha con requisito de tarjeta nivel 1 |
| 4. Final | Derecha desde 3, después de abrir la puerta | Agente de lentes rojos con Desert Eagle y un enemigo básico |
| 5. Bodega | Abajo desde 2 | Dos enemigos básicos y locker con la tarjeta nivel 1 |
| 6. Armería | Derecha desde 5 | Locker con Ingram MAC-10, bandana y dos medkits |

Puedes volver por los mismos caminos. La armería es opcional; la bodega forma parte del recorrido para obtener la tarjeta. Se conservan los cuatro objetos adicionales del inventario inicial.

## Cómo jugar esta prueba

1. Abre el SWF de la raíz con Flash Player y elige START NEW GAME.
2. Avanza al cruce y completa el encuentro.
3. Visita el acceso de la derecha: la puerta hacia la sala final debe rechazar el paso sin tarjeta.
4. Regresa al cruce y baja a la bodega. Completa el encuentro y recoge la tarjeta del locker.
5. Desde la bodega puedes ir a la derecha hasta la armería y recoger/equipar sus recompensas.
6. Vuelve al cruce, ve al acceso y pulsa el panel de la puerta para desbloquearla con la tarjeta.
7. Entra en la sala final y completa el encuentro.

El objetivo de este sector de prueba es recorrerlo y completar ese último encuentro. No se ha trasladado aquí la batalla final ni la secuencia de cierre de la campaña original.

## Mapa y guardado

El mapa grande y el minimapa representan las seis salas; sus nodos se muestran al explorarlas. El contador de exploración corresponde a seis salas.

Guardado separado: `madness_fase2_sector`. No carga la partida de la prueba 02 ni la primera entrega del mapa. Empieza una partida nueva.

Al probar guardado/carga, comprueba que se conserven la tarjeta, el equipo recogido, los lockers vaciados, la exploración y la puerta abierta. Los enemigos al regresar/cargar siguen la lógica original del juego.

## Entregas en fase/1

1. Recorrido y mapas.
2. Progresión y recompensas.
3. Correcciones de presentación y guía de comprobación.

## Estado

El archivo se ha inspeccionado con el descompilador para comprobar las conexiones, el acceso y las recompensas. Se renderizó la representación visual del mapa y se ajustó el fondo a los extremos del minimapa. La confirmación de navegación, desbloqueo y guardado/carga jugando en Flash Player queda pendiente.

## Comprobación de guardado/carga

- Guarda en la bodega después de recoger la tarjeta; cierra, abre y carga: debe seguir disponible.
- Recoge el equipo de la armería, guarda y carga: el equipo debe conservarse y el locker debe seguir vacío.
- Abre la puerta de la sala 3, guarda y carga: el acceso debe continuar abierto.
- Visita las seis salas y guarda: el registro de exploración debe corresponder a seis salas, con 100 % al haberlas visitado todas.

Estas comprobaciones jugando están pendientes de confirmación. La documentación distingue el contenido implementado de los resultados observados en Flash Player.
