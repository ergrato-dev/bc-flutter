import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../repositories/profile_repository.dart';
import 'auth_dio_provider.dart';

part 'profile_provider.g.dart';

// ============================================
// PROVIDERS: profileRepository y firstName
// Nombre del usuario con sesión, para la pestaña "Acerca de".
// ============================================
//
// NOTA PARA EL APRENDIZ:
// Este archivo ya está completo — no necesitas modificarlo.
@riverpod
ProfileRepository profileRepository(Ref ref) => DioProfileRepository(ref.watch(sessionDioProvider));

@riverpod
Future<String> firstName(Ref ref) => ref.watch(profileRepositoryProvider).fetchFirstName();
