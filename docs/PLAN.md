# Madness Retaliation — plan de trabajo

Objetivo: crear una continuación personal conservando las mecánicas, animaciones y sensación del juego original. Primero construiremos una campaña con los recursos existentes; después ampliaremos el catálogo y los comportamientos.

Estado: fases 0–3 confirmadas; diseño general de la fase 4 preparado. Las 12 salas del prototipo quedan fuera de la campaña nueva. Continuamos modificando gradualmente el SWF y entregándolo por commit en este repositorio.

## Forma de trabajar

- Trabajar una tarea o un grupo pequeño relacionado por entrega.
- Cada versión jugable incluirá un SWF, los cambios esperados y los pasos para comprobarlos. Conservar los archivos necesarios para reproducir la modificación.
- Registrar por separado la validación del archivo/código y la comprobación jugando. No marcar una prueba visual como aprobada hasta observarla o recibir la confirmación de Patrick.
- Mantener versiones anteriores y declarar si el guardado de una entrega es compatible con el anterior o usa un identificador separado.
- Conservar inicialmente las estadísticas y habilidades originales de las armas y del equipo. Cambiar la distribución y composición antes de introducir ajustes de balance.
- Crear contenido visual nuevo con referencias identificadas y un estilo coherente con el original. La incorporación de recursos y espacios nuevos todavía requiere una prueba técnica.

## Fase 0 — Pruebas de modificación: completada

- [x] 0.1 Recuperar e inspeccionar el SWF v1.5.8.
- [x] 0.2 Añadir al inventario inicial Desert Eagle, Mossberg 500, Assault Helmet y Assault Armor.
- [x] 0.3 Comprobar arranque, cinemática, inventario, equipamiento, combate y guardado/carga de la prueba 01.
- [x] 0.4 Sustituir un enemigo del primer combate por el agente de lentes rojos con Desert Eagle y 10 HP.
- [x] 0.5 Confirmar el funcionamiento de la prueba 02.

Entregables comprobados: prueba 01 de inventario y prueba 02 del primer encuentro. Estas pruebas son los antecedentes del SWF actual.

## Fase 1 — Entender y documentar la base

- [x] 1.1 Identificar las clases y estructuras principales del juego.
- [x] 1.2 Documentar combate, animaciones, inventario, salas y guardado.
- [x] 1.3 Documentar identificadores y dependencias de los eventos.
- [x] 1.4 Añadir diagramas sencillos para compartir el entendimiento del juego.
- [x] 1.5 Mantener el SWF comprobado en GitHub con un nombre estable.

Entregable: documentación de consulta junto al juego comprobado.

Proceso acordado: inspeccionar y modificar el SWF como en las pruebas 01 y 02, actualizarlo por commit y comprobar cada cambio jugando.

## Fase 2 — Mapa nuevo mínimo y lockers

- [x] 2.1 Diseñar y conectar un recorrido de prueba de 4–6 salas con una ramificación.
- [x] 2.2 Adaptar el mapa visual y el minimapa para que coincidan con las conexiones nuevas.
- [x] 2.3 Mover un locker y modificar su contenido usando armas, cabezas, cuerpos y consumibles existentes.
- [x] 2.4 Incorporar un acceso con tarjeta y colocar la tarjeta en una zona alcanzable.
- [x] 2.5 Comprobar recorridos de ida y vuelta, marcador del mapa, desbloqueo, recogida de objetos y guardado/carga.

Entregable implementado: SWF de seis salas con mapa, recompensa y acceso por tarjeta. Patrick confirmó el funcionamiento completo de este sector.

Cierre: recorrer todas sus salas sin bloqueos involuntarios; encontrar el locker, obtener la tarjeta y abrir el acceso previsto. El mapa debe representar correctamente el recorrido.

## Fase 3 — Primer sector de campaña

