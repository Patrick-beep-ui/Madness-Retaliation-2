# Project instructions

- User-facing documentation is in Spanish. Read README.md and docs/BASE.md before changing the game.
- This repository is the delivery destination authorized by Patrick. Maintain the stable root filename `Madness_Retaliation_Prueba.swf`; deliver updates as commits here. Do not additionally save repository-backed files in ChatGPT Library.
- Read docs/CONSTRUCCION.md, docs/DATOS.md, docs/EVENTOS.md and the relevant plan task for implementation work.
- The current phase-1 reference is byte-identical to user-verified test 02. Preserve reference/base.swf, reference/original.swf, reference/as3, reference/snapshot and reference/index.json unless the user explicitly requests a reference migration.
- Change campaign JSON for supported data edits. Generate the stable SWF and BUILD_MANIFEST.json with `python tools/build.py`. Do not patch the generated root file independently of the builder.
- Run `python tools/verify.py` and the relevant integration checks. A variable-length build or compiler change should also pass the independent JPEXS check when the tool is available.
- Never report static inspection as a gameplay test. Record user-confirmed gameplay separately in docs/PRUEBAS.md and update CHANGELOG.md.
- Preserve existing weapon statistics by default. New map topology also needs work on its visual map/minimap and special-room dependencies; JSON edits alone do not implement that feature.
- Explicitly state save compatibility for each gameplay change. Existing saves can override configured lockers/access data.
- Scope to the agreed plan task. Do not introduce new characters, balance changes or campaign content as part of documentation/build-tool maintenance.
