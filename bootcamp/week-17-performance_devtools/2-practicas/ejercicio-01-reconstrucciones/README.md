# Ejercicio 01 — Reconstrucciones

> Una tienda donde tocar cualquier botón reconstruye toda la pantalla. Tres cambios la dejan en lo justo.

## 🎯 Objetivos

- Ver qué widgets se reconstruyen con cada toque
- Aplicar `const`, estado local y `context.select`

## 📋 Requisitos

- Teorías 01 a 03 de esta semana completadas

## 🚀 Cómo ejecutar

```bash
cd starter
flutter create . --platforms=android,ios   # solo la primera vez: genera android/ e ios/
flutter pub get
flutter run
```

> Antes de empezar, agrega `debugPrintRebuildDirtyWidgets = true;` como primera línea de `main()`, con su `import`
> (`package:flutter/widgets.dart`). Toca «Ver promoción» y mira la terminal: aparecen todas las filas. Quítala al terminar.

---

## Paso 1: una constante no se reconstruye

```dart
// Ejemplo explicativo (no el código del ejercicio):
const Divider()
```

**Abre `starter/lib/main.dart`**, quita la línea marcada y descomenta la de `PASO 1`. Toca «Ver promoción»: `ShopHeader` ya no
aparece en la terminal. Las filas, todavía sí.

## Paso 2: el estado vive donde se usa

**Quita las tres líneas marcadas** (dos están al principio de `_ShopScreenState`) y descomenta la de `PASO 2`. `PromoBanner`
guarda su propio estado: su `setState()` ya no toca la lista.

## Paso 3: escuchar solo el dato que se muestra

```dart
// Ejemplo explicativo (no el código del ejercicio):
final unread = context.select((InboxCubit inbox) => inbox.state.unreadCount);
```

**Quita la línea marcada y descomenta la de `PASO 3`.** Agrega un producto: se reconstruyen su fila y el total, nada más.

✅ **Verifica**: `flutter test` debe terminar con `All tests passed!`. Los tests cuentan reconstrucciones.

## ✅ Resultado final

La pantalla se ve igual. Con cada toque trabajan uno o dos widgets en vez de más de diez.
