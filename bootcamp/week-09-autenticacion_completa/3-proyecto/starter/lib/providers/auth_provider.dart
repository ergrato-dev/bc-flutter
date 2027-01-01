import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../repositories/auth_repository.dart';
import 'auth_repository_provider.dart';
import 'secure_storage_provider.dart';
// Descomenta estos imports cuando completes logout():
// import 'items_cache_box_provider.dart';
// import 'shared_preferences_provider.dart';

part 'auth_provider.g.dart';

// ============================================
// PROVIDER: AuthNotifier
// Estado de sesión: `AsyncData(null)` = sin sesión, `AsyncData(token)` =
// autenticado. build() intenta un auto-login leyendo el token guardado.
// ============================================
//
// NOTA PARA EL APRENDIZ:
// Tu trabajo esta semana es completar los dos TODOs: guardar los tokens, y
// limpiar todo lo persistido (tokens + cache de semana 8) al hacer logout —
// ver teoría 03 y 06.
@riverpod
class AuthNotifier extends _$AuthNotifier {
  @override
  Future<String?> build() async {
    final storage = ref.watch(secureStorageProvider);
    return storage.read(key: authTokenKey);
  }

  Future<void> login(String username, String password) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final tokens = await ref.read(authRepositoryProvider).login(username, password);
      await _save(tokens);
      return tokens.access;
    });
  }

  /// La llama AuthInterceptor cuando el servidor responde 401. Devuelve el token nuevo, o `null` si la
  /// sesión terminó. Ya está completo.
  Future<String?> refreshSession() async {
    final refreshToken = await ref.read(secureStorageProvider).read(key: refreshTokenKey);
    try {
      if (refreshToken == null) throw const SessionExpiredException();
      final tokens = await ref.read(authRepositoryProvider).refresh(refreshToken);
      await _save(tokens);
      return tokens.access;
    } on SessionExpiredException {
      await logout();
      return null;
    }
  }

  Future<void> logout() async {
    // TODO: borra los dos tokens de flutter_secure_storage, y limpia el cache de
    // semana 8 (favoritos + items) — un segundo usuario en el mismo
    // dispositivo no debe ver los datos de la sesión anterior:
    // final storage = ref.read(secureStorageProvider);
    // await storage.delete(key: authTokenKey);
    // await storage.delete(key: refreshTokenKey);
    // await ref.read(sharedPreferencesProvider).clear();
    // await ref.read(itemsCacheBoxProvider).clear();
    state = const AsyncData(null);
  }

  Future<void> _save(AuthTokens tokens) async {
    // TODO: guarda los dos tokens en flutter_secure_storage:
    // final storage = ref.read(secureStorageProvider);
    // await storage.write(key: authTokenKey, value: tokens.access);
    // await storage.write(key: refreshTokenKey, value: tokens.refresh);
  }
}
