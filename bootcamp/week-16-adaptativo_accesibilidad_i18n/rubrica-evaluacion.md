# Rúbrica de Evaluación — Semana 16

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Condición para evaluar:** la entrega incluye `USO-IA.md` completo, según la
> [política de uso de IA](../../docs/uso-de-ia.md). Si falta, se devuelve sin nota y se puede corregir una vez. Ocultar
> el uso de IA se trata como plagio. Declararlo no baja la nota.
<!-- uso-ia:fin -->

## Distribución de Puntaje

| Tipo de Evidencia | Peso | Instrumento |
|---|---|---|
| Conocimiento 🧠 | 30% | Cuestionario teórico |
| Desempeño 💪 | 40% | Ejercicios en clase |
| Producto 📦 | 30% | Proyecto entregable |

**Mínimo aprobatorio**: 70% en cada tipo de evidencia.

## 🧠 Conocimiento (30%)

| Criterio | Puntos |
|---|---|
| Por qué se decide por el ancho de la ventana y no por el tipo de aparato | 15 |
| `MediaQuery.sizeOf` frente a `LayoutBuilder`: qué mide cada uno | 15 |
| Qué estado se pierde al cambiar de disposición y dónde ponerlo | 15 |
| El árbol semántico: qué aporta Material y qué debes aportar tú | 20 |
| Contraste, área táctil y letra grande: los mínimos y de dónde salen | 15 |
| Archivos `.arb`, plurales y qué idioma se elige si no hay traducción | 20 |

## 💪 Desempeño (40%)

| Ejercicio | Puntos | Criterio |
|---|---|---|
| Ejercicio 01 (layout adaptativo) | 35 | Pasos completos; los tests de teléfono, ventana media y tableta en verde |
| Ejercicio 02 (accesibilidad) | 35 | Pasos completos; explica qué test arregló cada paso |
| Ejercicio 03 (internacionalización) | 30 | Pasos completos; agrega un texto nuevo en los dos idiomas durante la clase |

## 📦 Producto (30%)

Proyecto **App Adaptativa, Accesible y en Dos Idiomas**, adaptado al dominio asignado:

| Criterio | Puntos |
|---|---|
| Textos en los dos `.arb`, incluidos validación, SnackBar y etiquetas | 25 |
| Navegación lateral y cuadrícula según el ancho | 20 |
| Nombres, región viva y letra al 200 % sin desbordes | 25 |
| Recorrido con TalkBack o VoiceOver: tarea, problemas encontrados y cómo se resolvieron | 15 |
| `flutter analyze` sin errores y `flutter test` en verde | 15 |

### Criterios transversales

- ✅ Implementación coherente con el dominio asignado
- ✅ Sin copia de implementaciones de otros aprendices
- ✅ `flutter analyze` sin errores y `flutter test` pasando (verificable con Docker)
- ✅ El aprendiz explica y demuestra lo que entrega

## Escala de Calificación

| Rango | Nivel |
|---|---|
| 90-100% | Sobresaliente |
| 80-89% | Notable |
| 70-79% | Aprobado |
| < 70% | No aprobado (requiere recuperación) |

## Formato de Entrega

- Repositorio del estudiante, carpeta `week-16/` con la misma estructura de `3-proyecto/starter/`
- Commit final con mensaje `feat(week-16): complete adaptive and accessible project`
- Fecha límite: fin de la semana 16, antes de iniciar la semana 17
