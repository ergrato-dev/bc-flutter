# Ejercicio 03 — Repository con Cache Offline

> Combinarás Dio y Hive en un `AsyncNotifier`: red primero, cache local como respaldo si falla —
> el mismo patrón que usarás en el proyecto de esta semana. Es el ejercicio más largo de la
> semana.

## 🎯 Objetivos

- Guardar en un `Box` de Hive el resultado de un fetch exitoso
- Leer del `Box` como fallback cuando el fetch falla
- Verificar el comportamiento offline probando en modo avión

## 📋 Requisitos

- Ejercicios 01 y 02 completados
- Semana 6 completada (Dio, `DioException`)
- Conexión a internet (usa la API pública `jsonplaceholder.typicode.com`)

## 🚀 Cómo ejecutar

```bash
cd starter
flutter create . --platforms=android,ios   # solo la primera vez: genera android/ e ios/
flutter pub get
dart run build_runner build
flutter run
```

---

## Paso 1: dioProvider + itemsBoxProvider

```dart
@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  return Dio(BaseOptions(baseUrl: 'https://jsonplaceholder.typicode.com'));
}

@riverpod
Box<dynamic> itemsBox(Ref ref) {
  throw UnimplementedError('Debe sobreescribirse en main() — ver overrides de MyApp.');
}
```

**Abre `starter/lib/main.dart`** y resuelve los tres bloques `PASO 1`: los `import` con
`part 'main.g.dart';` (borra la línea marcada con `Quita esta línea`), el contenido de `main()` (borra la línea marcada con `Quita esta línea`) y los providers.
Regenera con build_runner.

> 💡 `itemsBoxProvider` nunca ejecuta su cuerpo real en la app — `main()` lo sobreescribe con el
> Box ya abierto antes de `runApp()`. El `throw` es solo una red de seguridad si alguien olvida
> el override (por ejemplo, en un test). Mismo patrón que `sharedPreferencesProvider` de la
> teoría de esta semana.

---

## Paso 2: QuotesNotifier — red primero, cache como respaldo

```dart
@riverpod
class QuotesNotifier extends _$QuotesNotifier {
  static const _cacheKey = 'titles';

  @override
  Future<List<String>> build() async {
    final box = ref.watch(itemsBoxProvider);
    final dio = ref.watch(dioProvider);
    try {
      final response = await dio.get<List<dynamic>>('/posts');
      final titles = [for (final json in response.data!) json['title'] as String];
      await box.put(_cacheKey, titles);
      return titles;
    } catch (_) {
      final cached = box.get(_cacheKey) as List?;
      if (cached != null) return cached.cast<String>();
      rethrow;
    }
  }
}
```

**Descomenta el `PASO 2`** (la clase `QuotesNotifier` completa). Regenera con
build_runner.

- El `catch (_)` es intencionalmente genérico — no distingue `DioException` de otros errores,
  porque la respuesta es la misma en ambos casos: intentar leer el cache.
- `rethrow` solo ocurre si **ni la red ni el cache** tienen datos — típicamente, la primera vez
  que se abre la app sin conexión.

---

## Paso 3: UI reactiva con reintento

```dart
final quotesAsync = ref.watch(quotesProvider);

quotesAsync.when(
  loading: () => const Center(child: CircularProgressIndicator()),
  error: (error, stackTrace) => Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('$error', maxLines: 4, overflow: TextOverflow.ellipsis),
        ElevatedButton(
          onPressed: () => ref.invalidate(quotesProvider),
          child: const Text('Reintentar'),
        ),
      ],
    ),
  ),
  data: (titles) => ListView.builder(
    itemCount: titles.length,
    itemBuilder: (context, index) => ListTile(title: Text(titles[index])),
  ),
);
```

**Resuelve los dos bloques `PASO 3`**, dentro de `HomeScreen`: la línea que observa `quotesProvider` y el `body`,
donde además borras la línea marcada con `Quita esta línea`.

✅ **Verifica**: corre la app con conexión — debe listar títulos. Actívale modo avión y haz un
**hot restart** — debe seguir mostrando la misma lista (ahora desde el Box). Desinstala la app
(o borra sus datos) y vuelve a abrirla en modo avión — ahí sí debe mostrar el error, porque no
hay cache todavía.

---

## ✅ Resultado final

Un `AsyncNotifier` que combina Dio y Hive con la estrategia network-first-con-fallback — el
patrón exacto de `CachedItemsRepository` que completarás en el proyecto de esta semana.
