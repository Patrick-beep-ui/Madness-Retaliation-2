# Fase 4 — Diseño de la campaña 1.0

Estado: primera entrega, diseño general. La campaña todavía no está construida. El SWF disponible sigue siendo el prototipo de la fase 3, confirmado por Patrick. Las 12 salas del prototipo no forman parte de este recorrido: se conservan sus técnicas de edición y los banners.

## Objetivo y alcance

Infiltrarse en un complejo de la AAHW, atravesar sus instalaciones, recuperar el ADN y resolver la secuencia final para llegar a extracción. El diseño inicial contempla **60 salas nuevas en cinco zonas de 12 salas**, dentro de un único mapa conectado. Los nombres de las zonas son etiquetas del mod; sus fondos, enemigos, armas, cabezas, cuerpos, sonidos y animaciones procederán del juego original.

El grupo empieza con los cuatro personajes y el equipo inicial originales. La progresión proviene de explorar, recoger equipo y desbloquear rutas. Se conservan las estadísticas y habilidades originales; el balance se ajustará primero mediante enemigos, posiciones y recursos disponibles.

## Mapa general

```mermaid
flowchart TD
    A["Acceso de servicio · 1–12"] -->|"Tarjeta 1"| B["Depósitos · 13–24"]
    B -->|"Tarjeta 2"| C["Archivo y capilla · 25–36"]
    C -->|"Tarjeta 3 y Jebus"| D["Laboratorios · 37–48"]
    D -->|"Tarjeta 4 y Tricky"| E["Torre · 49–60"]
    B -. "Ascensor 22–4 · nivel 2" .-> A
    E -. "Ascensor 53–28 · nivel 4" .-> C
```

Las flechas continuas indican el avance de la campaña; los ascensores serán bidireccionales. Ningún ascensor permitirá entrar a una zona avanzada antes de conseguir su tarjeta. Cada zona tendrá desvíos y conexiones internas; las rutas principales de la tabla siguiente son recorridos, no coordenadas definitivas del mapa visual.

| Zona | Función y ambiente | Ruta principal | Desvíos y regreso |
| --- | --- | --- | --- |
| Acceso de servicio, 1–12 | Entrada, mantenimiento y primer control. Enemigos básicos y primeras pistolas | 1 → 2 → 3 → 6 → 7 → 10 → 11 → 12 | 2–4–5–3: circuito de suministros; 10–9: tarjeta 1; 6–8: reserva cerrada de nivel 4 |
| Depósitos, 13–24 | Carga, almacenes y seguridad intermedia. Mezcla de melee, pistolas, escopetas y SMG | 13 → 14 → 15 → 18 → 19 → 22 → 23 → 24 | 14–16–17–18: circuito de armería; 22–21: tarjeta 2; 18–20: reserva de nivel 2; ascensor 22–4 |
| Archivo y capilla, 25–36 | Archivo, enfermería y recinto de Jebus. Tiradores y grupos que obliguen a reposicionarse | 25 → 26 → 30 → 31 → 34 → 35 → 36 | 26–27–28–29–30: circuito de archivo y enfermería; 34–33: tarjeta 3 y emboscada; 30–32: reserva de nivel 3 |
| Laboratorios, 37–48 | Instalaciones técnicas y anomalía de Tricky. Equipo avanzado y enemigos originales de esta parte del juego | 37 → 38 → 39 → 42 → 46 → 47 → 48 | 38–40–41–43–42: circuito técnico, equipo y scanner; 46–45: tarjeta 4; 42–44: armería opcional |
| Torre, 49–60 | Seguridad final, cámara de ADN y extracción. Grupos de élite y batalla final | 49 → 50 → 54 → 55 → 58 → 59 → 60 | 50–51–52–53–54: circuito de seguridad, armamento y ascensor a 28; 54–56: secreto; 58–57: suministros finales |

