# Ejercicio 01 — Cubit Básico

> Construirás un contador con `Cubit<int>`, descomentando código paso a paso, para practicar el
> ciclo completo: emit(), BlocProvider y BlocBuilder.

## 🎯 Objetivos

- Escribir un `Cubit<int>` con métodos que llaman `emit()`
- Proveerlo con `BlocProvider` y consumirlo con `BlocBuilder`
- Disparar un efecto secundario con `BlocListener` sin reconstruir la UI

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

## Paso 1: CounterCubit

```dart
class CounterCubit extends Cubit<int> {
  CounterCubit() : super(0);

  void increment() => emit(state + 1);
  void decrement() => emit(state - 1);
}
```

**Abre `starter/lib/main.dart`** y descomenta los dos bloques `PASO 1`: el `import` y la clase.

El ejercicio trae un test que comprueba el resultado. Falla hasta que termines los tres pasos:

```bash
flutter test
```

> 💡 `state` dentro de un Cubit siempre es el valor actual — `emit(state + 1)` calcula el
> siguiente estado a partir del actual, igual que `state = state + 1` en un `Notifier` de
> Riverpod.

---

## Paso 2: BlocProvider + BlocBuilder

```dart
// En MyApp:
home: BlocProvider(
  create: (context) => CounterCubit(),
  child: const HomeScreen(),
),
```

```dart
// En HomeScreen.build():
Scaffold(
  body: Center(
    child: BlocBuilder<CounterCubit, int>(
      builder: (context, count) => Text('$count'),
    ),
  ),
  floatingActionButton: Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      FloatingActionButton(
        onPressed: () => context.read<CounterCubit>().decrement(),
        child: const Icon(Icons.remove),
      ),
      const SizedBox(width: 12),
      FloatingActionButton(
        onPressed: () => context.read<CounterCubit>().increment(),
        child: const Icon(Icons.add),
      ),
    ],
  ),
)
```

> ⚠️ **`BlocProvider` va por encima de `HomeScreen`, no dentro de su `build()`.** `context.read()` busca hacia arriba
> desde el widget dueño de ese `context`. Si `HomeScreen` creara el provider en su propio `build()`, los botones
> lanzarían `ProviderNotFoundException` al tocarlos.

**Resuelve los bloques `PASO 2`**: en `MyApp` y en `HomeScreen.build()` borra la línea marcada con
`Quita esta línea` y descomenta el código. Deja comentados los dos bloques del `PASO 3`, que van en medio.

✅ **Verifica**: los botones +/- deben cambiar el número en pantalla.

---

## Paso 3: BlocListener — efecto secundario sin reconstruir

```dart
BlocListener<CounterCubit, int>(
  listener: (context, count) {
    if (count == 5) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('¡Llegaste a 5!')),
      );
    }
  },
  child: Center(/* el mismo del PASO 2 */),
)
```

**Descomenta los dos bloques `PASO 3`**: abren y cierran un `BlocListener` alrededor del `Center`, dentro del `body`.

✅ **Verifica**: al llegar a 5 (presionando "+" cinco veces), debe aparecer un `SnackBar` — una
sola vez, no en cada rebuild.

---

## ✅ Resultado final

Un Cubit completo: estado, `emit()`, `BlocBuilder` para reconstruir la UI y `BlocListener` para
efectos secundarios — la base que usarás en el proyecto de esta semana con `ItemsCubit`,
`AuthCubit` y `CreateItemCubit`.
