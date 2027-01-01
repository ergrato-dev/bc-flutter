import 'package:dio/dio.dart';

// ============================================
// SERVICE: AuthInterceptor
// Agrega el token a cada petición y, si el servidor responde 401, renueva la
// sesión y repite la petición una vez. Ver teoría 04.
// ============================================
//
// NOTA PARA EL APRENDIZ:
// Completa los dos TODOs. QueuedInterceptor atiende las peticiones de una en
// una: si varias reciben 401 a la vez, no se renueva la sesión en paralelo.
class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor({
    required this.host,
    required this.readToken,
    required this.refreshSession,
    required this.retry,
  });

  /// Único servidor que puede recibir el token: el que lo emitió.
  final String host;

  /// Lee el token guardado, o `null` si no hay sesión.
  final Future<String?> Function() readToken;

  /// Renueva la sesión y devuelve el token nuevo, o `null` si ya no se puede y la sesión se cerró.
  final Future<String?> Function() refreshSession;

  /// Repite una petición sin volver a pasar por este interceptor.
  final Future<Response<dynamic>> Function(RequestOptions request) retry;

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    // TODO: si `options.uri.host` es igual a `host`, lee el token con `await readToken()` y, si no es
    // null, agrégalo: options.headers['Authorization'] = 'Bearer $token';
    // A cualquier otro servidor la petición sale sin token.
    handler.next(options);
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    // TODO: si `err.response?.statusCode` es 401 y `err.requestOptions.uri.host` es igual a `host`:
    // 1. Pide un token nuevo con `await refreshSession()`.
    // 2. Si no es null, ponlo en el header de `err.requestOptions`, repite la petición con
    //    `await retry(err.requestOptions)`, entrega la respuesta con `handler.resolve(...)` y termina.
    // 3. Si algo falla en el camino (catch), deja pasar el error original.
    handler.next(err);
  }
}
