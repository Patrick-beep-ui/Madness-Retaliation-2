# Fase 2 — Sector de seis salas

## Entrega 1: recorrido y mapas

Se ha preparado el recorrido siguiente:

```mermaid
flowchart LR
    A["1. Inicio"] <--> B["2. Cruce"]
    B <--> C["3. Acceso"]
    C <--> D["4. Sala final"]
    B <--> E["5. Bodega"]
    E <--> F["6. Armería"]
```

Desde el inicio, avanza a la derecha hasta el cruce. El camino principal sigue a la derecha por la sala 3 hacia la 4. Desde el cruce, baja a la bodega y avanza a la derecha para visitar la armería. Puedes volver por los mismos caminos.

El mapa grande y el minimapa utilizan el nuevo recorrido. El mapa descubre los nodos conforme exploras y el contador de exploración corresponde a seis salas.

Hay encuentros sencillos en el cruce y la bodega; la sala final contiene el agente de lentes rojos con su Desert Eagle y un enemigo básico. Se conservan los cuatro objetos adicionales del inventario inicial.

En esta primera entrega todavía no hay bloqueo por tarjeta ni recompensas de lockers. Se incorporarán en el segundo commit.

## Cómo comprobar esta entrega

- Abre el SWF de la raíz con el mismo Flash Player y elige START NEW GAME.
- Visita las seis salas y comprueba las conexiones de ida y vuelta.
- Abre el mapa y observa el marcador y las salas exploradas.
- Comprueba el minimapa al desplazarte y completa los encuentros.

Guardado independiente para esta entrega: `madness_fase2_mapa`.

## Estado de comprobación

El archivo se inspeccionó con el descompilador y se renderizó la representación visual del mapa. La confirmación jugando en Flash Player queda pendiente.
