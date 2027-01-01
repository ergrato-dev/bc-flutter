# Ejercicio 01 — AnimationController Básico

> Animarás el logo de Flutter creciendo y encogiendo al presionar un botón, usando un
> `AnimationController` con `SingleTickerProviderStateMixin`, descomentando código paso a paso.

## 🎯 Objetivos

- Agregar `SingleTickerProviderStateMixin` y crear un `AnimationController` con `vsync: this`
- Derivar un `Tween<double>` con `CurvedAnimation` del controller
- Usar `ScaleTransition` y alternar `forward()`/`reverse()` según `isCompleted`

## 📋 Requisitos

- SDK de Flutter local configurado con emulador/simulador corriendo

## 🚀 Cómo ejecutar

```bash
cd starter
flutter create . --platforms=android,ios   # solo la primera vez: genera android/ e ios/
flutter pub get
flutter run
```

---

## Paso 1: el controller y su dispose

```dart
class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    duration: const Duration(milliseconds: 300),
    vsync: this,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // ...
}
```

**Abre `starter/lib/main.dart`** y resuelve los dos bloques `PASO 1`: cambia la línea de la clase por la que
lleva el mixin y descomenta el campo `_controller` y el método `dispose()`.

---

## Paso 2: Tween con curva

```dart
late final Animation<double> _scale = Tween<double>(begin: 1.0, end: 1.4).animate(
  CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
);
```

**Descomenta la sección `PASO 2`**.

---

## Paso 3: ScaleTransition + toggle forward/reverse

```dart
GestureDetector(
  onTap: () {
    if (_controller.isCompleted) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
  },
  child: ScaleTransition(scale: _scale, child: const FlutterLogo(size: 120)),
)
```

**Resuelve la sección `PASO 3`**: borra las líneas marcadas con `Quita esta línea` y descomenta las que las
reemplazan. El ejercicio trae un test: córrelo con `flutter test`.

✅ **Verifica**: cada toque alterna entre crecer (`forward`) y volver al tamaño original
(`reverse`) — sin necesitar dos animaciones ni `setState` manual para el tamaño, el
`AnimationController` mismo recuerda en qué punto está (`isCompleted`).

---

## ✅ Resultado final

Un logo que crece/encoge con control explícito del progreso — la base de la animación de "pop" de
favorito que agregarás al `ItemCard` del proyecto de esta semana.
