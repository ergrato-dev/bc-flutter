# Interceptor de Autenticación con Dio

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Cómo agregar el token a cada petición con un `Interceptor` de Dio
- Por qué el token solo puede viajar al servidor que lo emitió
- Cómo renovar la sesión ante un `401`, y cuándo cerrarla

## 📋 Conceptos Clave

### 1. onRequest — agregar el token

Ya conoces `LogInterceptor` y los interceptores propios desde semana 6. Este lee el token guardado y lo pone en el
header antes de que salga la petición:

```dart
@override
Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    if (options.uri.host == host) {
      final token = await readToken();
      if (token != null) options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
}
```

El token se lee en **cada** petición, no al crear el `Dio`: esa instancia vive durante toda la app
(`keepAlive: true`), y un token copiado al crearla quedaría congelado tras un login, un logout o una renovación.

### 2. El token solo va al servidor que lo emitió

Un token es una credencial: quien lo recibe puede usarlo para actuar en nombre del usuario. Por eso el interceptor
compara `options.uri.host` antes de agregarlo.

Este proyecto habla con dos servidores de dueños distintos:

| Servidor | Qué pide la app | ¿Lleva token? |
|---|---|---|
| `dummyjson.com` | Login y perfil (`/auth/me`) | Sí: es quien lo emitió |
| `jsonplaceholder.typicode.com` | Elementos de tu dominio | **No**: entregarle el token sería filtrarlo |

Hay dos barreras. La primera es usar un `Dio` por servidor: `dioProvider` ni siquiera lleva el interceptor. La
segunda es la comprobación del host, que hace falta porque Dio acepta una URL completa aunque tenga `baseUrl`:
`dio.get('https://otro-servidor.com/foto.png')` pasaría igual por el interceptor.

### 3. Dos Dio para el mismo servidor

| Provider | Interceptor | Para qué |
|---|---|---|
| `authDioProvider` | No | `/auth/login` y `/auth/refresh`, que no llevan token de acceso |
| `sessionDioProvider` | Sí | Lo que exige sesión, como `/auth/me` |

Si la renovación pasara por el mismo interceptor que la dispara, un `401` al renovar pediría otra renovación, y así sin
fin.

### 4. onError — renovar la sesión ante un 401

`401` significa "no sé quién eres": el token venció o no es válido. No es un fallo de red, y casi siempre se resuelve
sin molestar al usuario, con el `refreshToken`:

```dart
@override
Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    final request = err.requestOptions;
    if (err.response?.statusCode == 401 && request.uri.host == host) {
      try {
        final token = await refreshSession();
        if (token != null) {
          request.headers['Authorization'] = 'Bearer $token';
          return handler.resolve(await retry(request));
        }
      } catch (_) {
        // Sin red o con otro 401: quien hizo la petición recibe el error original.
      }
    }
    handler.next(err);
}
```

- `handler.resolve(response)` convierte el error en éxito: quien hizo la petición no se entera de la renovación.
- `handler.next(err)` deja seguir el error.
- Se repite **una sola vez**, con `retry`, que usa el `Dio` sin interceptor.
- La clase extiende `QueuedInterceptor`, no `Interceptor`: si varias peticiones reciben `401` a la vez, las atiende de
  una en una y no renueva en paralelo.

### 5. Cuándo cerrar la sesión

`AuthNotifier.refreshSession()` distingue dos casos:

- **El servidor rechaza el `refreshToken`** (`SessionExpiredException`): la sesión terminó. Llama a `logout()` y el guard
  de rutas (teoría 05) lleva a login.
- **No hay red**: no se sabe si la sesión sigue viva. Se conserva y la petición falla como cualquier otra. Cerrar la
  sesión aquí expulsaría al usuario cada vez que entra en un ascensor.

> 💡 Para verlo en la app, pide un token de un minuto: agrega `'expiresInMins': '1'` al cuerpo de `/auth/login`, espera
> ese tiempo y abre la pestaña "Acerca de". El nombre aparece igual: el interceptor renovó la sesión.

## ✅ Checklist de Verificación

- [ ] Sé agregar un header a cada petición con `onRequest`
- [ ] Sé por qué el interceptor comprueba el host antes de enviar el token
- [ ] Sé por qué la renovación usa un `Dio` sin interceptor
- [ ] Sé la diferencia entre `handler.next()` y `handler.resolve()`
- [ ] Sé cuándo un `401` termina en renovación y cuándo en cierre de sesión

## 📚 Próximo paso

[Guards de Rutas con go_router →](05-guards-de-rutas-con-go-router.md)
