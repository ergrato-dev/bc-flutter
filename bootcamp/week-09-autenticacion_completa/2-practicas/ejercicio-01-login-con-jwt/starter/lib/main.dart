/// Ejercicio 01 — Login con JWT
/// Qué: hacer POST de login contra una API JWT real y mostrar el token o el
/// error traducido.
/// Para qué: es el mismo AuthRepository.login() que completarás en el
/// proyecto de esta semana, aquí sin la capa de Riverpod para enfocarse en
/// el request en sí.
library;

import 'package:material_ui/material_ui.dart';
// PASO 1: importa FormBuilder y los validadores
// Descomenta las siguientes líneas:
// import 'package:flutter_form_builder/flutter_form_builder.dart';
// import 'package:form_builder_validators/form_builder_validators.dart';
// PASO 2: importa Dio
// Descomenta la siguiente línea:
// import 'package:dio/dio.dart';

void main() {
  debugPrint('--- Ejercicio 01: Login con JWT ---');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ejercicio 01',
      theme: ThemeData(colorSchemeSeed: const Color(0xFF0175C2)),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // PASO 1: la clave da acceso al estado del formulario
  // Descomenta la siguiente línea:
  // final _formKey = GlobalKey<FormBuilderState>();
  // PASO 3: resultado del login
  // Descomenta la siguiente línea:
  // String _result = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 01')),
      // PASO 1: formulario con usuario y contraseña
      body: const Placeholder(), // Quita esta línea en el PASO 1
      // Descomenta las siguientes líneas; deja comentado el bloque del PASO 3:
      // body: Padding(
      //   padding: const EdgeInsets.all(16),
      //   child: FormBuilder(
      //     key: _formKey,
      //     child: Column(
      //       children: [
      //         FormBuilderTextField(
      //           name: 'username',
      //           decoration: const InputDecoration(labelText: 'Usuario'),
      //           validator: FormBuilderValidators.required(errorText: 'El usuario es obligatorio'),
      //         ),
      //         FormBuilderTextField(
      //           name: 'password',
      //           decoration: const InputDecoration(labelText: 'Contraseña'),
      //           obscureText: true,
      //           validator: FormBuilderValidators.required(errorText: 'La contraseña es obligatoria'),
      //         ),
      // PASO 3: envía el formulario y muestra el resultado
      //         const SizedBox(height: 24),
      //         ElevatedButton(
      //           onPressed: () async {
      //             if (!_formKey.currentState!.saveAndValidate()) return;
      //             final values = _formKey.currentState!.value;
      //             String result;
      //             try {
      //               final token = await login(values['username'] as String, values['password'] as String);
      //               result = 'Token recibido (${token.length} caracteres)';
      //             } catch (e) {
      //               result = '$e';
      //             }
      //             if (mounted) setState(() => _result = result);
      //           },
      //           child: const Text('Iniciar sesión'),
      //         ),
      //         const SizedBox(height: 16),
      //         Text(_result),
      // PASO 1 (final): cierra el formulario
      //       ],
      //     ),
      //   ),
      // ),
    );
  }
}

// ============================================
// PASO 2: POST de login con Dio
// ============================================
// Descomenta las siguientes líneas:
// Future<String> login(String username, String password) async {
//   try {
//     final response = await Dio().post<Map<String, dynamic>>(
//       'https://dummyjson.com/auth/login',
//       data: {'username': username, 'password': password},
//     );
//     return response.data!['accessToken'] as String;
//   } on DioException catch (e) {
//     if (e.response?.statusCode == 400) {
//       throw Exception('Usuario o contraseña incorrectos');
//     }
//     throw Exception('No se pudo iniciar sesión');
//   }
// }
