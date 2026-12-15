# Madness Retaliation 2 — mod personal

Base de trabajo para una campaña fan de **Madness Retaliation v1.5.8**. Conservamos el motor y los recursos originales mientras construimos la campaña por fases.

**Estado: fase 1 — base reproducible y documentación.** El archivo jugable sigue siendo **idéntico, byte por byte, a la prueba 02 que Patrick comprobó**: cuatro objetos adicionales al inicio y un agente de lentes rojos en el primer combate.

## Jugar y actualizar

```bash
git pull
```

Abre **[Madness_Retaliation_Prueba.swf](Madness_Retaliation_Prueba.swf)** con el mismo Flash Player que utilizaste en las pruebas. Desde Flashpoint puedes abrir su `flashplayer_32_sa.exe` y elegir **File → Open**.

Ese nombre se mantendrá para las próximas entregas. Para jugar solo necesitas actualizar el repositorio y abrir el SWF; Python y Java son herramientas de desarrollo.

La partida de esta base usa `madness_test_inv002`, separado del original y de la prueba 01. Las futuras entregas indicarán si conservan ese guardado o requieren partida nueva. Cierra el juego antes de actualizarlo.

## Documentación

| Documento | Contenido |
| --- | --- |
| [Base del juego](docs/BASE.md) | Arquitectura, turnos, animaciones, inventario y guardado, con diagramas Mermaid |
| [Datos editables](docs/DATOS.md) | Archivos JSON, ejemplos, identificadores y límites actuales |
| [Construcción](docs/CONSTRUCCION.md) | Cómo generar, verificar y entregar una versión |
| [Dependencias del mapa](docs/EVENTOS.md) | Salas y eventos que requieren atención al reorganizar el juego |
| [Catálogo](docs/CATALOGO.md) | Correspondencia entre armas, inventario y equipo |
| [Pruebas y evidencia](docs/PRUEBAS.md) | Qué se comprobó jugando, qué se comprobó automáticamente y qué sigue pendiente |
| [Plan por fases](docs/PLAN.md) | Lista de tareas del proyecto |
| [Historial](CHANGELOG.md) | Cambios y compatibilidad de guardados por entrega |

Los diagramas se renderizan directamente en GitHub. La documentación no requiere una aplicación, un servidor ni dependencias de interfaz.

## Desarrollar

Python **3.10 o posterior**, solo biblioteca estándar:

```bash
python tools/build.py
python tools/verify.py
python -m unittest discover -s tests -v
```

Edita [campaign/](campaign/), genera el SWF y revisa el manifiesto. La construcción usa la referencia fijada, no el último SWF generado. Así una modificación no acumula parches sobre otra accidentalmente.

```mermaid
flowchart TD
    JSON["JSON de campaña"] --> BUILD["Constructor Python"]
    BASE["SWF base comprobado"] --> BUILD
    BUILD --> SWF["SWF de nombre estable"]
    BUILD --> MANIFEST["Manifiesto de cambios"]
    SWF --> PLAYER["Comprobación en Flash Player"]
```

## Recursos y referencia

- `reference/original.swf`: original recibido, conservado sin cambios.
- `reference/base.swf`: prueba 02 comprobada, referencia de construcción.
- `reference/as3/`: 206 clases exportadas con JPEXS 26.6.0 para estudiar el código.
- `reference/snapshot/`: datos extraídos de esa referencia.
- `campaign/`: configuración activa que se modifica para cada entrega.
- `BUILD_MANIFEST.json`: identifica el contenido del SWF actual y su relación con la referencia.

Los `.as` son una **referencia descompilada**, no un proyecto FLA original recuperado ni una reconstrucción completa del proyecto de autoría. Las animaciones y demás recursos se conservan dentro del SWF.

Créditos del juego base: **RevolverRoach**, diseño, programación y arte; **Krinkels**, universo de Madness Combat. Este repositorio corresponde a una continuación fan personal.
