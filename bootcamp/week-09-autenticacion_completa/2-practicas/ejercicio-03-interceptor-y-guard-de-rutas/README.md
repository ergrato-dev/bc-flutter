# Ejercicio 03 — Interceptor y Guard de Rutas

> Combinarás un interceptor de Dio (agrega un header a cada request) con un guard de rutas de
> go_router reactivo a Riverpod — el mismo mecanismo del proyecto de esta semana, sin backend de
> login real. Es el ejercicio más largo de la semana.

## 🎯 Objetivos

- Agregar un header con `InterceptorsWrapper.onRequest`, solo para el servidor que emitió el token
- Convertir `appRouter` de constante a `@riverpod GoRouter appRouter(Ref ref)`
- Redirigir a `/login` cuando no hay sesión, y de vuelta a `/` cuando sí la hay

## 📋 Requisitos

- Ejercicios 01 y 02 completados
- Conexión a internet (usa `httpbin.org` y `postman-echo.com`, que devuelven los headers recibidos)

## 🚀 Cómo ejecutar

```bash
cd starter
flutter create . --platforms=android,ios   # solo la primera vez: genera android/ e ios/
flutter pub get
dart run build_runner build
flutter run
```

---

## Paso 1: AuthNotifier + pantallas + dioProvider base

```dart
@riverpod
class AuthNotifier extends _$AuthNotifier {
  @override
  bool build() => false;

  void login() => state = true;
  void logout() => state = false;
}

@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final dio = Dio(BaseOptions(baseUrl: 'https://httpbin.org'));
  return dio;
}
```

**Abre `starter/lib/main.dart`** y resuelve lo marcado como `PASO 1`: los `import` con
`part 'main.g.dart';`, el `onPressed` de cada pantalla (borra la línea marcada con `Quita esta línea`) y los
providers del final del archivo. Regenera con build_runner.

> 💡 Esta semana no repite el login real de los ejercicios 01-02 — `AuthNotifier` aquí es un
> `bool` simple (`login()`/`logout()`) para enfocarse en el interceptor y el guard de rutas, que
> son el tema nuevo de este ejercicio.

---

## Paso 2: interceptor que agrega el header

```dart
@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final dio = Dio(BaseOptions(baseUrl: 'https://httpbin.org'));
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) {
        if (ref.read(authProvider) && options.uri.host == 'httpbin.org') {
          options.headers['Authorization'] = 'Bearer demo-token';
        }
        handler.next(options);
      },
    ),
  );
  return dio;
}
```

**Resuelve los tres bloques `PASO 2`**: la variable `_headersResult`, el cuerpo de `_checkHeaders()` y el
interceptor dentro de `dioProvider`. Regenera con
build_runner.

`httpbin.org/headers` responde con un JSON que incluye exactamente los headers que recibió — es
la forma de **verificar** que el interceptor funcionó, sin necesitar un backend propio que
valide el token. El botón pide lo mismo a `postman-echo.com`, un servidor de otro dueño.

> ⚠️ **El token solo viaja al servidor que lo emitió.** Un token es una credencial: quien lo recibe puede usarlo.
> Sin la comprobación de `options.uri.host`, el interceptor lo enviaría también a `postman-echo.com`, porque Dio
> acepta una URL completa aunque tenga `baseUrl`.

---

## Paso 3: appRouterProvider con redirect

```dart
@riverpod
GoRouter appRouter(Ref ref) {
  final isLoggedIn = ref.watch(authProvider);
  return GoRouter(
    initialLocation: isLoggedIn ? '/' : '/login',
    redirect: (context, state) {
      final loggingIn = state.uri.toString() == '/login';
      if (!isLoggedIn && !loggingIn) return '/login';
      if (isLoggedIn && loggingIn) return '/';
      return null;
    },
    routes: [
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
    ],
  );
}
```

**Resuelve los tres bloques `PASO 3`**: el `import` de go_router, el `return` de `AppView` (borra la línea marcada con
`Quita esta línea`) y `appRouterProvider`. Regenera con build_runner.

✅ **Verifica**: la app arranca en `LoginScreen` (sin sesión). Presiona "Iniciar sesión" — debe
navegar solo a `HomeScreen` (sin que tú llames `context.go()` a mano: el `redirect` reactivo lo
hizo). En `HomeScreen`, presiona "Ver headers enviados" — la respuesta de `httpbin.org` debe
incluir `Authorization: Bearer demo-token` y la de `postman-echo.com`, no. Presiona "Cerrar sesión" — debe volver solo a
`LoginScreen`.

---

## ✅ Resultado final

Un interceptor que agrega un header a cada request, y un guard de rutas que reacciona a
Riverpod reconstruyendo el `GoRouter` — exactamente los dos mecanismos que conectarás con login
real y `flutter_secure_storage` en el proyecto de esta semana.
