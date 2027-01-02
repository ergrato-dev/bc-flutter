# Ejercicio 03 — Internacionalización

> La misma pantalla en español y en inglés: textos, plurales, fechas y precios.

## 🎯 Objetivos

- Conectar `AppLocalizations` con `MaterialApp`
- Reemplazar textos fijos por claves de un `.arb`
- Dejar que `gen-l10n` resuelva plurales, fechas y moneda

## 📋 Requisitos

- Teoría 05 de esta semana completada

## 🚀 Cómo ejecutar

```bash
cd starter
flutter create . --platforms=android,ios   # solo la primera vez: genera android/ e ios/
flutter pub get   # genera también lib/l10n/app_localizations.dart
flutter run
```

> Las traducciones ya están en `starter/lib/l10n/app_es.arb` y `app_en.arb`. Léelas antes de empezar.

---

## Paso 1: conectar las traducciones

```dart
// Ejemplo explicativo (no el código del ejercicio):
MaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
)
```

**Abre `starter/lib/main.dart`** y descomenta los dos bloques `PASO 1`: el `import` y los idiomas.

## Paso 2: textos fijos

```dart
// Ejemplo explicativo (no el código del ejercicio):
final l10n = AppLocalizations.of(context);
Text(l10n.welcome)
```

**Quita las líneas marcadas y descomenta las de `PASO 2`.** Cambia el idioma del teléfono y vuelve a la app: no hace falta
reiniciarla.

## Paso 3: plurales

**Quita la línea marcada y descomenta la de `PASO 3`.** Agrega uno y luego dos productos: cambia la frase, no solo el número.

## Paso 4: fechas y precios

**Quita las líneas marcadas y descomenta las de `PASO 4`.** El formato está en el `.arb` (`yMMMMd` y `currency`), no en el
código.

✅ **Verifica**: `flutter test` debe terminar con `All tests passed!`.

## Ahora tú

Agrega la clave `emptyHint` a los dos `.arb`, corre `flutter gen-l10n` y muéstrala cuando el pedido esté vacío. Borra después
la clave de `app_en.arb` y mira qué texto aparece en inglés.

## ✅ Resultado final

Una pantalla que no contiene ningún texto escrito en el código y que funciona en dos idiomas.