Los enlaces entre zonas serán **12–13, 24–25, 36–37 y 48–49**. Todos los enlaces ordinarios de la tabla permitirán regresar después del combate. La sala 60 solo se habilitará tras la victoria final. Las 60 salas están contempladas: 37 en las rutas de referencia y 23 en los desvíos, cuatro de estos últimos obligatorios para recoger tarjetas.

Antes de construir cada zona se asignarán las direcciones izquierda/derecha/arriba/abajo y los fondos concretos. Se respetará el máximo de cuatro salidas por sala, las parejas de accesos y la continuidad de paredes, puertas y ascensores. Los números identifican salas nuevas; no conservan el contenido original de una sala con el mismo número.

## Tarjetas, jefes y desbloqueos

| Paso | Obtención | Qué permite y qué impide el salto de progresión |
| --- | --- | --- |
| Inicio | Sala 1, sin tarjeta | Recorrer mantenimiento y buscar la tarjeta del primer control |
| Tarjeta 1 | Locker de la sala 9 | Abrir 11 → 12 y llegar a depósitos |
| Tarjeta 2 | Locker de la sala 21 | Abrir 23 → 24, el ascensor 22 ↔ 4 y la reserva de la sala 20 |
| Tarjeta 3 | Locker de la sala 33 | Su recogida activa la emboscada original de la tarjeta 3; abre 34 → 35 y la reserva de la sala 32 |
| Jebus | Encuentro de la sala 35 | Superarlo permite continuar por 36 hacia laboratorios y obtener el halo mediante su secuencia original |
| Tarjeta 4 | Locker de la sala 45 | Abrir 46 → 47 y, al regresar, la reserva de la sala 8; habilitar el ascensor 53 ↔ 28 cuando se alcance la torre |
| Tricky | Encuentro de la sala 47 | Superarlo permite continuar por 48 hacia la torre y obtener el PID mediante su secuencia original |
| ADN y batalla final | Sala 59 | Recoger el ADN activa la batalla final original adaptada a esta sala |
| Extracción | Sala 60 | Epílogo y cierre tras la victoria final |

Los accesos de las reservas se situarán en la sala anterior: **6 → 8, 18 → 20 y 30 → 32**. Así, la tarjeta de cada nivel queda alcanzable antes de la puerta que la requiere. En las salas con acceso restringido se reservará un único panel de nivel; los demás caminos permanecerán ordinarios.

La ruta principal obliga a pasar por Jebus y Tricky antes del ADN. Se conserva la secuencia final existente en la zona del Auditor; no se añade un combate directo nuevo contra él. Esta entrega define el orden, pero no demuestra todavía el traslado de esos eventos en ejecución.

## Distribución del equipo

La tabla fija las recompensas principales y su posición en la progresión. Las cantidades de copias, consumibles y piezas comunes se concretarán al construir cada zona, según la duración de sus encuentros. El contenido de los jefes y sus objetos de estado se obtendrá mediante sus eventos, no duplicando halo o PID como objetos comunes de locker.

| Salas | Recompensas previstas |
| --- | --- |
| 4 y 5 | Beretta 92, Trench Knife, Sawed-off, bandajes, bandana, Camo Ammo y consumibles iniciales |
| 9 | Tarjeta 1, Assault Helmet, Assault Armor y medkits |
| 16 y 17 | Hand Axe, Machete, Ingram MAC-10, Mossberg 500, Night Vision Goggles y Vest and Knife Belt |
| 21 | Tarjeta 2 y reposición de consumibles |
| 28 y 29 | H&K MP5, Desert Eagle, Tactical Mask, Chest Plate y recursos para el tramo de Jebus |
| 33 | Tarjeta 3 y suministros de la emboscada |
| 36, después de Jebus | Katana, 316 Sword, cabeza Savior y Heavy Chestplate; reposición antes de laboratorios |
| 40 y 41 | Steyr AUG, Auto-shotgun, equipo ATP, Scanner, Supermedkit y JHP ammo |
| 44, opcional | Bren, Terminator Shades y White Tuxedo |
| 45 | Tarjeta 4 y consumibles para Tricky |
| 48, después de Tricky | Warning Sign, Tricky's Face, Bloody Rags y reposición para la torre |
| 52 y 53 | M60, S&W Model 500, JHP ammo y consumibles |
| 57 | Última reserva de medkits, Supermedkit, humo y flashbangs |
| 59 | ADN, con su activación especial |

