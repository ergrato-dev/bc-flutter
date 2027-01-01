/// Ejercicio 03 — Platform Channel: Nivel de Batería
/// Qué: practicar el lado Dart de un platform channel — invokeMethod y el
/// manejo de PlatformException/MissingPluginException.
/// Para qué: el lado nativo (android/.../MainActivity.kt) ya está completo
/// y es la referencia exacta del patrón de la teoría 04 — este ejercicio
/// solo requiere código Dart, no Kotlin.
library;

// PASO 1: importa MethodChannel y sus excepciones
// Descomenta la siguiente línea:
// import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

// PASO 1: declarar el MethodChannel, con el mismo nombre que usa MainActivity.kt
// Descomenta la siguiente línea:
// const _batteryChannel = MethodChannel('com.bcflutter.week13/battery');

void main() {
  debugPrint('--- Ejercicio 03: Platform Channel Nivel de Batería ---');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ejercicio 03',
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
  String _status = 'sin consultar';

  // PASO 2: invocar el método nativo
  // Descomenta las siguientes líneas:
  // Future<String> _readBatteryLevel() async {
  //   try {
  //     final level = await _batteryChannel.invokeMethod<int>('getBatteryLevel');
  //     return 'Batería: $level%';
  //   } on PlatformException catch (e) {
  //     return 'Error nativo: ${e.code}';
  //   } on MissingPluginException {
  //     return 'Canal sin handler — revisa el nombre del canal';
  //   }
  // }
  //
  // Future<void> _getBatteryLevel() async {
  //   final status = await _readBatteryLevel();
  //   if (!mounted) return;
  //   setState(() => _status = status);
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 03')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_status, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 24),
            ElevatedButton(
              // PASO 2: conecta el botón
              onPressed: () => setState(() => _status = 'sin conectar'), // Quita esta línea en el PASO 2
              // Descomenta la siguiente línea:
              // onPressed: _getBatteryLevel,
              child: const Text('Obtener nivel de batería'),
            ),
          ],
        ),
      ),
    );
  }
}
