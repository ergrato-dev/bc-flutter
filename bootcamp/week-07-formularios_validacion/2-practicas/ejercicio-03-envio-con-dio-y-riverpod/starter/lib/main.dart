/// Ejercicio 03 — Envío con Dio y Riverpod
/// Qué: modelar el envío de un formulario como una acción de Riverpod
/// (`AsyncNotifier<void>` disparado por un método), con loading/éxito/error.
/// Para qué: es el patrón exacto del proyecto de esta semana — crear un
/// elemento de tu dominio con feedback visual completo.
library;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
// PASO 1: importa Dio y activa la generación de código (main.g.dart)
// Descomenta las siguientes líneas:
// import 'dart:async';
// import 'package:dio/dio.dart';
// import 'package:riverpod_annotation/riverpod_annotation.dart';

// part 'main.g.dart';

void main() {
  debugPrint('--- Ejercicio 03: Envío con Dio y Riverpod ---');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      child: MaterialApp(
        title: 'Ejercicio 03',
        theme: ThemeData(colorSchemeSeed: const Color(0xFF0175C2)),
        home: const HomeScreen(),
      ),
    );
  }
}

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final _formKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context) {
    // PASO 3: observa el envío y reacciona a su resultado
    // Descomenta las siguientes líneas:
    // final submitState = ref.watch(createProvider);
    // final isLoading = submitState.isLoading;
    //
    // ref.listen(createProvider, (previous, next) {
    //   if (next.hasError && !next.isLoading) {
    //     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${next.error}')));
    //   }
    //   if (previous?.isLoading == true && !next.isLoading && !next.hasError) {
    //     ScaffoldMessenger.of(context).showSnackBar(
    //       const SnackBar(content: Text('Enviado con éxito')),
    //     );
    //     _formKey.currentState?.reset();
    //   }
    // });

    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 03')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: FormBuilder(
          key: _formKey,
          child: Column(
            children: [
              FormBuilderTextField(
                name: 'title',
                decoration: const InputDecoration(labelText: 'Título'),
                validator: FormBuilderValidators.required(errorText: 'El título es obligatorio'),
                // PASO 3: bloquea el campo durante el envío
                // Descomenta la siguiente línea:
                // enabled: !isLoading,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                // PASO 3: el botón envía, y muestra el progreso mientras tanto
                onPressed: null, // Quita esta línea en el PASO 3
                child: const Text('Enviar'), // Quita esta línea en el PASO 3
                // Descomenta las siguientes líneas:
                // onPressed: isLoading
                //     ? null
                //     : () {
                //         if (_formKey.currentState!.saveAndValidate()) {
                //           final values = _formKey.currentState!.value;
                //           ref.read(createProvider.notifier).create(values['title'] as String);
                //         }
                //       },
                // child: isLoading
                //     ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                //     : const Text('Enviar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================
// PASO 1: dioProvider y CreateNotifier en reposo
// ============================================
/// build() no es `async`: el provider arranca en reposo (AsyncData), no cargando.
// Descomenta las siguientes líneas, deja comentado el bloque del PASO 2, y corre build_runner:
// @Riverpod(keepAlive: true)
// Dio dio(Ref ref) {
//   return Dio(BaseOptions(baseUrl: 'https://jsonplaceholder.typicode.com'));
// }
//
// @riverpod
// class CreateNotifier extends _$CreateNotifier {
//   @override
//   FutureOr<void> build() {}
// PASO 2: create() con AsyncValue.guard()
//
//   Future<void> create(String title) async {
//     state = const AsyncLoading();
//     state = await AsyncValue.guard(() async {
//       try {
//         await ref.read(dioProvider).post<void>('/posts', data: {'title': title});
//       } on DioException catch (e) {
//         throw Exception(
//           e.type == DioExceptionType.connectionError
//               ? 'Sin conexión a internet'
//               : 'No se pudo enviar el formulario',
//         );
//       }
//     });
//   }
// PASO 1 (final): cierra la clase
// }
