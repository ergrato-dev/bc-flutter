# Reconstrucciones

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Qué cuesta un `build()` y cuándo importa
- Tres formas de reducir lo que se reconstruye
- La diferencia entre `watch`, `read` y `select`

## 📋 Conceptos Clave

### 1. Reconstruir no es malo

`build()` crea objetos pequeños y Flutter reutiliza lo que no cambió. Está pensado para llamarse a menudo. El problema es
reconstruir **mucho**, **muchas veces por segundo**, o hacer **trabajo caro** dentro de `build()`.

### 2. Una constante se salta

```dart
// Se reconstruye cada vez que lo hace su padre.
ShopHeader()

// Es el mismo objeto siempre: Flutter compara, ve que no cambió y no entra.
const ShopHeader()
```

### 3. El estado vive donde se usa

`setState()` reconstruye el widget dueño del estado y todo lo que cuelga de él. Si ese dueño es la pantalla completa,
desplegar un banner reconstruye la lista.

```dart
// ❌ El banner guarda su estado en la pantalla.
class _ShopScreenState extends State<ShopScreen> {
  bool _expanded = false;
}

// ✅ El banner es dueño de su estado: solo se reconstruye él.
class _PromoBannerState extends State<PromoBanner> {
  bool _expanded = false;
}
```

### 4. Escuchar solo lo que se muestra

![Qué se reconstruye al marcar un favorito](../0-assets/02-alcance-de-la-reconstruccion.svg)

```dart
// ❌ Cada tarjeta escucha todo el conjunto: cambia uno y se reconstruyen todas.
final isFavorite = context.watch<FavoritesCubit>().isFavorite(item.id);

// ✅ Cada tarjeta escucha un bool: solo se reconstruye si cambia el suyo.
final isFavorite = context.select((FavoritesCubit cubit) => cubit.isFavorite(item.id));
```

| | Se reconstruye cuando… | Dónde |
|---|---|---|
| `context.watch<C>()` | cambia cualquier parte del estado | `build()` |
| `context.select((C c) => …)` | cambia el valor que devuelves | `build()` |
| `context.read<C>()` | nunca | `onPressed` y otros eventos |
| `BlocBuilder` con `buildWhen` | tú lo decides | Un trozo del árbol |

En Riverpod es la misma idea: `ref.watch(provider.select((state) => state.total))`.

`select` compara con `==`. Si devuelves una lista nueva en cada llamada, siempre será distinta y no habrás ganado nada.

### 5. Métodos que devuelven widgets

```dart
Widget _buildHeader() => const Text('Ofertas'); // se ejecuta con cada build() de la pantalla
```

Un método es parte del `build()` que lo llama. Un widget propio tiene su `Element` y puede saltarse. Si el trozo es grande o
se repite, conviértelo en una clase.

### 6. Trabajo caro dentro de `build()`

Ordenar mil elementos, leer un archivo o crear un `Future` en `build()` se repite con cada reconstrucción. Calcúlalo una vez,
en el `Cubit` o en `initState()`, y guarda el resultado.

## ⚠️ Errores Comunes

- **Poner `const` esperando un cambio visible**: ayuda, pero un solo `watch` mal puesto pesa más que cien `const`.
- **`select` en todas partes**: si el widget muestra todo el estado, `watch` es lo correcto.
- **`context.watch` dentro de `onPressed`**: lanza un error. Ahí va `read`.

## 📚 Recursos Adicionales

- [Flutter docs — Buenas prácticas de rendimiento](https://docs.flutter.dev/perf/best-practices)
- [flutter_bloc — pub.dev](https://pub.dev/packages/flutter_bloc)

## ✅ Checklist de Verificación

- [ ] Sé decir qué se reconstruye al tocar cada botón de mi pantalla
- [ ] Puedo justificar cada `watch` de mi app
- [ ] No hay cálculos caros dentro de ningún `build()`
