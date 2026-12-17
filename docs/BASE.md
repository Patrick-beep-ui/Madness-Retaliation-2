# Base técnica y funcional

Esta documentación describe las estructuras del juego original y de las primeras pruebas, derivadas de Madness Retaliation v1.5.8. El prototipo jugable de 12 salas se detalla en [FASE_3.md](FASE_3.md); el diseño de la campaña nueva está en [FASE_4.md](FASE_4.md); el sector anterior de seis salas está en [FASE_2.md](FASE_2.md). Los nombres de clases y funciones corresponden al código observado al descompilar el SWF. Se documentan los subsistemas necesarios para continuar el mod; no se ha auditado exhaustivamente cada método ni cada encuentro.

## Arquitectura

El juego es un SWF versión 9, con ActionScript 3 y una frecuencia declarada de 30 FPS. La versión del contenedor SWF no es la versión del juego. El archivo contiene el código ABC, gráficos vectoriales, símbolos con líneas de tiempo, textos y sonidos.

```mermaid
flowchart TD
    MAIN["MainTimeline: campaña y estado"] --> ENGINE["GameEngine: sala y combate"]
    MAIN --> MAP["MapMenu y minimapa"]
    MAIN --> MENUS["EquipMenu, LootMenu y SaveMenu"]
    ENGINE --> CHAR["Char: equipo y estadísticas"]
    CHAR --> TIMELINE["Cuerpo, manos y efectos animados"]
    TIMELINE --> ENGINE
    MENUS --> SAVE["SharedObject: partida local"]
    MAIN --> SAVE
```

| Componente | Responsabilidad | Referencia |
| --- | --- | --- |
| `Game_fla.MainTimeline` | Datos del mapa, campaña, cambio de sala, lockers, accesos, jefes y persistencia | `MainTimeline.as` |
| `GameEngine` | Creación de la cuadrícula, turnos, ataques, movimiento, IA, efectos y victoria | `GameEngine.as` |
| `Char` | Representación del personaje y modificadores de equipo | `Char.as` |
| `ITEM` | Identificadores y alias de objetos | `ITEM.as` |
| `EquipMenu` | Stock, cambio de equipo, descripciones y estadísticas mostradas | `EquipMenu.as` |
| `MapMenu` | Símbolos visuales de las salas y marcador | `MapMenu.as` |
| `LootMenu` | Selección de recompensas de un locker | `LootMenu.as` |
| `SaveMenu` | Presentación de partida guardada y acciones de persistencia | `SaveMenu.as` |

## Entrada a una sala

`MainTimeline.nextRoom` conserva el estado del grupo cuando corresponde, elimina el motor de la sala anterior y crea uno nuevo. Consulta `roomdata`, `enemy_chardata`, `lootdata`, oscuridad y estado de exploración. Después llama a `GameEngine.init` y configura las salidas.

```mermaid
flowchart TD
    EXIT["Elegir salida"] --> ROOM["Resolver sala y dirección de entrada"]
    ROOM --> DATA["Leer enemigos, locker, acceso y exploración"]
    DATA --> INIT["Crear motor, grupo y sala"]
    INIT --> ENEMIES{"¿Hay enemigos?"}
    ENEMIES -->|Sí| FIGHT["Combate por turnos"]
    ENEMIES -->|No| EXPLORE["Exploración y salidas"]
    FIGHT -->|Victoria| EXPLORE
```

La cuadrícula de combate tiene 11 columnas y 6 filas. Los datos de los enemigos utilizan `col` de 0 a 10 y `row` de 0 a 5. El motor puede reposicionarlos según la dirección de entrada y los eventos.

En salas ya exploradas, `nextRoom` puede omitir enemigos según el estado de la partida y una decisión aleatoria. `loadGame` establece `noenemies` al cargar. Por eso una partida nueva es el procedimiento de referencia para comprobar un encuentro modificado.

## Turnos y estadísticas

- Hay cuatro personajes del jugador y clases fijas: dos CQB, un Assault y un Heavy en la configuración original del grupo.
- `setWeaponStats` determina daño, alcance, tipo de ataque y coste de AP según arma, clase y determinadas piezas de equipo.
- `Char` aplica modificadores al cambiar cabeza y cuerpo; vida, defensa, AP máximos y regeneración no provienen únicamente de la clase.
- En `setCharData`, un `abshp` positivo de un enemigo sustituye su vida actual y máxima. Para el jugador el campo guarda vida actual y se trata de otra manera.
- `endPlayerTurn` habilita la fase enemiga. `frameFunc` y las rutinas de IA coordinan sus acciones; `startPlayerTurn` prepara el siguiente turno y llama a las rutinas de regeneración de AP.
- Hay excepciones y efectos especiales: humo, aturdimiento, JHP, equipo de jefes, resurrección y secuencias de la sala final. Esa lógica permanece en el juego.

