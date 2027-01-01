/// Ejercicio 02 — flutter_secure_storage
/// Qué: leer, escribir y borrar un valor cifrado en disco.
/// Para qué: es el mismo mecanismo que usarás para guardar el token de
/// sesión en el proyecto de esta semana.
library;

import 'package:material_ui/material_ui.dart';
// PASO 1: importa flutter_secure_storage
// Descomenta la siguiente línea:
// import 'package:flutter_secure_storage/flutter_secure_storage.dart';

void main() {
  debugPrint('--- Ejercicio 02: flutter_secure_storage ---');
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
  String? _storedValue;

  // PASO 1: lee el valor guardado al iniciar
  // Descomenta las siguientes líneas:
  // static const _storage = FlutterSecureStorage();
  // static const _key = 'demo_token';
  //
  // @override
  // void initState() {
  //   super.initState();
  //   _load();
  // }
  //
  // Future<void> _load() async {
  //   final value = await _storage.read(key: _key);
  //   if (mounted) setState(() => _storedValue = value);
  // }

  Future<void> _save() async {
    // PASO 2: guarda un valor y vuelve a leerlo
    // Descomenta las siguientes líneas:
    // await _storage.write(key: _key, value: 'token-de-ejemplo-${DateTime.now().second}');
    // await _load();
  }

  Future<void> _delete() async {
    // PASO 3: borra el valor y vuelve a leerlo
    // Descomenta las siguientes líneas:
    // await _storage.delete(key: _key);
    // await _load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 02')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_storedValue ?? '(nada guardado)'),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _save,
                  child: const Text('Guardar'),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: _delete,
                  child: const Text('Borrar'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
