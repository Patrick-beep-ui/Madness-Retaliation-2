# Pruebas del juego

## Resultados confirmados por Patrick

| Versión | Qué se comprobó | Estado |
| --- | --- | --- |
| Prueba 01 | Arranque, cinemática, cuatro objetos adicionales, equipamiento, uso en combate y guardado/carga después de cerrar y abrir | Confirmado |
| Prueba 02 | Primer encuentro con un agente de lentes rojos y funcionamiento durante la prueba | Confirmado |
| Limpieza del repositorio | Se conservó exactamente el SWF de la prueba 02 | Comprobación histórica previa a la fase 2 |
| Sector de la fase 2 | Seis salas, mapa y minimapa, tarjeta, puerta, lockers y guardado/carga | Confirmado por Patrick: todo funcionando correctamente |

## Fase 3 — Pendiente de comprobación jugando

Mini campaña implementada en cuatro commits: 12 salas, cuatro encuentros, tres lockers, tarjeta, atajo y cierre en extracción. Se inspeccionaron los datos del SWF y se renderizaron el mapa y los avisos. No se ha observado una partida completa de esta versión. La lista de comprobación está en [FASE_3.md](FASE_3.md).

## Lista para futuras versiones

- [ ] Comprobar arranque y llegada a la sala esperada.
- [ ] Revisar el cambio concreto: encuentro, locker, acceso u objeto.
- [ ] Completar un combate y observar turnos y animaciones cuando corresponda.
- [ ] Revisar mapa y minimapa si cambia el recorrido.
- [ ] Guardar, cerrar, abrir y cargar cuando se afecte estado persistido.
- [ ] Registrar el resultado junto con la versión o el commit.

La revisión del archivo y la prueba jugando son comprobaciones distintas. Solo registramos una prueba jugable como aprobada cuando la observamos o Patrick la confirma.