- [x] 3.1 Definir el objetivo y dibujar el recorrido del primer sector de 10–12 salas.
- [x] 3.2 Construir cuatro encuentros con composiciones y posiciones diferentes.
- [x] 3.3 Distribuir tres lockers con una progresión de armas, cabezas, cuerpos y consumibles.
- [x] 3.4 Integrar una tarjeta, un atajo y una recompensa opcional de exploración.
- [x] 3.5 Preparar el inventario inicial de campaña y un cierre provisional que permita terminar este sector de forma clara.
- [x] 3.6 Completar una partida del sector y comprobar el guardado/carga antes y después de obtener la tarjeta.

Entregable: mini campaña de prueba confirmada por Patrick: «10/10 también, sigue funcionando igual de bien». Se detectaron detalles de fondos y paneles, y se solicitó ver el mapa completo. El recorrido se conserva como prototipo y no se incorporará a la fase 4.

Cierre: progresar mediante exploración y equipo sin depender de objetos gratuitos exclusivos de las pruebas. Mantener una variante de pruebas si facilita revisar encuentros y objetos.

## Fase 4 — Campaña completa con recursos originales

- [x] 4.1 Definir el mapa general, sus sectores, el objetivo final y el orden de tarjetas y jefes. Diseño inicial en [FASE_4.md](FASE_4.md).
- [ ] 4.2 Construir desde cero las cinco zonas nuevas en entregas pequeñas y conectar sus mapas y accesos. Incorporar mapa completo visible, fondos coherentes y paneles accesibles.
- [ ] 4.3 Completar la nueva distribución de enemigos, lockers, armas, cabezas, cuerpos y consumibles.
- [ ] 4.4 Integrar y comprobar los jefes y eventos originales necesarios en sus nuevas ubicaciones.
- [ ] 4.5 Actualizar los contadores de exploración, los secretos y la condición de finalización.
- [ ] 4.6 Recorrer la campaña completa y resolver dependencias de tarjetas, recompensas y eventos.

Entregable: mod de campaña completo, versión 1.0, utilizando los elementos del original. El diseño inicial contempla 60 salas nuevas, cinco zonas, cuatro tarjetas y los eventos originales trasladados. Primera entrega: diseño documentado; construcción pendiente.

Cierre: poder empezar y terminar la campaña nueva; todas las zonas previstas deben ser alcanzables con sus requisitos, y mapa, progresión y guardado deben coincidir con la campaña.

## Fase 5 — Balance de enemigos y progresión

- [ ] 5.1 Registrar los encuentros demasiado fáciles, largos o difíciles durante partidas reales.
- [ ] 5.2 Ajustar primero cantidades, posiciones, combinaciones, equipo enemigo y recursos disponibles.
- [ ] 5.3 Ajustar vida de enemigos concretos cuando haga falta; añadir ajustes individuales de AP, regeneración, defensa o daño solo si existe una necesidad de diseño comprobada.
- [ ] 5.4 Repetir los encuentros afectados y comprobar su relación con el equipo disponible en ese momento.

Entregable: campaña revisada y registro de ajustes de balance.

Cierre: que la dificultad progrese de forma razonable y haya varias combinaciones útiles de equipo. Las estadísticas originales de las armas se conservan por defecto. Si no hacen falta ajustes individuales de enemigos, documentarlo y continuar.

## Fase 6 — Demostrar que podemos ampliar el catálogo

- [ ] 6.1 Identificar cómo incorporar símbolos, identificadores, posiciones de inventario y referencias de equipamiento adicionales.
- [ ] 6.2 Añadir una cabeza y un cuerpo de prueba conservando todos los existentes.
- [ ] 6.3 Añadir un arma de prueba con una animación existente y una identidad visual reconocible.
- [ ] 6.4 Verificar sus iconos, cantidades, equipamiento, representación en combate y guardado/carga.
- [ ] 6.5 Verificar que conviven con los elementos originales y documentar el proceso para repetir la incorporación.

Entregable: SWF que demuestra la incorporación de recursos y entradas adicionales al catálogo.

Cierre: disponer de objetos nuevos independientes, sin sustituir los originales, que puedan conseguirse, equiparse y conservarse en una partida guardada. La viabilidad y el alcance de esta fase requieren investigación; todavía no se ha probado con los parches anteriores.

