# Fase 3 — Prototipo: extracción

**Confirmado por Patrick:** «10/10 también, sigue funcionando igual de bien». Este recorrido de 12 salas cumplió su función de prueba y no formará parte de la campaña nueva de la fase 4.

Consigue la tarjeta nivel 1 y alcanza la sala 12. El objetivo se muestra en la sala inicial; al llegar a extracción aparece **SECTOR COMPLETADO**. Es un cierre provisional: puedes seguir explorando, volver atrás y guardar.

## Jugar

Cierra el juego, ejecuta `git pull` y abre `Madness_Retaliation_Prueba.swf` con el mismo Flash Player de las pruebas anteriores. Elige **START NEW GAME** para iniciar esta campaña.

El grupo conserva sus cuatro personajes, equipo y stock iniciales del juego original. Las mejoras gratuitas de las pruebas de inventario se retiran; ahora hay que recoger equipo durante el recorrido. No se cambian las estadísticas globales de armas ni equipo, las animaciones ni las reglas del combate.

## Recorrido

| Sala | Nombre | Conexiones y contenido |
| --- | --- | --- |
| 1 | Inicio | Derecha: 2. Aviso del objetivo |
| 2 | Patio | Izquierda: 1; derecha: 3; abajo: 4. Primer combate |
| 3 | Cruce | Izquierda: 2; derecha: 9; abajo: 5 |
| 4 | Suministros | Arriba: 2. Locker opcional |
| 5 | Bodega | Arriba: 3; abajo: 6. Segundo combate |
| 6 | Pasarela | Arriba: 5; derecha: 7 |
| 7 | Arsenal | Izquierda: 6; derecha: 8. Locker de equipo |
| 8 | Control | Izquierda: 7; arriba: 10. Locker con tarjeta y ascensor nivel 1 |
| 9 | Acceso principal | Izquierda: 3; derecha: 10. Puerta nivel 1 |
| 10 | Galería | Izquierda: 9; derecha: 11; abajo: 8. Tercer combate |
| 11 | Seguridad | Izquierda: 10; derecha: 12. Última defensa |
| 12 | Extracción | Izquierda: 11. Aviso de sector completado |

Después del patio, conviene visitar los suministros opcionales de la sala 4. Desde el cruce baja hacia bodega, pasarela, arsenal y control. Recoge la tarjeta en control y pulsa el panel del ascensor para subir directamente a galería. Este atajo evita volver por las salas 7, 6, 5, 3 y 9.

También puedes volver por ese camino largo y usar la tarjeta en el panel de la puerta derecha de la sala 9. Antes de conseguirla, ese acceso debe denegarte el paso. Supera galería y seguridad para alcanzar extracción.

Mapa y minimapa muestran las 12 salas, sus nombres y conexiones. Las salas se revelan al explorar y el marcador indica tu posición. El enlace del ascensor está resaltado; el porcentaje se calcula sobre 12 salas.

## Cuatro encuentros

| Sala | Composición |
| --- | --- |
| 2. Patio | Tres enemigos básicos; uno con Glock |
| 5. Bodega | Dos agentes 1337, con Beretta y cuchillo, y un enemigo básico |
| 10. Galería | Agente con MP5, agente con Beretta y enemigo de melee |
| 11. Seguridad | Agente de lentes rojos con Desert Eagle, dos agentes 1337 y un básico con Glock |

Se mantienen los valores de las plantillas utilizadas: básicos con 3 HP, agentes 1337 con 5 HP y agente de lentes rojos con 10 HP. La dificultad del conjunto todavía requiere una partida completa.

## Tres lockers

| Sala | Recompensas |
| --- | --- |
| 4. Suministros, opcional | Beretta 92, Assault Armor y tres medkits |
| 7. Arsenal | Mossberg 500, Tactical Mask y dos flashbangs |
| 8. Control | Tarjeta nivel 1, bandana y dos medkits |

El locker opcional mejora el equipo antes de la bodega. El arsenal ofrece una escopeta y apoyo antes de los últimos encuentros. Recoge cada entrada del locker para conservar todos sus objetos.

## Guardado y comprobación jugando

Guardado independiente: `madness_fase3_campana`. Las partidas de las fases anteriores permanecen separadas. El cuarto commit conserva el guardado del tercero; los dos primeros commits de esta fase usaban identificadores temporales distintos.

- [ ] Arrancar una partida nueva y ver el objetivo en la sala 1.
- [ ] Completar los cuatro encuentros y equipar las recompensas.
- [ ] Recoger los tres lockers; comprobar que sus contenidos no reaparezcan al cargar.
- [ ] Verificar la denegación del acceso de la sala 9 antes de obtener la tarjeta.
- [ ] Guardar antes de conseguir la tarjeta, cerrar, abrir y cargar.
- [ ] Recoger la tarjeta en la sala 8 y utilizar el ascensor hacia la sala 10.
- [ ] Abrir también la puerta de la sala 9 con esa tarjeta.
- [ ] Guardar después del desbloqueo, cerrar, abrir y comprobar sala, equipo, tarjeta, accesos y exploración.
- [ ] Llegar a la sala 12 y ver SECTOR COMPLETADO; guardar y cargar allí para comprobar que el aviso y la ubicación se recuperen.
- [ ] Visitar las 12 salas y comprobar el mapa, el minimapa y el 100 % de exploración.

Durante la preparación se inspeccionaron los datos y el código del SWF y se renderizaron el mapa y los avisos de inicio y cierre. No se ha realizado una partida completa en Flash Player en este entorno. Patrick confirmó después el funcionamiento general del prototipo. La lista anterior queda como referencia de comprobación; su reporte no desglosa cada punto individual. Señaló detalles de fondos de salas y lockers que tapan el panel del ascensor. Solicitó un mapa completo visible desde el inicio y valoró positivamente los banners. Estas observaciones se incorporan al diseño de la campaña nueva.
