# Proceso de trabajo

Continuamos con el procedimiento utilizado en las pruebas 01 y 02:

1. Elegimos un cambio pequeño del plan.
2. Inspeccionamos el código o los recursos relevantes dentro del SWF.
3. Preparamos una copia modificada y comprobamos que contenga el cambio esperado.
4. Actualizamos `Madness_Retaliation_Prueba.swf` por commit en este repositorio y documentamos qué cambió.
5. Patrick hace `git pull`, abre el juego con Flash Player y comprueba el resultado.
6. Registramos su resultado antes de avanzar con el siguiente cambio.

El repositorio contiene el juego y su documentación. Las herramientas de análisis y edición se utilizan durante el trabajo, fuera de la entrega. Patrick no necesita compilar ni ejecutar herramientas para jugar.

## Comprobaciones de una entrega

La inspección del archivo y la prueba jugando se registran por separado. Poder leer un SWF con el descompilador no demuestra que todas sus funciones se ejecuten correctamente.

Cada cambio debe indicar:

- Qué comportamiento u objeto se modificó.
- Dónde encontrarlo y cómo probarlo.
- Si requiere partida nueva o conserva el guardado anterior.
- Qué se verificó durante la preparación y qué falta comprobar jugando.

## Guardados

La mini campaña actual usa `madness_fase3_campana`, separado de las pruebas anteriores. Empieza con START NEW GAME para estrenar este sector. Las próximas entregas indicarán si mantienen ese guardado.

Cambios de lockers y accesos pueden quedar ocultos al cargar una partida anterior, porque esos datos se guardan. Para comprobar encuentros y progresión nuevos, una partida nueva será la referencia cuando corresponda.

## Actualizar

Cierra el juego, ejecuta `git pull` y vuelve a abrir el mismo archivo SWF. No sustituimos archivos de la instalación de Flashpoint.
