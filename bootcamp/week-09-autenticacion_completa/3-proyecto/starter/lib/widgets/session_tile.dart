import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../providers/profile_provider.dart';

// ============================================
// WIDGET: SessionTile
// Muestra quién inició sesión. El nombre llega de `/auth/me`, que responde
// solo si AuthInterceptor envía el token: hasta que lo completes, verás el error.
// ============================================
//
// NOTA PARA EL APRENDIZ:
// Este archivo ya está completo — no necesitas modificarlo.
class SessionTile extends ConsumerWidget {
  const SessionTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name = ref.watch(firstNameProvider);
    return ListTile(
      leading: const Icon(Icons.person),
      title: name.when(
        loading: () => const Text('Cargando tu perfil…'),
        error: (error, stackTrace) => Text('$error'),
        data: (name) => Text('Sesión de $name'),
      ),
    );
  }
}
