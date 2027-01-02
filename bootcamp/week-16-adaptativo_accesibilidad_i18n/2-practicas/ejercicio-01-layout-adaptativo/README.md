# Ejercicio 01 — Layout Adaptativo

> Un catálogo que cambia de navegación, de columnas y de estructura según el ancho de la ventana.

## 🎯 Objetivos

- Clasificar la ventana por su ancho
- Alternar entre `NavigationBar` y `NavigationRail`
- Mostrar lista y detalle a la vez cuando hay espacio

## 📋 Requisitos

- Teorías 01 y 02 de esta semana completadas

## 🚀 Cómo ejecutar

```bash
cd starter
flutter create . --platforms=android,ios   # solo la primera vez: genera android/ e ios/
flutter pub get
flutter run
```

> Para ver los cambios sin tableta, gira el emulador o usa uno plegable. También sirven los tests: `flutter test` pinta la
> pantalla en tres tamaños.

---

## Paso 1: clasificar el ancho

```dart
// Ejemplo explicativo (no el código del ejercicio):
final width = MediaQuery.sizeOf(context).width;
final isWide = width >= 600;
```

**Abre `starter/lib/main.dart`** y descomenta la sección `PASO 1`. Ve a la pestaña «Ventana»: muestra la clase actual.

## Paso 2: navegación lateral

```dart
// Ejemplo explicativo (no el código del ejercicio):
Row(children: [NavigationRail(/* ... */), Expanded(child: body)])
```

**Descomenta la sección `PASO 2`.** Quita `Expanded` un momento y lee el error: por eso es obligatorio.

## Paso 3: tantas columnas como quepan

```dart
// Ejemplo explicativo (no el código del ejercicio):
SliverGridDelegateWithMaxCrossAxisExtent(maxCrossAxisExtent: 360)
```

**Borra la línea que termina en «Quita esta línea» y descomenta el `delegate` nuevo.** No hay ningún `if`: la cuadrícula
calcula las columnas.

## Paso 4: lista y detalle a la vez

```dart
// Ejemplo explicativo (no el código del ejercicio):
LayoutBuilder(
  builder: (context, constraints) =>
      constraints.maxWidth >= 720 ? const TwoPanes() : const OnePane(),
)
```

**Descomenta la sección `PASO 4`.** Elige un producto y gira el aparato: la selección se conserva porque `_selected` vive
por encima de la decisión.

✅ **Verifica**: `flutter test` debe terminar con `All tests passed!`.

## ✅ Resultado final

La misma app con barra inferior en un teléfono, navegación lateral en una ventana media, y lista con detalle en una
tableta.
