# Construcción, actualización y entrega

## Uso cotidiano

Requisito de desarrollo: Python 3.10+ con su biblioteca estándar. El jugador no necesita Python. Java y JPEXS solo se utilizan en el análisis de referencia o en la comprobación independiente opcional.

```bash
python tools/build.py
python tools/verify.py
python -m unittest discover -s tests -v
```

El resultado jugable se escribe siempre en `Madness_Retaliation_Prueba.swf`, acompañado por `BUILD_MANIFEST.json`. Los errores de validación se detectan antes de sobrescribir ese SWF.

Para probar cambios de datos sin modificar la entrega actual:

```bash
python tools/build.py --campaign ruta/a/json --output .build/experimento.swf --manifest .build/experimento.json
```

## Referencia y reproducibilidad

El constructor parte siempre de `reference/base.swf`, no del archivo jugable de la raíz. Esa referencia es la prueba 02 confirmada por Patrick. `reference/index.json` fija su SHA-256 y describe las regiones editables de tres métodos sin saltos de control ni manejadores de excepción.

```mermaid
flowchart TD
    INPUT["JSON activo y referencia fijada"] --> CHECK["Validar esquema y hashes"]
    CHECK --> DIFF{"¿Cambian los datos?"}
    DIFF -->|No| EXACT["Copiar los bytes comprobados"]
    DIFF -->|Sí| PATCH["Generar inicializadores y ajustar tamaños"]
    PATCH --> VERIFY["Comprobar contenedor y recursos"]
    EXACT --> OUTPUT["SWF y manifiesto"]
    VERIFY --> OUTPUT
```

Con la configuración de fase 1, el SWF es exactamente la prueba 02. Que no aparezca como modificado en Git es el resultado esperado: se está documentando y preparando la base sin cambiar su contenido jugable.

Con cambios de configuración, el constructor:

1. Compara cada tabla con la instantánea fijada.
2. Sustituye únicamente los inicializadores de las tablas modificadas.
3. Genera literales AVM2 y actualiza las longitudes del método y el límite de pila cuando hace falta.
4. Amplía los pools de textos y números decimales conservando los índices existentes; sustituye la cadena común del guardado si se pide.
5. Actualiza las longitudes del DoABC y del SWF y comprime el resultado.
6. Comprueba que las demás etiquetas y la cabecera de película sigan iguales.

La generación de datos no reconstruye todo el proyecto de Flash ni incorpora un compilador general de ActionScript. El índice solo es válido para esta referencia concreta. Los métodos con saltos o excepciones no se redimensionan mediante este mecanismo.

## Archivos de referencia

| Ruta | Regla |
| --- | --- |
| `reference/original.swf` | Original recibido; conservar |
| `reference/base.swf` | Base comprobada de la prueba 02; conservar |
| `reference/as3/` | Lectura y documentación; no es la fuente activa del constructor |
| `reference/snapshot/` | Instantánea canónica de las tablas originales de esta base |
| `reference/index.json` | Regiones y hashes fijados a la base |
| `reference/item_ids.json` | Alias extraídos de `ITEM.as` |
| `campaign/` | Archivos activos editables |

Modificar los `.as` de referencia produce un error de hash y no cambia el juego. Para futuras modificaciones de lógica se deberá introducir y probar una vía de edición explícita.

## Lectura independiente opcional con JPEXS

Herramienta de referencia: [JPEXS Free Flash Decompiler 26.6.0](https://github.com/jindrapetrik/jpexs-decompiler/releases/tag/version26.6.0). No se descarga ni ejecuta automáticamente en la construcción cotidiana.

Con Java y `ffdec.jar` disponibles, se puede ejecutar el test adicional. En PowerShell:

```powershell
$env:FFDEC_JAR = 'C:\herramientas\ffdec\ffdec.jar'
python -m unittest discover -s tests -v
```

En Linux/macOS:

```bash
FFDEC_JAR=/ruta/a/ffdec.jar python -m unittest discover -s tests -v
```

Ese test construye una campaña temporal con tablas más largas, un decimal adicional y un nombre de guardado más largo, exporta el AS3 con JPEXS y compara los datos recuperados con los solicitados. No ejecuta el juego.

Para regenerar el índice después de una revisión deliberada de la referencia:

```bash
java -Djava.awt.headless=true -jar /ruta/a/ffdec.jar -selectclass Game_fla.MainTimeline -format script:pcodehex -export script .build/pcode reference/base.swf
python tools/index_reference.py .build/pcode/scripts/Game_fla/MainTimeline.pcode
```

La opción `--initialize-campaign` del indexador reemplaza los JSON activos por la referencia. Solo debe usarse para inicializar una copia nueva; no es un paso cotidiano de construcción.

## Entrega por Git

1. Editar los JSON o el código autorizado y construir.
2. Ejecutar verificaciones apropiadas al cambio y revisar el manifiesto.
3. Declarar si se conserva el guardado o se requiere una partida nueva.
4. Actualizar `CHANGELOG.md`, el estado de pruebas y las tareas correspondientes.
5. Incluir en el commit datos, herramientas, SWF y manifiesto que hayan cambiado.
6. Publicar en el repositorio que Patrick indicó. Mantener el nombre del SWF de la raíz.

Patrick actualiza con `git pull` y vuelve a abrir ese archivo. No sustituimos archivos de la instalación de Flashpoint.

Para volver a una versión anterior sin perder trabajo local, se puede consultar o recuperar su SWF desde el historial de Git. No hace falta sobrescribir la referencia ni borrar partidas.

## Límites conocidos

- Las comprobaciones automáticas cubren datos, reproducción del archivo y conservación de recursos; no completan una partida.
- El mapa visual y los eventos necesitan cambios adicionales para una campaña nueva coherente.
- Se conservan 176 IDs de sala y los catálogos existentes. El límite de datos no implica que toda combinación esté equilibrada o sea jugable.
- Un SWF con configuración nueva se considera pendiente de prueba en Flash Player aunque el descompilador lo lea correctamente.
