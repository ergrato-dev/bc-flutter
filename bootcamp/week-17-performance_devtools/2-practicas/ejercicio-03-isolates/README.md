# Ejercicio 03 — Isolates

> Un informe que congela la app mientras se calcula, aunque la función sea `async`.

## 🎯 Objetivos

- Ver un bloqueo del hilo de la interfaz en DevTools
- Sacar el cálculo con `Isolate.run`
- Manejar un resultado que llega cuando la pantalla ya no existe

## 📋 Requisitos

- Teorías 02 y 05 de esta semana completadas

## 🚀 Cómo ejecutar

```bash
cd starter
flutter create . --platforms=android,ios   # solo la primera vez: genera android/ e ios/
flutter pub get
flutter run --profile
```

> Toca «Calcular informe» y mira la rueda: se detiene. Si tu teléfono es muy rápido, sube `round < 200` a `2000`.

---

## Paso 1: ponerle nombre al cálculo

```dart
// Ejemplo explicativo (no el código del ejercicio):
Timeline.timeSync('parseInvoices', () => parseInvoices(text));
```

**Abre `starter/lib/main.dart`** y completa los dos bloques `PASO 1`: el `import` y la llamada. Abre *Performance* en DevTools,
toca el botón y busca `computeReport` dentro del cuadro rojo. Apunta cuánto dura.

## Paso 2: sacarlo del hilo de la interfaz

```dart
// Ejemplo explicativo (no el código del ejercicio):
final invoices = await Isolate.run(() => parseInvoices(text));
```

**Completa los dos bloques `PASO 2`.** La rueda ya no se detiene. El cálculo no es más rápido: lo hace otro hilo.

## Paso 3: quizá la pantalla ya no existe

**Descomenta la línea de `PASO 3`.** Sin ella, salir durante el cálculo lanza `setState() called after dispose()`.

✅ **Verifica**: `flutter test` debe terminar con `All tests passed!`.

## ✅ Resultado final

El informe tarda lo mismo, pero la pantalla responde mientras tanto y salir antes de tiempo no rompe nada.
