# Historial

## Repositorio simplificado

Se conservan únicamente el juego, el README y los documentos. Se retiran las herramientas, configuraciones, pruebas automatizadas y copias de código añadidas durante la fase 1.

El SWF permanece igual a la prueba 02. Se mantiene el guardado `madness_test_inv002`.

## Prueba 02 — Primer encuentro

- Conserva los cuatro objetos adicionales de la prueba 01.
- Sustituye un enemigo del primer combate por un agente de lentes rojos con Desert Eagle y 10 HP.
- Usa el guardado independiente `madness_test_inv002`.
- Patrick confirmó su funcionamiento.

## Prueba 01 — Inventario inicial

- Añade una Desert Eagle, una Mossberg 500, un Assault Helmet y una Assault Armor disponibles en partida nueva.
- Conserva los atributos originales de los objetos.
- Usa el guardado independiente `madness_test_inv001`.
- Patrick confirmó inventario, equipamiento, combate, cinemática y guardado/carga.

## Fase 2 — Entrega 1: recorrido y mapas

- Nuevo recorrido de seis salas, con una ramificación hacia bodega y armería.
- Mapa grande y minimapa adaptados al recorrido, con contador de seis salas.
- Encuentros distribuidos en cruce, bodega y sala final; atributos originales conservados.
- Se mantiene el inventario adicional de las pruebas anteriores.
- Guardado independiente `madness_fase2_mapa`. Empezar con START NEW GAME.
- Inspección del SWF y renderizado del mapa realizados; comprobación en Flash Player pendiente.

## Fase 2 — Entrega 2: progresión y recompensas

- Locker con tarjeta nivel 1 en la bodega (sala 5).
- Puerta derecha de la sala 3 bloqueada hasta obtener esa tarjeta.
- Locker de la armería (sala 6) con Ingram MAC-10, bandana y dos medkits.
- Acceso nivel 1 señalado en el mapa.
- Guardado independiente `madness_fase2_sector`; requiere START NEW GAME para esta prueba.
- Datos del SWF comprobados con el descompilador; comprobación jugando pendiente.

## Fase 2 — Entrega 3: presentación y cierre

- Fondo del minimapa ampliado para cubrir sus extremos al visitar las salas 1 y 4.
- Instrucción de cierre integrada en el encabezado del mapa grande, evitando que el pie se mezcle con el minimapa.
- Guía final de recorrido, tarjeta, locker y comprobación de guardado/carga en FASE_2.md.
- Se conserva `madness_fase2_sector`; esta corrección de presentación mantiene la partida de la entrega 2.
- Archivo leído nuevamente con el descompilador y mapa renderizado. Confirmación jugando en Flash Player pendiente.

## Fase 2 — Confirmación del usuario

Patrick confirmó que todo el sector funciona correctamente, incluyendo la progresión y las comprobaciones descritas. Esta confirmación corresponde al SWF de la fase 2.

## Fase 3 — Entrega 1: recorrido y objetivo

- Nuevo recorrido de 12 salas y objetivo de llegar a extracción, sala 12.
- Mapas ampliados y contador de exploración sobre 12 salas.
- Dos rutas de acceso con tarjeta: puerta principal y ascensor que acorta el regreso.
- En esta entrega se conserva temporalmente el equipo gratuito y los encuentros sencillos de la prueba anterior.
- Guardado independiente `madness_fase3_recorrido`.
- Datos del SWF inspeccionados y mapa renderizado; prueba jugando de la fase 3 pendiente.

## Fase 3 — Entrega 2: encuentros e inventario

- Cuatro encuentros diferentes: patio, bodega, galería y seguridad.
- Mezcla de enemigos básicos, agentes 1337, tiradores y agente de lentes rojos, con equipo y valores originales de esas plantillas.
- Inventario inicial de campaña restaurado al del juego original; se retiran los cuatro objetos gratuitos de prueba.
- Guardado separado `madness_fase3_encuentros`.
- Datos inspeccionados en el SWF; comprobación jugando pendiente.

## Fase 3 — Entrega 3: recompensas y progresión

- Tres lockers: suministros opcionales en 4, arsenal en 7 y control en 8.
- Armas, cabezas, cuerpo y consumibles distribuidos como progresión de campaña.
- Tarjeta nivel 1 trasladada a control; abre la puerta de acceso y el ascensor del atajo.
- Guardado independiente `madness_fase3_campana`.
- Distribución inspeccionada en el SWF; comprobación jugando pendiente.