Las piezas comunes restantes del catálogo se repartirán en las armerías y encuentros adecuados; no hace falta encontrarlas todas para terminar.

### Recompensas por explorar y regresar

| Sala | Requisito | Recompensa y motivo para desviarse |
| --- | --- | --- |
| 8 | Tarjeta 4; volver al acceso de servicio | Cabeza y cuerpo de Hank. Recompensa tardía para usar en la torre |
| 20 | Tarjeta 2 | Cabeza y cuerpo de Sanford y su gancho, antes de entrar al archivo |
| 32 | Tarjeta 3 | Cabeza y cuerpo de Deimos; alternativa de equipo antes de Jebus |
| 44 | Desvío de laboratorios | Bren y equipo de élite antes de Tricky |
| 56 | Entrada secreta mediante pared agrietada | Conjunto de Saucy y consumibles; interacción de descubrimiento basada en el original |

El ascensor 22 ↔ 4 facilita los primeros regresos. El de 53 ↔ 28 conecta la torre con la mitad de la campaña; desde allí se puede volver por depósitos y usar el primer ascensor para recoger el conjunto de Hank. Los conjuntos se entregan con sus habilidades originales.

## Encuentros y presentación de las salas

- Acceso de servicio: grupos pequeños y separados, luego una mezcla de melee y pistolas. Permitir aprender el recorrido con el equipo inicial.
- Depósitos: escopetas y SMG, flancos y enemigos protegidos por otros de melee. Reponer recursos antes del control de salida.
- Archivo y capilla: líneas de tiro, grupos 1337 y agentes de lentes rojos. Preparar por separado la emboscada de tarjeta 3 y el encuentro de Jebus, con una oportunidad de curarse entre ambos.
- Laboratorios: usar los enemigos y efectos originales adecuados al tramo de Tricky. Mantener la posibilidad de recoger equipo y curarse antes del jefe.
- Torre: grupos de élite con distintas armas, reserva final y secuencia final conservando su reparto interno y fases.

Las composiciones exactas se documentarán en cada entrega jugable. Primero se elegirá cantidad, posición y equipo; no se cambiarán por defecto los valores globales de armas ni se reforzarán enemigos únicamente aumentando su vida.

Los fondos se elegirán después de definir las salidas. Un balcón no representará un pasillo cerrado que continúa hacia la derecha. Las conexiones verticales tendrán una representación coherente y cada ascensor mostrará su panel. Lockers, paneles y controles de navegación tendrán áreas visibles y pulsables separadas.

Los banners se reutilizarán al entrar en zonas y para objetivos o cierres relevantes. No se colocará un aviso de final de campaña al terminar cada entrega parcial: se distinguirá el final temporal del contenido disponible de la extracción definitiva.

## Mapa, exploración y secretos

- Mostrar el trazado completo de la campaña desde el inicio. Las salas pendientes tendrán un tono tenue y las visitadas uno más claro, con marcador de posición actual. El mapa no crecerá al explorar.
- Mantener también visible el trazado cercano en el minimapa y señalar las tarjetas necesarias para los accesos principales.
- Dibujar el mapa para las 60 salas, usando números legibles; los nombres de zona y accesos importantes evitarán saturarlo con texto.
- En la versión completa, calcular exploración sobre 60 salas, incluidas las opcionales. Los secretos descubiertos tendrán una señal visual y persistirán al guardar.
- Las reservas de equipo son opcionales para ganar. La victoria final dependerá de completar la batalla final, **sin exigir el 100 % de exploración**.
- La sala 60 no contará como requisito previo de una victoria que precisamente permite entrar en ella. Llegar allí completará la exploración cuando se hayan visitado todas las demás salas.