Referencias principales: `GameEngine.setWeaponStats`, `setCharData`, `hurtChar`, `shootEnemy`, `moveChar`, `endPlayerTurn`, `startPlayerTurn`, `frameFunc`, `checkForWin` y `checkForLose`.

## Animaciones y lógica están relacionadas

Las animaciones no son únicamente imágenes que acompañan al combate. Hay callbacks en fotogramas que disparan efectos, cambian estados y devuelven el control al motor. `Char_Body_129.as` contiene muchos de esos callbacks. También existen clases para manos, armas y secuencias de jefes.

Esto es relevante para armas nuevas, el brazo mutante de Hank y variantes de Tricky: conservar o crear la animación requiere mantener sus momentos de ejecución y su relación con el motor.

Las primeras pruebas conservaron los recursos y las animaciones originales. Seguiremos comprobando esa relación al modificar el SWF.

## Inventario y lockers

Las cantidades disponibles se almacenan por separado de lo que llevan equipado los personajes. Al equipar un objeto se descuenta stock y se devuelve al inventario el equipo anterior.

Las armas tienen dos convenciones de ID: el ID del inventario y el ID de arma equipada. Para las armas normales, el segundo equivale al primero más uno. Cabezas y cuerpos no utilizan ese desplazamiento. Ver [catálogo](CATALOGO.md).

`getItem` añade la recompensa al inventario y actualiza el locker. Algunas recompensas también disparan eventos: una tarjeta, el halo, el dispositivo de improbabilidad o el ADN no deben tratarse como una recompensa de arma común. Ver [dependencias](EVENTOS.md).

## Mapa lógico y mapa visual

`roomdata` define conexiones `[izquierda, derecha, arriba, abajo]`; `0` significa ausencia de salida. El mapa visual contiene instancias `r1` a `r176`. `updateMaps` utiliza sus posiciones para el marcador y su visibilidad para mostrar exploración.

Cambiar las conexiones **no redibuja esos símbolos**. Las fases 2 y 3 adaptan conexiones, mapa visual y minimapa. La fase 3 utiliza 12 instancias activas y ajusta a 12 los recorridos de exploración y mapas. El original contiene otros límites de 176 salas y condiciones de eventos codificados en diferentes funciones.

## Guardado y compatibilidad

`SharedObject.getLocal` almacena una partida local. La configuración actual utiliza `madness_fase3_campana`, compartida por la carga principal, `SaveMenu` y la vista de carga del menú. Cuando separemos el guardado de una versión, habrá que actualizar sus referencias de forma consistente.

| Dato persistido | Uso |
| --- | --- |
| `current_room`, `player_chardata` | Sala y estado/equipo del grupo |
| `gear_item`, `gear_head`, `gear_armo`, `gear_hand` | Inventarios |
| `lootdata`, `lockedrooms` | Lockers y accesos pendientes |
| `explored`, `exp_count` | Exploración |
| `keycard`, `halo`, `pid`, `pid_energy` | Progresión y objetos especiales |

El mapa lógico y la distribución inicial de enemigos se definen en el SWF; los lockers y accesos también se recuperan desde la partida guardada. Por tanto, cargar un guardado anterior puede ocultar cambios de campaña. Cada entrega debe indicar si necesita partida nueva. Se conserva un solo guardado por ámbito e identificador; no se ha añadido un sistema de múltiples ranuras.

## Lo demostrado y lo pendiente

Demostrado jugando por Patrick: inventario añadido, equipamiento, combate, cinemática, guardado/carga y primer encuentro con agente de lentes rojos; también el sector de seis salas de la fase 2 y el funcionamiento general del prototipo de 12 salas de la fase 3.

Pendiente: construir la campaña nueva de la fase 4 según su diseño, adaptando los eventos originales. Después continuaremos con recursos nuevos, catálogo ampliado y habilidades nuevas. Cada cambio se preparará y comprobará de forma gradual.
