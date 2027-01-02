# Ejercicio 02 — Accesibilidad

> Una pantalla que se ve bien pero no se puede usar con lector de pantalla. Cinco arreglos, uno por problema.

## 🎯 Objetivos

- Nombrar botones de icono
- Agrupar varios iconos en un solo dato
- Corregir contraste y área táctil
- Anunciar un cambio de estado

## 📋 Requisitos

- Teorías 03 y 04 de esta semana completadas

## 🚀 Cómo ejecutar

```bash
cd starter
flutter create . --platforms=android,ios   # solo la primera vez: genera android/ e ios/
flutter pub get
flutter test
```

> Corre `flutter test` **antes** de empezar. Cada test que falla lleva el número del paso que lo arregla: lee qué dice la
> pauta que no se cumple.

---

## Paso 1: darle nombre al botón

```dart
// Ejemplo explicativo (no el código del ejercicio):
IconButton(tooltip: 'Buscar', icon: const Icon(Icons.search), onPressed: search)
```

**Abre `starter/lib/main.dart`** y descomenta la sección `PASO 1`.

## Paso 2: un solo anuncio para las estrellas

```dart
// Ejemplo explicativo (no el código del ejercicio):
Semantics(label: 'Batería: 80 %', excludeSemantics: true, child: batteryIcons)
```

**Quita la línea marcada y descomenta la de `PASO 2`.**

## Paso 3: contraste suficiente

El gris de la dirección tiene un contraste cercano a 1,8 : 1, y el mínimo es 4,5 : 1.

**Quita la línea marcada y descomenta la de `PASO 3`.** El color sale ahora del `ColorScheme`.

## Paso 4: área táctil y nombre según el estado

```dart
// Ejemplo explicativo (no el código del ejercicio):
IconButton(tooltip: playing ? 'Pausar' : 'Reproducir', icon: icon, onPressed: toggle)
```

**Quita la línea marcada y descomenta las de `PASO 4`.**

## Paso 5: anunciar el cambio

```dart
// Ejemplo explicativo (no el código del ejercicio):
Semantics(liveRegion: true, child: Text(status))
```

**Quita la línea marcada y descomenta la de `PASO 5`.**

✅ **Verifica**: `flutter test` debe terminar con `All tests passed!`. Después activa TalkBack o VoiceOver y recorre la
pantalla: compara lo que oyes con lo que dicen los tests.

## ✅ Resultado final

La pantalla se ve casi igual, pero ahora se puede usar sin verla, con letra grande y con una mano.
