/// Ejercicio 01 — Widget Tree, MaterialApp y Scaffold
/// Qué: practicar MaterialApp/Scaffold, StatelessWidget y StatefulWidget.
/// Para qué: es la estructura mínima de cualquier pantalla Flutter que
/// construirás el resto del bootcamp.
/// Impacto: sin esto, ninguna pantalla de las semanas siguientes tiene base.
library;

import 'package:material_ui/material_ui.dart';

void main() {
  debugPrint('--- Ejercicio 01: Widget Tree y Scaffold ---');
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

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ============================================
      // PASO 1: barra superior y contenido del Scaffold
      // ============================================
      // Descomenta la siguiente línea:
      // appBar: AppBar(title: const Text('Ejercicio 01')),
      body: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Descomenta la siguiente línea (también es del PASO 1):
            // Text('Hola, Flutter'),
            // PASO 2: usa tu StatelessWidget (descomenta antes la clase Greeting)
            // Greeting(name: 'Ada'),
            // PASO 3: usa tu StatefulWidget (descomenta antes la clase TapCounter)
            // TapCounter(),
          ],
        ),
      ),
    );
  }
}

// ============================================
// PASO 2: un StatelessWidget propio
// ============================================
// Descomenta las siguientes líneas y cambia 'Ada' por tu nombre en HomeScreen:
// class Greeting extends StatelessWidget {
//   const Greeting({super.key, required this.name});
//   final String name;
//
//   @override
//   Widget build(BuildContext context) => Text('Bienvenido, $name');
// }

// ============================================
// PASO 3: un StatefulWidget con contador
// ============================================
// Descomenta las siguientes líneas:
// class TapCounter extends StatefulWidget {
//   const TapCounter({super.key});
//
//   @override
//   State<TapCounter> createState() => _TapCounterState();
// }
//
// class _TapCounterState extends State<TapCounter> {
//   int _taps = 0;
//
//   void _increment() => setState(() => _taps++);
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Text('Toques: $_taps'),
//         ElevatedButton(onPressed: _increment, child: const Text('Tocar')),
//       ],
//     );
//   }
// }
