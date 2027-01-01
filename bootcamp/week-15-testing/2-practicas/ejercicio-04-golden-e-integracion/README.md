# Ejercicio 04 — Golden e Integración

> Verifica píxeles con un golden test y recorre la app completa en un dispositivo con `integration_test`.

## 🎯 Objetivos

- Comparar un `CustomPaint` contra una imagen de referencia con `matchesGoldenFile`
- Generar el golden a propósito y comprobar que detecta un cambio visual
- Escribir un recorrido completo y correrlo en un emulador

## 📋 Requisitos

- Teorías 05 y 06 de esta semana completadas
- Docker para el golden; emulador o simulador para el recorrido

## 🚀 Cómo ejecutar

```bash
cd starter
flutter create . --platforms=android,ios   # solo la primera vez: genera android/ e ios/
flutter pub get
flutter run
```

> `lib/main.dart` ya está completo: una lista de tareas con un anillo de progreso. Tu trabajo está en `test/` y en
> `integration_test/`.

---

## Paso 1: el golden test

```dart
await expectLater(find.byType(ProgressRing), matchesGoldenFile('goldens/progress_ring_75.png'));
```

**Abre `starter/test/progress_ring_golden_test.dart`** y descomenta los dos bloques `PASO 1`.

## Paso 2: generar la referencia y romperla a propósito

Desde la raíz del bootcamp, siempre en Docker para que todos comparen contra el mismo render:

```bash
practica=bootcamp/week-15-testing/2-practicas/ejercicio-04-golden-e-integracion/starter
docker compose run --rm -w /app/$practica flutter flutter test                    # falla: no hay referencia
docker compose run --rm -w /app/$practica flutter flutter test --update-goldens   # la crea
docker compose run --rm -w /app/$practica flutter flutter test                    # pasa
```

Abre `test/goldens/progress_ring_75.png` y confirma que es lo que esperabas: un golden de un dibujo equivocado da por
bueno el error. Después cambia `strokeWidth` de 12 a 8 en `lib/main.dart` y corre `flutter test` otra vez.

✅ **Verifica**: el test falla y deja en `test/failures/` la imagen con la diferencia. Devuelve el 12 y vuelve a pasar.

---

## Paso 3: el recorrido completo

```dart
app.main();
await tester.pumpAndSettle();
await tester.tap(find.text('Comprar pan'));
```

**Abre `starter/integration_test/app_test.dart`** y descomenta los dos bloques `PASO 3`. Con un emulador abierto:

```bash
flutter test integration_test/app_test.dart
```

✅ **Verifica**: la app se abre en el emulador, marca sola las dos tareas y el test termina en verde. Si tienes varios
dispositivos, elige uno con `-d` y el identificador que muestra `flutter devices`.

## ✅ Resultado final

Un golden que detecta cambios en el dibujo y un recorrido que prueba la app como la usa una persona.
