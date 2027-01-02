# Rúbrica de Evaluación — Semana 17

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
| Presupuesto por cuadro y papel de cada hilo | 20 |
| Por qué se mide en profile y en un teléfono | 15 |
| `watch`, `select` y `read`: qué reconstruye cada uno | 20 |
| Memoria de una imagen y para qué sirve `ResizeImage` | 15 |
| Por qué `async` no evita el bloqueo y qué hace `Isolate.run` | 20 |
| Cómo se reconoce una fuga de memoria | 10 |

## 💪 Desempeño (40%)

| Ejercicio | Puntos | Criterio |
|---|---|---|
| Ejercicio 01 (reconstrucciones) | 35 | Pasos completos; dice qué se reconstruye antes y después de cada paso |
| Ejercicio 02 (listas, imágenes y pintura) | 35 | Pasos completos; calcula la memoria de la foto antes y después |
| Ejercicio 03 (isolates) | 30 | Pasos completos; muestra el bloque `computeReport` en DevTools |

## 📦 Producto (30%)

Proyecto **Medir y Mejorar**, adaptado al dominio asignado:

| Criterio | Puntos |
|---|---|
| TODO 1 a 3: reconstrucciones, fotos y repintado | 30 |
| TODO 4: el cálculo no bloquea la interfaz | 15 |
| `RENDIMIENTO.md`: mediciones propias, en profile, con dispositivo y método | 30 |
| Conclusión: qué cambio valió la pena y cuál no, con números | 10 |
| `flutter analyze` sin errores y `flutter test` en verde | 15 |

### Criterios transversales

- ✅ Implementación coherente con el dominio asignado
- ✅ Sin copia de implementaciones de otros aprendices
- ✅ `flutter analyze` sin errores y `flutter test` pasando (verificable con Docker)
- ✅ El aprendiz explica y demuestra lo que entrega
- ✅ El aprendiz repite una de sus mediciones frente al instructor

## Escala de Calificación

| Rango | Nivel |
|---|---|
| 90-100% | Sobresaliente |
| 80-89% | Notable |
| 70-79% | Aprobado |
| < 70% | No aprobado (requiere recuperación) |

## Formato de Entrega

- Repositorio del estudiante, carpeta `week-17/` con la misma estructura de `3-proyecto/starter/`
- Commit final con mensaje `feat(week-17): complete performance project`
- Fecha límite: fin de la semana 17, antes de iniciar la semana 18
