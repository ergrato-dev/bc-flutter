import 'package:dio/dio.dart';

// ============================================
// REPOSITORY: AuthRepository
// Contrato + implementación con Dio — mismo patrón que ItemsRepository
// (semana 6). Ver teoría 02.
// ============================================
//
// NOTA PARA EL APRENDIZ:
// Este archivo ya está completo — no necesitas modificarlo.

/// `access` acompaña a cada petición y dura poco; `refresh` solo sirve para pedir otro par.
typedef AuthTokens = ({String access, String refresh});

/// El servidor ya no acepta el token de renovación: hay que volver a iniciar sesión.
class SessionExpiredException implements Exception {
  const SessionExpiredException();

  @override
  String toString() => 'Tu sesión expiró. Vuelve a iniciar sesión.';
}

abstract class AuthRepository {
  Future<AuthTokens> login(String username, String password);

  /// Lanza [SessionExpiredException] si el servidor rechaza [refreshToken].
  Future<AuthTokens> refresh(String refreshToken);
}

class DioAuthRepository implements AuthRepository {
  DioAuthRepository(this._dio);

  final Dio _dio;

  @override
  Future<AuthTokens> login(String username, String password) async {
    try {
      return await _requestTokens('/auth/login', {'username': username, 'password': password});
    } on DioException catch (e) {
      if (e.response?.statusCode == 400) throw Exception('Usuario o contraseña incorrectos');
      throw Exception(_messageFor(e));
    }
  }

  @override
  Future<AuthTokens> refresh(String refreshToken) async {
    try {
      return await _requestTokens('/auth/refresh', {'refreshToken': refreshToken});
    } on DioException catch (e) {
      // Sin red no se sabe si la sesión sigue viva: solo la cierra un rechazo del servidor.
      if (const [400, 401, 403].contains(e.response?.statusCode)) throw const SessionExpiredException();
      throw Exception(_messageFor(e));
    }
  }

  Future<AuthTokens> _requestTokens(String path, Map<String, String> body) async {
    final response = await _dio.post<Map<String, dynamic>>(path, data: body);
    final json = response.data!;
    return (access: json['accessToken'] as String, refresh: json['refreshToken'] as String);
  }

  String _messageFor(DioException e) {
    if (e.type == DioExceptionType.connectionError) return 'Sin conexión a internet';
    return 'No se pudo iniciar sesión';
  }
}
