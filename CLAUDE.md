@.github/copilot-instructions.md

# Notas específicas para Claude Code

- Este repo es contenido de bootcamp (Dart/Flutter), no una app en producción — el código de
  `starter/` es material didáctico, evalúalo con ese criterio.
- Aquí no se crea ninguna carpeta `solution/`, tampoco ignorada por git. La solución de cada proyecto
  va en `bc-instructor/bc-flutter/<semana>/3-proyecto/` (repo privado). La línea de `.gitignore` es solo una red
  de seguridad: no la quites.
- Antes de generar contenido de una semana, lee el `README.md` de la semana anterior para
  mantener coherencia de progresión (especialmente el gestor de estado vigente: Provider
  semana 4, Riverpod desde semana 5, Bloc/Cubit desde semana 10).
- Antes de dar por terminada una semana, corre `./scripts/compilar-starters.sh week-NN`,
  `./scripts/verificar-enlaces.sh` y `python3 -I scripts/revisar_dependencias.py week-NN`, y añádela a
  `scripts/semanas-migradas.txt`.
- Las versiones salen de `docs/stack-versions.md`. Los widgets se importan de `package:material_ui/material_ui.dart`,
  no de `package:flutter/material.dart`.
- Al terminar el contenido real de una semana, elimina el `.gitkeep` de cada carpeta que ya
  tenga archivos — es solo un placeholder del scaffold, no debe quedar junto a contenido real.

<!-- uso-ia:inicio -->
## Uso de IA e integridad académica

- Toda semana nueva lleva el aviso de uso de IA en el proyecto y en la rúbrica, antes del primer `##`.
  Copia el bloque `uso-ia` de una semana existente y ajusta los enlaces.
- La norma está en `docs/uso-de-ia.md`. No la contradigas en enunciados ni rúbricas.
<!-- uso-ia:fin -->
