# Ejercicio 01 — Widget Tree, MaterialApp y Scaffold

> Construirás tu primera pantalla Flutter real, descomentando código paso a paso.

## 🎯 Objetivos

- Levantar una app con `MaterialApp` y `Scaffold`
- Diferenciar `StatelessWidget` de `StatefulWidget` en código real
- Usar `setState` para reaccionar a un toque

## 📋 Requisitos

- SDK de Flutter local configurado (`flutter doctor` sin errores) con emulador/simulador
  corriendo — necesitas **verlo** en pantalla, no solo compilarlo

## 🚀 Cómo ejecutar

```bash
cd starter
flutter create . --platforms=android,ios   # solo la primera vez: genera android/ e ios/
flutter pub get
flutter run
```

---

## Paso 1: MaterialApp + Scaffold

```dart
MaterialApp(
  home: Scaffold(
    appBar: AppBar(title: const Text('Ejercicio 01')),
    body: const Center(child: Text('Hola, Flutter')),
  ),
)
```

**Abre `starter/lib/main.dart`** y descomenta las dos líneas del `PASO 1`, ambas dentro de `HomeScreen`.

✅ **Verifica**: la app debe mostrar una barra superior con el título y el texto centrado.

---

## Paso 2: Un widget StatelessWidget propio

```dart
class Greeting extends StatelessWidget {
  const Greeting({super.key, required this.name});
  final String name;

  @override
  Widget build(BuildContext context) => Text('Bienvenido, $name');
}
```

**Descomenta el `PASO 2`**: primero la clase `Greeting` y después su uso dentro del `body`. Cambia
`'Ada'` por tu nombre.

✅ **Verifica**: debajo del primer texto aparece "Bienvenido, [tu nombre]".

---

## Paso 3: Un StatefulWidget con contador

```dart
class TapCounter extends StatefulWidget {
  const TapCounter({super.key});
  @override
  State<TapCounter> createState() => _TapCounterState();
}
```

**Descomenta el `PASO 3`**: primero las dos clases y después su uso en el `body`.

✅ **Verifica**: al tocar el botón, el número en pantalla aumenta — sin recargar la app.

---

## ✅ Resultado final

La pantalla debe mostrar un `AppBar`, un saludo con tu nombre, y un contador que aumenta al
tocar un botón, todo dentro de un único `Scaffold`.
