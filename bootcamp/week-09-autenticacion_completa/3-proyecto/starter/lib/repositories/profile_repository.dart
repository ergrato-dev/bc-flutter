import 'package:dio/dio.dart';

// ============================================
// REPOSITORY: ProfileRepository
// Datos del usuario con sesión. Recibe sessionDio: `/auth/me` exige el token.
// ============================================
//
// NOTA PARA EL APRENDIZ:
// Este archivo ya está completo — no necesitas modificarlo.
abstract class ProfileRepository {
  Future<String> fetchFirstName();
}

class DioProfileRepository implements ProfileRepository {
  DioProfileRepository(this._dio);

  final Dio _dio;

  @override
  Future<String> fetchFirstName() async {
    try {
      final response = await _dio.get<Map<String, dynamic>>('/auth/me');
      return response.data!['firstName'] as String? ?? '';
    } on DioException {
      throw Exception('No se pudo cargar tu perfil');
    }
  }
}