## Fase 3 — Entrega 4: objetivo visible y cierre provisional

- Aviso del objetivo en la sala 1 y aviso SECTOR COMPLETADO en extracción, sala 12.
- Los avisos se integran en los fondos de esas salas; no añaden flags ni alteran el código de combate o guardado de la entrega 3.
- Se puede seguir explorando y guardar después de llegar a extracción; al cargar en la sala 12 se vuelve a mostrar el cierre.
- Se conserva `madness_fase3_campana` y la compatibilidad con la entrega 3.
- Guía final y documentación actualizadas. Mapa, inicio y cierre renderizados; datos inspeccionados. Partida completa en Flash Player pendiente de confirmación de Patrick.

## Fase 3 — Confirmación y observaciones de Patrick

- Confirmó el funcionamiento general: «10/10 también, sigue funcionando igual de bien».
- Señaló fondos poco coherentes con ciertas salidas y lockers que tapan el panel del ascensor.
- Solicitó ver el mapa completo desde el inicio, diferenciando explorado y pendiente, y valoró positivamente los banners.
- Decidió que las 12 salas eran un prototipo y no deben formar parte de la campaña de la fase 4.

## Fase 4 — Entrega 1: diseño de la campaña nueva

- Diseño inicial de 60 salas nuevas en cinco zonas, con rutas, desvíos y dos ascensores de regreso.
- Orden de cuatro tarjetas, emboscada de tarjeta 3, Jebus, Tricky, ADN, batalla final y extracción.
- Distribución principal de equipo y recompensas opcionales, incluyendo conjuntos de Hank, Sanford y Deimos.
- Criterios de mapa completo, fondos y paneles; exploración opcional para la victoria y adaptación de los eventos originales.
- Entregas de construcción y criterios de cierre 1.0 en FASE_4.md.
- El SWF permanece idéntico al prototipo confirmado. La campaña nueva se construirá en las siguientes entregas.

## Fase 4 — Entrega 2: Acceso de servicio

- Primeras 12 salas completamente nuevas; tarjeta 1, mapa visible desde el inicio, fondos interiores y locker separado del panel.
- 12 salas activas, 6 encuentros y 6 lockers.
- Guardado separado `madness_mr2_f4_12`. Las versiones de construcción requieren partida nueva.
- No se añaden herramientas, workflows ni pruebas automatizadas al repositorio.

## Fase 4 — Entrega 3: Depósitos

- Conecta depósitos, tarjeta 2, reserva de Sanford y ascensor bidireccional 22–4.
- 24 salas activas, 13 encuentros y 11 lockers.
- Guardado separado `madness_mr2_f4_24`. Las versiones de construcción requieren partida nueva.
- No se añaden herramientas, workflows ni pruebas automatizadas al repositorio.

## Fase 4 — Entrega 4: Archivo y capilla

- Conecta el archivo y la capilla; traslada emboscada de tarjeta 3 y Jebus, conserva el halo y prepara la reserva de Deimos.
- 36 salas activas, 19 encuentros y 17 lockers.
- Guardado separado `madness_mr2_f4_36`. Las versiones de construcción requieren partida nueva.
- No se añaden herramientas, workflows ni pruebas automatizadas al repositorio.

## Fase 4 — Entrega 5: Laboratorios

- Conecta laboratorios; tarjeta 4, Scanner, equipo avanzado y evento original de Tricky con PID.
- 48 salas activas, 26 encuentros y 23 lockers.
- Guardado separado `madness_mr2_f4_48`. Las versiones de construcción requieren partida nueva.
- No se añaden herramientas, workflows ni pruebas automatizadas al repositorio.

## Fase 4 — Entrega 6: Torre y extracción

- Completa torre, ascensor 53–28 condicionado a tarjeta 4 y PID, secreto, ADN, batalla final, secuencia original y extracción en la sala 60.
- 60 salas activas, 32 encuentros y 28 lockers.
- Guardado separado `madness_mr2_v1`. Las versiones de construcción requieren partida nueva.
- No se añaden herramientas, workflows ni pruebas automatizadas al repositorio.
