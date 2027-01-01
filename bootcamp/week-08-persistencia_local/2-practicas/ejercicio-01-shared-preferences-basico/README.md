# Ejercicio 01 — SharedPreferences Básico

> Persistirás un contador simple con `SharedPreferences`, descomentando código paso a paso, para
> comprobar que sobrevive a un reinicio completo de la app.

## 🎯 Objetivos

- Cargar `SharedPreferences` antes de `runApp()` con `main()` async
- Leer un valor guardado al iniciar la app
- Escribir un valor cada vez que cambia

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

## Paso 1: main() async + SharedPreferences.getInstance()

```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  runApp(MyApp(prefs: prefs));
}
```

**Abre `starter/lib/main.dart`** y resuelve el `PASO 1`, dentro de `main()`: descomenta las tres líneas y borra
la marcada con `Quita esta línea`. `MyApp` y `HomeScreen` ya reciben `prefs` en su constructor.

> 🧪 `flutter test` comprueba la práctica: falla hasta que completes todos los pasos.

---

## Paso 2: leer el valor guardado al iniciar

```dart
class _HomeScreenState extends State<HomeScreen> {
  late int _counter = widget.prefs.getInt('counter') ?? 0;

  // ...
}
```

**Resuelve el `PASO 2`**: descomenta la nueva `_counter` y borra la anterior, marcada con `Quita esta línea`.
`late` hace falta porque `widget` no existe todavía cuando se crean los campos.

✅ **Verifica**: la primera vez que corres la app, el contador arranca en `0` (no hay nada
guardado todavía).

---

## Paso 3: escribir el valor en cada cambio

```dart
void _increment() {
  setState(() => _counter++);
  widget.prefs.setInt('counter', _counter);
}
```

**Descomenta el `PASO 3`**, dentro de `_increment()`, que ya está conectado al `FloatingActionButton`.

✅ **Verifica**: presiona el botón varias veces, luego haz un **hot restart** (no hot reload —
`Shift+R` en la terminal, o el botón de restart en tu IDE). El contador debe mantener el valor
en vez de volver a `0`, porque hot restart reinicia el estado de Dart pero no borra el
almacenamiento persistente del dispositivo.

---

## ✅ Resultado final

Un contador que persiste entre reinicios completos de la app usando `SharedPreferences` — la
base que extenderás en el ejercicio 02 con Hive para datos más estructurados.
