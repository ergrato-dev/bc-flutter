/// Ejercicio 02 — Validadores Compuestos y Tipos de Campo
/// Qué: agregar dropdown, checkbox, validación compuesta y autovalidateMode
/// a un FormBuilder ya wireado (ejercicio 01).
/// Para qué: es el nivel de formulario que construirás en el proyecto de
/// esta semana, con varios tipos de campo y reglas combinadas.
library;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

void main() {
  debugPrint('--- Ejercicio 02: Validadores Compuestos y Tipos de Campo ---');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ejercicio 02',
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
  final _formKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 02')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: FormBuilder(
          key: _formKey,
          // PASO 3: valida cada campo después de que el usuario lo toca
          // Descomenta la siguiente línea:
          // autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            children: [
              FormBuilderTextField(
                name: 'name',
                decoration: const InputDecoration(labelText: 'Nombre'),
                validator: FormBuilderValidators.required(errorText: 'El nombre es obligatorio'),
              ),
              // PASO 1: FormBuilderDropdown
              // Descomenta las siguientes líneas:
              // const SizedBox(height: 12),
              // FormBuilderDropdown<String>(
              //   name: 'category',
              //   decoration: const InputDecoration(labelText: 'Categoría'),
              //   validator: FormBuilderValidators.required(errorText: 'Selecciona una categoría'),
              //   items: const [
              //     DropdownMenuItem(value: 'a', child: Text('Categoría A')),
              //     DropdownMenuItem(value: 'b', child: Text('Categoría B')),
              //     DropdownMenuItem(value: 'c', child: Text('Categoría C')),
              //   ],
              // ),
              // PASO 2: validación compuesta y FormBuilderCheckbox
              // Descomenta las siguientes líneas:
              // const SizedBox(height: 12),
              // FormBuilderTextField(
              //   name: 'price',
              //   decoration: const InputDecoration(labelText: 'Precio'),
              //   keyboardType: const TextInputType.numberWithOptions(decimal: true),
              //   validator: FormBuilderValidators.compose([
              //     FormBuilderValidators.required(errorText: 'El precio es obligatorio'),
              //     FormBuilderValidators.numeric(errorText: 'Debe ser un número'),
              //     FormBuilderValidators.min(0, errorText: 'No puede ser negativo'),
              //   ]),
              // ),
              // const SizedBox(height: 12),
              // FormBuilderCheckbox(
              //   name: 'inStock',
              //   title: const Text('Disponible en inventario'),
              //   initialValue: true,
              // ),
              const SizedBox(height: 24),
              Row(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.saveAndValidate()) {
                        final values = _formKey.currentState!.value;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('$values')),
                        );
                      }
                    },
                    child: const Text('Enviar'),
                  ),
                  // PASO 3: botón para limpiar el formulario
                  // Descomenta las siguientes líneas:
                  // const SizedBox(width: 12),
                  // OutlinedButton(
                  //   onPressed: () => _formKey.currentState?.reset(),
                  //   child: const Text('Limpiar'),
                  // ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