Durante las entregas parciales, solo las salas construidas serán transitables y contarán para el porcentaje. El mapa podrá señalar zonas futuras como pendientes de construcción; sus salidas quedarán inactivas y no apuntarán a salas inexistentes.

## Traslado de los eventos originales

Esta tabla es el objetivo de adaptación. Las dependencias se documentaron en [EVENTOS.md](EVENTOS.md); aún hay que inspeccionar y modificar cada caso al implementarlo.

| Evento | Sala original | Sala nueva | Qué revisar además de la posición |
| --- | ---: | ---: | --- |
| Jebus | 71 | 35 | Grupo compartido, dirección de entrada, música, halo, secuencias, regreso y guardado |
| Emboscada de tarjeta 3 | 107 | 33 | Activación al recoger la tarjeta, enemigos, derrota, repetición y carga |
| Tricky | 150 | 47 | Grupo compartido, entrada, música, fases, PID, secuencias y carga |
| ADN y batalla final | 166 | 59 | Activación, índices de enemigos, fases, derrota, recuperación y cierre |
| Torre y enlaces especiales | 160–176 | 49–60 | Música, desplazamiento, conexiones verticales y excepciones de dirección |
| Ascensores emparejados | 132 y 158 | 22/4 y 53/28 | Desbloqueo bidireccional y persistencia de cada nueva pareja |
| Exploración y finalización | 176 salas | 60 salas | Bucles de mapa, contador, secretos y condición original de exploración en la fase final |

No basta con trasladar el grupo de enemigos: habrá que adaptar sus condiciones por sala y todos los callbacks necesarios. El Scanner se redistribuirá junto con sus referencias; la forma exacta de descubrir la pared de la sala 56 se comprobará al implementar los secretos, antes de presentarla como funcional.

## Entregas de construcción

| Entrega | Resultado revisable |
| --- | --- |
| 1. Diseño | Este documento, diagrama, orden de tarjetas/jefes, distribución principal y actualización del plan |
| 2. Acceso de servicio | Primeras 12 salas nuevas, tarjeta 1, encuentros y lockers; nuevo mapa visible completo y paneles separados |
| 3. Depósitos | Salas 13–24, tarjeta 2, conjunto de Sanford y primer ascensor de regreso |
| 4. Archivo y capilla | Salas 25–36, tarjeta 3 con emboscada, conjunto de Deimos y Jebus con halo |
| 5. Laboratorios | Salas 37–48, tarjeta 4, equipo avanzado y Tricky con PID |
| 6. Torre y cierre | Salas 49–60, segundo ascensor, secreto, ADN, batalla final y extracción |
| 7. Revisión 1.0 | Partida completa, secretos, mapa, guardado/carga y corrección de bloqueos |

Una entrega puede usar varios commits pequeños relacionados; el nombre del SWF de juego seguirá siendo `Madness_Retaliation_Prueba.swf`. La distribución definitiva de cada zona se registrará al implementarla. El repositorio mantendrá únicamente el juego y los documentos.

La campaña nueva tendrá un guardado distinto de `madness_fase3_campana`. Cada entrega declarará su identificador y si requiere START NEW GAME; no se prometerá compatibilidad entre versiones que cambien los datos guardados de lockers, accesos o eventos.

La versión 1.0 se cerrará cuando Patrick pueda empezar, obtener las cuatro tarjetas, superar ambos jefes y la batalla final, llegar a extracción y recuperar su progreso después de cerrar y abrir el juego. Los secretos deberán ser alcanzables y el mapa deberá reflejar tanto lo visitado como lo pendiente. El diseño general queda preparado; esas comprobaciones corresponden a las siguientes entregas jugables.
