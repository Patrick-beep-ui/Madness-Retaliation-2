# Pruebas y evidencia

## Pruebas jugables confirmadas por Patrick

| Versión | Qué se comprobó | Estado |
| --- | --- | --- |
| Prueba 01 | Arranque, cinemática, cuatro objetos adicionales, equipamiento y uso en combate, guardado y carga tras cerrar y abrir | Confirmado por el usuario |
| Prueba 02 | Primer combate con un agente de lentes rojos y resto del juego observado durante la prueba | Confirmado por el usuario |
| Base de fase 1 | Mismos bytes del SWF de prueba 02 | Verificado por SHA-256 y comparación completa; hereda la prueba del mismo archivo |
| Variante temporal con tablas más largas | Grupo ampliado de 4 a 12 enemigos, locker trasladado y ampliado de 2 a 3 recompensas, stock cambiado, decimal adicional y nombre de guardado más largo | Construcción y lectura estática verificadas; ejecución pendiente |

La fase 1 no publica esa variante temporal como una nueva campaña. El SWF estable permanece igual a la prueba 02.

## Huellas de referencia

| Archivo | SHA-256 |
| --- | --- |
| Original recibido | `a67e48dc5e09455747d74a63699a0523a63a35adb464acdba836527a4e04b6ea` |
| Prueba 02 / `reference/base.swf` / SWF estable de fase 1 | `77019e29d36dacf0481a28d59e45dc22b8ad171618b74626929022d4e37a8d69` |

`BUILD_MANIFEST.json` registra la huella de cada entrega. Si los datos cambian, no se debe seguir atribuyendo al nuevo archivo la comprobación jugable de la referencia.

## Comprobaciones automáticas

`python tools/verify.py` verifica reproducción del SWF, manifiesto, referencias AS3, instantáneas de datos y catálogo extraído.

`python -m unittest discover -s tests -v` ejecuta:

1. Reproducción exacta y determinista del archivo comprobado.
2. Cambios de longitud conservando los recursos y la referencia.
3. Rechazo de datos inválidos antes de sobrescribir una salida existente.
4. Límites actuales del mapa y reserva del guardado original.
5. Rechazo de contenedores SWF truncados o con datos sobrantes.
6. Si `FFDEC_JAR` está configurado, descompilación independiente del archivo modificado y comparación de sus tablas, incluyendo los cambios de guardado en sus diferentes vistas.

En la preparación de esta entrega, **las seis comprobaciones pasaron**, incluida la lectura independiente con JPEXS 26.6.0. Sin Java/JPEXS, las cinco primeras funcionan con Python estándar y la sexta se marca como omitida.

## Lo que las comprobaciones automáticas no prueban

No ejecutan ActionScript, no recorren la campaña, no verifican visualmente las animaciones y no demuestran que un mapa modificado sea completable. Comprobar las tablas de un SWF no sustituye la prueba en Flash Player.

El entorno anterior no pudo abrir el navegador utilizado para el emulador. Ese resultado no fue un fallo observado del juego y no se registra como una prueba jugable aprobada.

## Lista breve para cada futura entrega jugable

- [ ] Comprobar arranque y carga de la sala esperada.
- [ ] Revisar el cambio concreto: encuentro, locker, acceso o recurso.
- [ ] Completar un combate y observar sus animaciones y turnos, cuando corresponda.
- [ ] Revisar mapa y minimapa si cambia el recorrido.
- [ ] Guardar, cerrar, abrir y cargar cuando se afecte estado persistido.
- [ ] Registrar resultado y problemas encontrados junto con el commit.

La comprobación debe ajustarse al alcance del cambio. La prueba de una campaña completa se reserva para los hitos que la requieren.
