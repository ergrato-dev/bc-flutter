# Ejercicio 02 — Listas, Imágenes y Pintura

> Una galería de mil fotos que construye, decodifica y repinta mucho más de lo que muestra.

## 🎯 Objetivos

- Cambiar una lista completa por una perezosa
- Decodificar una foto al tamaño en que se ve
- Aislar una animación de una gráfica costosa

## 📋 Requisitos

- Teoría 04 de esta semana completada

## 🚀 Cómo ejecutar

```bash
cd starter
flutter create . --platforms=android,ios   # solo la primera vez: genera android/ e ios/
flutter pub get
flutter run --profile
```

---

## Paso 1: construir solo lo que se ve

```dart
// Ejemplo explicativo (no el código del ejercicio):
ListView.builder(itemCount: messages.length, itemBuilder: (context, i) => MessageTile(messages[i]))
```

**Abre `starter/lib/main.dart`**, quita la línea marcada y descomenta las de `PASO 1`. Desliza hasta el final antes y después.

## Paso 2: decodificar al tamaño que se muestra

La foto mide 2400 x 1600. Calcula antes de seguir: ¿cuántos MB ocupa en memoria? ¿Y a 56 puntos en una pantalla de 3x?

**Quita la línea marcada y descomenta la de `PASO 2`.** Compara la memoria en la pestaña *Memory* de DevTools.

## Paso 3: aislar lo que se repinta

El punto azul late 60 veces por segundo, y la gráfica de al lado se repinta con él.

```dart
// Ejemplo explicativo (no el código del ejercicio):
RepaintBoundary(child: Clock())
```

**Quita la línea marcada y descomenta la de `PASO 3`.**

✅ **Verifica**: `flutter test` debe terminar con `All tests passed!`. Cada test lleva el número del paso que comprueba.

## ✅ Resultado final

La misma galería con unas pocas filas construidas en vez de mil, fotos que ocupan unas cien veces menos y una gráfica que
se pinta una sola vez.
