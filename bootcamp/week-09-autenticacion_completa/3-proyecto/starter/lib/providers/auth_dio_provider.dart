import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../services/auth_interceptor.dart';
import 'auth_provider.dart';
import 'secure_storage_provider.dart';

part 'auth_dio_provider.g.dart';

// ============================================
// PROVIDERS: authDio y sessionDio
// Las dos instancias de Dio para el servicio de autenticación, con un baseUrl
// distinto al de tus datos de dominio (dioProvider). Ver teorías 02 y 04.
// ============================================
//
// NOTA PARA EL APRENDIZ:
// Este archivo ya está completo — no necesitas modificarlo.
BaseOptions _options() => BaseOptions(
  baseUrl: 'https://dummyjson.com',
  connectTimeout: const Duration(seconds: 10),
  receiveTimeout: const Duration(seconds: 10),
);

/// Sin interceptor: para iniciar sesión y renovarla, que no llevan token de acceso.
@Riverpod(keepAlive: true)
Dio authDio(Ref ref) => Dio(_options());

/// Con [AuthInterceptor]: para los endpoints que exigen sesión, como `/auth/me`.
@Riverpod(keepAlive: true)
Dio sessionDio(Ref ref) {
  return Dio(_options())
    ..interceptors.add(
      AuthInterceptor(
        host: 'dummyjson.com',
        readToken: () => ref.read(secureStorageProvider).read(key: authTokenKey),
        refreshSession: () => ref.read(authProvider.notifier).refreshSession(),
        // El reintento sale por authDio, sin interceptor: un segundo 401 no puede iniciar un bucle.
        retry: (request) => ref.read(authDioProvider).fetch<dynamic>(request),
      ),
    );
}
