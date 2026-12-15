# Datos editables de la campaña

La configuración activa está en `campaign/`. Se compara con `reference/snapshot/`; las tablas que no cambian conservan su bytecode original. Las estadísticas globales de las armas y las animaciones no se modifican mediante estos JSON.

| Archivo | Contenido | Inicialización del juego |
| --- | --- | --- |
| `rooms.json` | Conexiones de las 176 salas | `MainTimeline.frame2`, `roomdata` |
| `enemies.json` | Grupos enemigos por sala | `MainTimeline.frame2`, `enemy_chardata` |
| `lockers.json` | Recompensas por sala | `MainTimeline.setDefaultLootData`, `lootdata` |
| `access.json` | Accesos, dirección, tipo y tarjeta requerida | `MainTimeline.setDefaultLockData`, `lockedrooms` |
| `inventory.json` | Stock inicial de objetos, cabezas, cuerpos y armas | Cuatro vectores `default_gear_*` en `frame2` |
| `settings.json` | Versión del esquema y nombre de guardado | Cadena compartida del pool de constantes ABC |

## Salas

```json
{
  "1": [0, 2, 0, 0],
  "2": [1, 3, 0, 0]
}
```

Este es un fragmento: el archivo completo conserva entradas para los IDs 1–176. Las posiciones son **izquierda, derecha, arriba, abajo**. Se permite `0` o un ID existente.

No se obliga a que las conexiones sean recíprocas: la torre original contiene recorridos especiales. Esa flexibilidad exige revisar la topología que diseñemos. No se valida automáticamente que todas las tarjetas sean alcanzables ni que pueda completarse la campaña. Tampoco se modifica el mapa gráfico.

## Enemigos

```json
{
  "3": [
    {
      "col": 6,
      "row": 3,
      "weapon1": 12,
      "head": 11,
      "armor": 10,
      "charclass": "NONE",
      "abshp": 10
    }
  ]
}
```

El ejemplo muestra solo un personaje, no el grupo completo actual. El archivo activo mantiene los cuatro enemigos del primer combate.

| Campo | Significado | Valores admitidos por el constructor |
| --- | --- | --- |
| `col`, `row` | Posición inicial de combate | Columnas 0–10, filas 0–5 |
| `weapon1` | Arma equipada | IDs 1–21; incluye la garra interna |
| `weapon2` | Arma secundaria opcional | IDs 1–21; si falta, el motor usa la principal |
| `head`, `armor` | Cabeza y cuerpo | IDs 1–20 |
| `charclass` | Bonificaciones de clase | `NONE`, `CQB`, `Assault`, `Heavy` |
| `abshp` | Vida particular del enemigo | Entero 0–4096; 0 deja actuar el cálculo del motor |
| `scale` | Escala visual opcional | Número finito de 0.25 a 4 |

Se admiten listas de hasta 12 enemigos, límite acorde con los campos del motor actual. Validar coordenadas no garantiza que no se superpongan; la disposición se comprueba al diseñar y jugar el encuentro.

Dos grupos especiales conservan referencias compartidas:

```json
{"71": {"$ref": "jesusdata"}, "150": {"$ref": "trickydata"}}
```

Su composición permanece en la referencia original. Mover una referencia no traslada automáticamente los eventos del jefe ni sus condiciones de victoria. Esos cambios requieren trabajo adicional sobre las dependencias documentadas.

## Lockers y distribución de equipo

```json
{
  "2": [
    {"type": "hand", "id": 11, "qty": 1},
    {"type": "item", "id": 1, "qty": 4}
  ]
}
```

Este ejemplo daría una Desert Eagle y cuatro medkits. Tipos: `hand` para armas del inventario, `head` para cabezas, `armor` para cuerpos, `item` para consumibles y objetos de progreso.

Cada locker admite hasta **tres entradas**, porque la interfaz original solo tiene tres botones y sus rutinas de recogida recorren esos tres espacios. Se pueden colocar varios lockers en diferentes salas y variar la cantidad por entrada entre 1 y 99. Armas/cabezas/cuerpos usan IDs 1–20; objetos generales, 1–11. Quitar la entrada de una sala elimina su locker inicial; una lista vacía conserva la definición sin recompensas pendientes.

Al cargar, `lootdata` puede proceder del guardado. Comprueba cambios de lockers con partida nueva.

## Accesos

```json
{"13": {"door": "left", "type": "door", "level": 1}}
```

`door`: `left`, `right`, `up` o `down`. `type`: `door`, `elev` o `crack`. `level`: 0–4. La lógica de paredes agrietadas tiene su propio tratamiento; no debe asumirse que todas las variantes se comportan como una puerta con tarjeta.

Al mover accesos, comprobar también las parejas y los eventos, además de las conexiones del mapa.

## Inventario inicial

Cuatro vectores: `items` tiene longitud 11; `heads`, `bodies` y `weapons` tienen longitud 21. Se conserva la indexación del juego.

- `-1`: objeto todavía oculto/no adquirido.
- `0`: objeto conocido sin unidades disponibles.
- Positivo: cantidad disponible para equipar o consumir.

Los índices y las convenciones varían por categoría. Para las armas normales, `weapons[11]` es Desert Eagle y el arma equipada correspondiente usa ID 12. El catálogo explica todas las correspondencias. Los personajes mantienen su equipo inicial: el stock no lo cambia automáticamente.

## Ajustes y guardado

```json
{"schema_version": 1, "save_namespace": "madness_test_inv002"}
```

El nombre de guardado admite letras ASCII, números y guion bajo; debe comenzar con una letra y tener como máximo 64 caracteres. Se reserva `madness_retaliation` para no sobrescribir la partida original desde este constructor.

Cambiar el nombre separa la partida de esta entrega. Conservarlo no garantiza compatibilidad si cambia el mapa, los IDs o la estructura de la campaña.

## Qué queda fuera de estos datos

El constructor aún no edita la representación visual del mapa, los eventos especiales, el equipo inicial del grupo, las plantillas compartidas de Jebus/Tricky, los sprites, la lista de objetos del menú ni las estadísticas globales de las armas. Se pueden cambiar las tablas indicadas y el nombre de guardado; las demás modificaciones requerirán ampliar la herramienta o el código en su fase correspondiente.
