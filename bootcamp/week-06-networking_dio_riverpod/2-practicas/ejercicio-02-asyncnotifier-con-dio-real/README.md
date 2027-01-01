# Ejercicio 02 — AsyncNotifier con Dio Real

> Combinarás Dio (ejercicio 01) con `AsyncNotifier` (semana 5) para cargar datos reales de una
> API, y traducirás `DioException` a un mensaje entendible, descomentando código paso a paso.

## 🎯 Objetivos

- Exponer una instancia de Dio como provider `keepAlive`
- Declarar un `AsyncNotifier` cuyo `build()` hace un GET real
- Capturar `DioException` y lanzar un mensaje de error propio

## 📋 Requisitos

- Ejercicio 01 completado
- Semana 5 completada (`AsyncNotifier`, `.when()`)

## 🚀 Cómo ejecutar

```bash
cd starter
flutter create . --platforms=android,ios   # solo la primera vez: genera android/ e ios/
flutter pub get
dart run build_runner build
flutter run
```

> ⚠️ **Cada vez que descomentes un paso**, vuelve a correr `dart run build_runner build` antes
> de `flutter run`.

---

## Paso 1: dioProvider

```dart
@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  return Dio(BaseOptions(baseUrl: 'https://jsonplaceholder.typicode.com'))
    ..interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
}
```

**Abre `starter/lib/main.dart`** y resuelve las dos partes del `PASO 1`: los `import` con
`part 'main.g.dart';`, arriba del archivo, y `dioProvider`. Regenera con build_runner.

> 💡 `@Riverpod(keepAlive: true)` — a diferencia de `@riverpod` a secas — evita que Riverpod
> destruya la instancia de Dio cuando ninguna pantalla la está observando.

---

## Paso 2: PostsNotifier con GET real

```dart
Future<List<String>> fetchTitles(Dio dio) async {
  final response = await dio.get<List<dynamic>>('/posts');
  return [for (final json in response.data!) json['title'] as String];
}

@riverpod
class PostsNotifier extends _$PostsNotifier {
  @override
  Future<List<String>> build() async {
    final dio = ref.watch(dioProvider);
    return fetchTitles(dio);
  }
}
```

**Resuelve las dos partes del `PASO 2`**: las declaraciones del final del archivo (deja comentado el bloque
del `PASO 3`) y el `body` de `HomeScreen`, donde además borras la línea marcada con `Quita esta línea`.
Regenera con build_runner.

✅ **Verifica**: la app muestra un spinner y luego una lista de ~100 títulos reales de
`jsonplaceholder.typicode.com/posts`.

---

## Paso 3: Traducir DioException

```dart
Future<List<String>> build() async {
  final dio = ref.watch(dioProvider);
  try {
    return await fetchTitles(dio);
  } on DioException catch (e) {
    if (e.type == DioExceptionType.connectionError) {
      throw Exception('Sin conexión a internet');
    }
    throw Exception('No se pudo cargar la información');
  }
}
```

El `await` dentro del `try` es necesario: sin él, el error saldría después de dejar el bloque y el `catch`
no lo vería.

**Borra la línea marcada con `Quita esta línea en el PASO 3`** y descomenta el bloque `try`/`catch`.
Regenera con build_runner.

✅ **Verifica**: activa el modo avión y reinicia la app (hot restart) — el mensaje de error debe
ser "Sin conexión a internet", no el texto crudo de `DioException`.

---

## ✅ Resultado final

Un `AsyncNotifier` que carga datos reales vía Dio, maneja los 3 estados con `.when()`, y
traduce errores de red a mensajes entendibles — el mismo patrón que usarás en el proyecto de
esta semana con un repository de por medio.
