# Madness Retaliation — plan de trabajo

Objetivo: crear una continuación personal conservando las mecánicas, animaciones y sensación del juego original. Primero construiremos una campaña con los recursos existentes; después ampliaremos el catálogo y los comportamientos.

Estado: fases 0 y 1 completadas en el alcance descrito; fases 2–9 pendientes. La fase 1 conserva el mismo SWF comprobado de la prueba 02. Los archivos temporales con tablas redimensionadas pasaron construcción y descompilación independiente; su ejecución en Flash Player se comprobará antes de publicar el recorrido de fase 2. La ejecución de las pruebas 01 y 02 fue confirmada por Patrick en su computadora. Las propuestas de contenido y cantidades siguientes son objetivos de trabajo, no funcionalidades ya implementadas.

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

Entregables existentes: SWF original, paquete de inspección, prueba 01 de inventario y prueba 02 del primer encuentro, con sus paquetes técnicos.

## Fase 1 — Base de edición y construcción

- [x] 1.1 Organizar el original, las versiones comprobadas, los scripts y los registros de cambios en una estructura versionada.
- [x] 1.2 Separar las definiciones de salas, conexiones, enemigos, accesos y recompensas en archivos editables.
- [x] 1.3 Preparar un proceso de construcción que soporte cambios de tamaño en esas definiciones; los primeros parches solo demostraron sustituciones de igual longitud.
- [x] 1.4 Identificar las dependencias entre números de sala, jefes, tarjetas, eventos, exploración y guardado.
- [x] 1.5 Comprobar una construcción de referencia que preserve el funcionamiento ya verificado.

Entregable: base de trabajo reproducible y una versión de referencia jugable.

Cierre: poder hacer una modificación de datos y producir un SWF válido, con cambios delimitados, conservando los recursos y comportamientos requeridos. Validar jugando cualquier reconstrucción que afecte código o recursos previamente no transformados.

## Fase 2 — Mapa nuevo mínimo y lockers

- [ ] 2.1 Diseñar y conectar un recorrido de prueba de 4–6 salas con una ramificación.
- [ ] 2.2 Adaptar el mapa visual y el minimapa para que coincidan con las conexiones nuevas.
- [ ] 2.3 Mover un locker y modificar su contenido usando armas, cabezas, cuerpos y consumibles existentes.
- [ ] 2.4 Incorporar un acceso con tarjeta y colocar la tarjeta en una zona alcanzable.
- [ ] 2.5 Comprobar recorridos de ida y vuelta, marcador del mapa, desbloqueo, recogida de objetos y guardado/carga.

Entregable: SWF de recorrido nuevo con mapa, recompensa y acceso funcionales.

Cierre: recorrer todas sus salas sin bloqueos involuntarios; encontrar el locker, obtener la tarjeta y abrir el acceso previsto. El mapa debe representar correctamente el recorrido.

## Fase 3 — Primer sector de campaña

- [ ] 3.1 Definir el objetivo y dibujar el recorrido del primer sector de 10–12 salas.
- [ ] 3.2 Construir cuatro encuentros con composiciones y posiciones diferentes.
- [ ] 3.3 Distribuir tres lockers con una progresión de armas, cabezas, cuerpos y consumibles.
- [ ] 3.4 Integrar una tarjeta, un atajo y una recompensa opcional de exploración.
- [ ] 3.5 Preparar el inventario inicial de campaña y un cierre provisional que permita terminar este sector de forma clara.
- [ ] 3.6 Completar una partida del sector y comprobar el guardado/carga antes y después de obtener la tarjeta.

Entregable: primera mini campaña jugable de principio a fin, con recursos originales.

Cierre: progresar mediante exploración y equipo sin depender de objetos gratuitos exclusivos de las pruebas. Mantener una variante de pruebas si facilita revisar encuentros y objetos.

## Fase 4 — Campaña completa con recursos originales

- [ ] 4.1 Definir el mapa general, sus sectores, el objetivo final y el orden de tarjetas y jefes.
- [ ] 4.2 Construir los sectores siguientes en entregas pequeñas y conectar sus mapas y accesos.
- [ ] 4.3 Completar la nueva distribución de enemigos, lockers, armas, cabezas, cuerpos y consumibles.
- [ ] 4.4 Integrar y comprobar los jefes y eventos originales necesarios en sus nuevas ubicaciones.
- [ ] 4.5 Actualizar los contadores de exploración, los secretos y la condición de finalización.
- [ ] 4.6 Recorrer la campaña completa y resolver dependencias de tarjetas, recompensas y eventos.

Entregable: mod de campaña completo, versión 1.0, utilizando los elementos del original.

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

Siguiente tarea: 2.1, diseñar el recorrido de prueba de 4–6 salas. Antes de entregarlo, comprobar jugando los cambios de tamaño de tablas y adaptar el mapa visual y el minimapa. Las versiones futuras se entregan por commit en este repositorio, manteniendo Madness_Retaliation_Prueba.swf como nombre estable.

## Bitácora de confirmaciones

- Prueba 01: Patrick confirmó arranque, cinemática, cuatro objetos adicionales, equipamiento y uso en combate, guardado y carga después de cerrar y abrir.
- Prueba 02: Patrick confirmó que el primer encuentro con un agente de lentes rojos funciona correctamente.
