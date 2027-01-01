/// Ejercicio 01 — FormBuilder Básico
/// Qué: practicar el wiring mínimo de FormBuilder — GlobalKey, campos de
/// texto, un validador simple por campo, y lectura de valores al enviar.
/// Para qué: es la base de todo formulario del resto del bootcamp —
/// AsyncNotifier de semana 5-6 se combina con esto recién en el ejercicio 03.
library;

import 'package:material_ui/material_ui.dart';
// PASO 1: importa FormBuilder
// Descomenta la siguiente línea:
// import 'package:flutter_form_builder/flutter_form_builder.dart';
// PASO 2: importa los validadores
// Descomenta la siguiente línea:
// import 'package:form_builder_validators/form_builder_validators.dart';

void main() {
  debugPrint('--- Ejercicio 01: FormBuilder Básico ---');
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 01')),
      // PASO 1: FormBuilder con un campo de texto
      body: const Placeholder(), // Quita esta línea en el PASO 1
      // Descomenta las siguientes líneas; deja comentados los bloques de los pasos 2 y 3:
      // body: Padding(
      //   padding: const EdgeInsets.all(16),
      //   child: FormBuilder(
      //     key: _formKey,
      //     child: Column(
      //       children: [
      //         FormBuilderTextField(
      //           name: 'name',
      //           decoration: const InputDecoration(labelText: 'Nombre'),
      // PASO 2: valida el nombre y agrega el campo de correo
      //           validator: FormBuilderValidators.required(errorText: 'El nombre es obligatorio'),
      //         ),
      //         const SizedBox(height: 12),
      //         FormBuilderTextField(
      //           name: 'email',
      //           decoration: const InputDecoration(labelText: 'Correo'),
      //           keyboardType: TextInputType.emailAddress,
      //           validator: FormBuilderValidators.email(errorText: 'Formato de correo inválido'),
      // PASO 1 (sigue): cierra el campo de texto
      //         ),
      // PASO 3: lee los valores con saveAndValidate()
      //         const SizedBox(height: 24),
      //         ElevatedButton(
      //           onPressed: () {
      //             if (_formKey.currentState!.saveAndValidate()) {
      //               final values = _formKey.currentState!.value;
      //               ScaffoldMessenger.of(context).showSnackBar(
      //                 SnackBar(content: Text('${values['name']} — ${values['email']}')),
      //               );
      //             }
      //           },
      //           child: const Text('Enviar'),
      //         ),
      // PASO 1 (final): cierra el formulario
      //       ],
      //     ),
      //   ),
      // ),
    );
  }
}
