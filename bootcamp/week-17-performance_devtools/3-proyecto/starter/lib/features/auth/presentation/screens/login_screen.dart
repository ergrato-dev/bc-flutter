import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

import '../../../../l10n/app_localizations.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';

// ============================================
// SCREEN: LoginScreen
// Formulario de login — mismo patrón de semana 9, ahora con AuthCubit en
// vez de AuthNotifier. El guard de rutas (app/app_router.dart) navega solo
// a HomeScreen cuando el login termina con éxito.
// ============================================
//
// NOTA PARA EL APRENDIZ:
// Este archivo ya está completo — no necesitas modificarlo.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.loginTitle)),
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthError) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.loginError)));
          }
        },
        builder: (context, state) {
          final isLoading = state is AuthLoading;

          return Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 480),
                child: FormBuilder(
                  key: _formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Column(
                    children: [
                      Text(l10n.loginHint, textAlign: TextAlign.center),
                      const SizedBox(height: 16),
                      FormBuilderTextField(
                        name: 'username',
                        decoration: InputDecoration(labelText: l10n.username),
                        enabled: !isLoading,
                        validator: FormBuilderValidators.required(errorText: l10n.usernameRequired),
                      ),
                      const SizedBox(height: 12),
                      FormBuilderTextField(
                        name: 'password',
                        decoration: InputDecoration(labelText: l10n.password),
                        obscureText: true,
                        enabled: !isLoading,
                        validator: FormBuilderValidators.required(errorText: l10n.passwordRequired),
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: isLoading
                            ? null
                            : () {
                                if (_formKey.currentState!.saveAndValidate()) {
                                  final values = _formKey.currentState!.value;
                                  context.read<AuthCubit>().login(
                                    values['username'] as String,
                                    values['password'] as String,
                                  );
                                }
                              },
                        child: isLoading
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                            : Text(l10n.loginTitle),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
