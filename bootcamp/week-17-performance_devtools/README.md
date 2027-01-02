# Semana 17 — Performance y DevTools

> **Fase 3 — Avanzado** | Semana 17 de 21 | ⏱️ 16 horas

## 🎯 Objetivos de aprendizaje

Al finalizar esta semana, el estudiante será capaz de:

- [ ] Explicar el presupuesto de un cuadro y qué hilo se pasó de tiempo
- [ ] Medir en modo profile con DevTools y encontrar la causa de un salto
- [ ] Reducir reconstrucciones con `const`, estado local y `select`
- [ ] Construir listas perezosas, decodificar imágenes al tamaño justo y aislar repintados
- [ ] Sacar un cálculo del hilo de la interfaz con `Isolate.run`
- [ ] Presentar una mejora con números de antes y después

## 📚 Requisitos previos

- Semana 16 completada (app adaptativa, accesible y en dos idiomas)
- Flutter SDK local configurado (`flutter doctor` sin errores) + Docker
- Un teléfono real para medir: los emuladores no sirven para esto

## 🗂️ Estructura de la semana

| Carpeta | Contenido | Tiempo |
|---|---|---|
| `1-teoria/` | Material teórico | 4h |
| `2-practicas/` | Ejercicios guiados | 6h |
| `3-proyecto/` | Proyecto integrador | 6h |

## 📝 Contenidos

### Teoría

1. [Cómo se Pinta un Cuadro](1-teoria/01-como-se-pinta-un-cuadro.md)
2. [Medir con DevTools](1-teoria/02-devtools.md)
3. [Reconstrucciones](1-teoria/03-reconstrucciones.md)
4. [Listas, Imágenes y Pintura](1-teoria/04-listas-imagenes-y-pintura.md)
5. [Isolates](1-teoria/05-isolates.md)
6. [Memoria, Arranque y Tamaño](1-teoria/06-memoria-arranque-y-tamano.md)

### Prácticas

1. [Ejercicio 01 — Reconstrucciones](2-practicas/ejercicio-01-reconstrucciones/README.md)
2. [Ejercicio 02 — Listas, Imágenes y Pintura](2-practicas/ejercicio-02-listas-imagenes-y-pintura/README.md)
3. [Ejercicio 03 — Isolates](2-practicas/ejercicio-03-isolates/README.md)

### Proyecto

[Medir y Mejorar](3-proyecto/README.md) — encuentra y corrige cuatro problemas de rendimiento de tu app, con un informe de antes y después.

## ⏱️ Distribución del tiempo (16 horas)

| Actividad | Tiempo | Descripción |
|---|---|---|
| Teoría | 4h | Lectura y ejemplos |
| Prácticas | 6h | Ejercicios guiados |
| Proyecto | 6h | Implementación propia |

## 📌 Entregables

- [ ] Ejercicios completados (prácticas descomentadas y con sus tests en verde)
- [ ] Los cuatro TODO del proyecto, con `flutter test` en verde
- [ ] `RENDIMIENTO.md` con mediciones propias en modo profile, en un teléfono real
- [ ] `flutter analyze` sin errores (verificable con Docker)

## 🔗 Navegación

[← Semana 16 — Interfaz Adaptativa, Accesibilidad e i18n](../week-16-adaptativo_accesibilidad_i18n/README.md) | [Semana 18 — Seguridad Móvil y Reporte de Fallos →](../week-18-seguridad_y_reporte_de_fallos/README.md)
