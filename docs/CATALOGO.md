# Catálogo de identificadores

Los valores se contrastaron con `ITEM.as`, `EquipMenu.showData` y `GameEngine.setWeaponStats`. Los nombres de esta tabla son etiquetas de consulta; las descripciones completas del juego permanecen en [EquipMenu.as](../reference/as3/EquipMenu.as). Todos los alias exactos de `ITEM` están en [item_ids.json](../reference/item_ids.json).

## Armas

**El ID del inventario no es el ID del arma equipada.** `lockers` de tipo `hand` y los índices de `inventory.weapons` usan la segunda columna. `weapon1` y `weapon2` de un personaje usan la tercera.

| Arma | ID de inventario / stock | ID equipada |
| --- | ---: | ---: |
| Claw (interna) | 0 (interno; fuera del catálogo normal) | 1 |
| Combat Knife | 1 | 2 |
| Trench Knife | 2 | 3 |
| Hand Axe | 3 | 4 |
| Machete | 4 | 5 |
| Katana | 5 | 6 |
| Warning Sign | 6 | 7 |
| 316 Sword | 7 | 8 |
| Sanford's Hook | 8 | 9 |
| Glock 17 | 9 | 10 |
| Beretta 92 | 10 | 11 |
| Desert Eagle | 11 | 12 |
| S&W Model 500 | 12 | 13 |
| Sawed-off | 13 | 14 |
| Mossberg 500 | 14 | 15 |
| Auto-shotgun | 15 | 16 |
| Ingram MAC-10 | 16 | 17 |
| H&K MP5 | 17 | 18 |
| Steyr AUG | 18 | 19 |
| Bren | 19 | 20 |
| M60 | 20 | 21 |

Por ejemplo, para dar una Desert Eagle en un locker se usa `id: 11`; para equiparla a un enemigo se usa `weapon1: 12`. El constructor conserva esta distinción.

## Cabezas y cuerpos

Usan directamente el mismo ID en el inventario, el locker y el personaje.

| ID | Cabeza | Cuerpo |
| ---: | --- | --- |
| 1 | Sin equipo | Gray Shirt |
| 2 | Amber Shades | Sleeveless |
| 3 | Goggles | Fur-lined Jacket |
| 4 | Head Bandage | Bandage |
| 5 | Bloody Bandages | Bloody Bandage |
| 6 | Night Vision Goggles | Vest and Knife Belt |
| 7 | Assault Helmet | Assault Armor |
| 8 | Bandana | Camo Ammo |
| 9 | Tactical / Advanced TAC Mask | Chest Plate |
| 10 | 1337 Shades | 1337 Suit |
| 11 | Terminator Shades | White Tuxedo |
| 12 | ATP Mask | ATP Suit |
| 13 | Hank | Hank's Trench Coat |
| 14 | Sanford | Sanford's Camo Shorts |
| 15 | Deimos | Deimos' TAC Jacket |
| 16 | Clown | Rags |
| 17 | Tricky's Face | Bloody Rags |
| 18 | Zombie | Dark Rags |
| 19 | Savior / Jesus | Heavy Chestplate |
| 20 | Saucy | Saucy's Fancy Suit |

Los alias de `ITEM` se reutilizan por categoría. `ITEM.WHITE`, por ejemplo, vale 11: en una cabeza corresponde a los lentes rojos y en un cuerpo al traje blanco. `ITEM.LEET` vale 10 en ambas categorías.

## Objetos generales

| ID | Objeto |
| ---: | --- |
| 1 | Medkit |
| 2 | Smoke grenade |
| 3 | Flashbang |
| 4 | Supermedkit |
| 5 | JHP ammo |
| 6 | Tarjeta nivel 1 |
| 7 | Tarjeta nivel 2 |
| 8 | Tarjeta nivel 3 |
| 9 | Tarjeta nivel 4 |
| 10 | Scanner |
| 11 | Viales de ADN |

Halo y PID también tienen estado y secuencias particulares; no se representan simplemente como otro ID de esta tabla. La capacidad de recompensas del constructor no implica que todos los objetos de progreso funcionen en cualquier sala: consultar [EVENTOS.md](EVENTOS.md).