## Fase 7 — Primeros paquetes de personajes y armas

- [ ] 7.1 Seleccionar referencias concretas y definir un primer grupo pequeño de incorporaciones de Madness Combat y Project Nexus.
- [ ] 7.2 Incorporar enemigos de ojo amarillo, máscara roja y blindados, uno por entrega, empezando por comportamientos existentes cuando encajen.
- [ ] 7.3 Incorporar una primera SMG silenciada con gráfico, sonido, icono y animación compatibles.
- [ ] 7.4 Definir y comprobar las características de las armas nuevas sin modificar las estadísticas de las originales.
- [ ] 7.5 Distribuir los personajes y objetos nuevos en encuentros, lockers y recompensas apropiados para su dificultad.

Entregables: paquete inicial de enemigos y paquete inicial de armas, publicados como incrementos jugables separados.

Cierre: cada incorporación debe estar identificada visualmente, funcionar en combate, tener una forma de aparición u obtención y persistir correctamente cuando corresponda. Ajustar la selección concreta después de las referencias y la prueba técnica de la fase 6.

## Fase 8 — Habilidades, animaciones y jefes especiales

- [ ] 8.1 Diseñar e implementar una primera habilidad nueva en un encuentro de prueba.
- [ ] 8.2 Probar el brazo mutante de Hank como arma melee, definiendo ataque, alcance, animación, coste de AP y efectos.
- [ ] 8.3 Diseñar una variante de Tricky con el dispositivo de improbabilidad, con ataques y transiciones observables y reglas claras.
- [ ] 8.4 Integrar estos elementos en encuentros o jefes de la campaña y comprobar sus interacciones con las habilidades originales.

Entregables: prototipo del brazo mutante, prototipo del jefe especial y versiones integradas cuando pasen sus comprobaciones.

Cierre: que funcionen animaciones, daño, turnos, estados y condiciones de victoria sin bloquear el combate. Son los elementos de mayor incertidumbre técnica y deben dividirse en prototipos pequeños según lo aprendido.

## Fase 9 — Integración final y versión estable

- [ ] 9.1 Revisar la distribución y dificultad de la campaña completa con el contenido nuevo incorporado.
- [ ] 9.2 Comprobar inventarios, mapas, tarjetas, jefes, guardado/carga y condiciones de finalización en una partida completa.
- [ ] 9.3 Ajustar presentación, título, descripciones y créditos para la versión fan.
- [ ] 9.4 Preparar el SWF final, instrucciones, historial de cambios, limitaciones conocidas y fuentes necesarias para reproducirlo.

Entregable: versión estable de la continuación personal, con campaña nueva y el contenido adicional que haya superado sus pruebas.

Cierre: una partida completa confirmada y un paquete final reproducible, sin problemas conocidos que impidan progresar o completar el juego.

## Siguiente tarea

Siguiente tarea: 4.2, construir el acceso de servicio (salas nuevas 1–12) siguiendo [FASE_4.md](FASE_4.md). Este recorrido reemplazará al prototipo, con un guardado independiente. La primera entrega de fase 4 es de diseño y mantiene intacto el SWF comprobado.

## Bitácora de confirmaciones

- Prueba 01: Patrick confirmó arranque, cinemática, cuatro objetos adicionales, equipamiento y uso en combate, guardado y carga después de cerrar y abrir.
- Prueba 02: Patrick confirmó que el primer encuentro con un agente de lentes rojos funciona correctamente.
- Fase 2: Patrick confirmó el recorrido completo, mapas, progresión y guardado/carga: «10/10, todo funcionando correctamente».
- Fase 3: Patrick confirmó el funcionamiento general de la mini campaña. Señaló fondos poco coherentes con algunas salidas, lockers tapando paneles y preferencia por mostrar todo el mapa desde el inicio. También confirmó que los banners resultaron útiles.
- Fase 4: Patrick pidió excluir las 12 salas de prueba y diseñar una campaña nueva desde cero.
