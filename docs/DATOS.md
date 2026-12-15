# Estructura de datos del juego

Estos nombres corresponden a las estructuras internas observadas al descompilar el SWF. Son una guía para entender y preparar las modificaciones.

| Estructura | Contenido | Lugar principal |
| --- | --- | --- |
| `roomdata` | Conexiones entre salas | `MainTimeline.frame2` |
| `enemy_chardata` | Grupos enemigos por sala | `MainTimeline.frame2` |
| `lootdata` | Recompensas de los lockers | `MainTimeline.setDefaultLootData` |
| `lockedrooms` | Accesos, dirección y requisito | `MainTimeline.setDefaultLockData` |
| `default_gear_*` | Stock inicial | `MainTimeline.frame2` |
| `player_chardata` | Equipo y estado del grupo | `MainTimeline.setDefaultCharData` |

## Salas

Cada sala tiene cuatro conexiones en orden **izquierda, derecha, arriba, abajo**. Un valor `0` significa que no existe salida en esa dirección.

Por ejemplo, `[0, 2, 0, 0]` indica que solo hay una salida hacia la derecha, a la sala 2.

El mapa original contiene 176 salas. Algunas conexiones de la torre son especiales y no necesariamente recíprocas. Además, el mapa visual y el minimapa están definidos por separado: cambiar las conexiones no cambia automáticamente su dibujo.

## Enemigos

Cada enemigo de un encuentro incluye:

| Campo | Significado |
| --- | --- |
| `col`, `row` | Posición inicial; cuadrícula de 11 columnas y 6 filas |
| `weapon1` | Arma equipada |
| `weapon2` | Arma secundaria opcional; si falta se usa la principal |
| `head`, `armor` | Cabeza y cuerpo |
| `charclass` | `NONE`, `CQB`, `Assault` o `Heavy` |
| `abshp` | Si es positivo, fija vida actual y máxima del enemigo |
| `scale` | Escala visual opcional |

El motor actual declara campos para hasta 12 enemigos. Las secuencias especiales pueden depender de posiciones concretas dentro del grupo.

Nuestra prueba 02 cambió un enemigo de la sala 3 a `weapon1 = 12`, `head = 11`, `armor = 10` y `abshp = 10`: el agente de lentes rojos con Desert Eagle.

Los grupos de Jebus y Tricky usan además estructuras compartidas llamadas `jesusdata` y `trickydata`. Mover el grupo no traslada automáticamente los eventos de su jefe.

## Lockers

Cada recompensa tiene un tipo, un identificador y una cantidad:

| Tipo | Categoría |
| --- | --- |
| `hand` | Arma del inventario |
| `head` | Cabeza |
| `armor` | Cuerpo |
| `item` | Consumible u objeto de progreso |

La interfaz original tiene **tres espacios de recompensa por locker**. Se puede variar la cantidad de unidades de cada recompensa.

Tarjetas, ADN y otros objetos especiales tienen efectos sobre la progresión. Consultar [EVENTOS.md](EVENTOS.md) antes de redistribuirlos.

## Inventario y equipo

El stock disponible se guarda por separado del equipo de los personajes:

- `-1`: objeto oculto o todavía no adquirido.
- `0`: objeto conocido sin unidades disponibles.
- Valor positivo: cantidad disponible.

Las armas usan identificadores diferentes en el inventario y cuando están equipadas. Por ejemplo, Desert Eagle usa el ID 11 en un locker y el ID 12 en `weapon1`. Cabezas y cuerpos utilizan el mismo ID en ambas situaciones. Consultar [CATALOGO.md](CATALOGO.md).

Cambiar el stock inicial no cambia automáticamente lo que llevan equipado los personajes.

## Accesos

Cada acceso incluye una dirección, un tipo (`door`, `elev` o `crack`) y un nivel. Puertas, ascensores y paredes agrietadas tienen lógica diferente. Algunos accesos están vinculados en parejas por condiciones específicas del código.

## Alcance de futuras modificaciones

Podemos empezar redistribuyendo los elementos existentes, como hicimos en las pruebas. Nuevos recursos, animaciones, identificadores o reglas de combate requieren investigar y comprobar cada incorporación por separado.
