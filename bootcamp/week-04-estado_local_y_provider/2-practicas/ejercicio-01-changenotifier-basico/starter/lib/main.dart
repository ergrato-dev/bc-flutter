/// Ejercicio 01 — ChangeNotifier Básico
/// Qué: practicar ChangeNotifier, ChangeNotifierProvider y Consumer.
/// Para qué: es la unidad mínima de estado compartido que usarás en el
/// proyecto de esta semana y en el resto del bootcamp (Riverpod y Bloc
/// reutilizan el mismo modelo mental).
library;

import 'package:material_ui/material_ui.dart';
// PASO 2: descomenta también este import
// import 'package:provider/provider.dart';

void main() {
  debugPrint('--- Ejercicio 01: ChangeNotifier Básico ---');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final app = MaterialApp(
      title: 'Ejercicio 01',
      theme: ThemeData(colorSchemeSeed: const Color(0xFF0175C2)),
      home: const HomeScreen(),
    );

    // PASO 2: expón el estado a toda la app
    return app; // Quita esta línea en el PASO 2
    // Descomenta lo siguiente:
    // return ChangeNotifierProvider(create: (context) => CounterNotifier(), child: app);
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 01')),
      // PASO 3: muestra el contador
      body: const Placeholder(), // Quita esta línea en el PASO 3
      // Descomenta la siguiente línea:
      // body: const Center(child: CounterView()),
    );
  }
}

// ============================================
// PASO 1: El ChangeNotifier
// ============================================
// Descomenta las siguientes líneas:
// class CounterNotifier extends ChangeNotifier {
//   int _count = 0;
//   int get count => _count;
//
//   void increment() {
//     _count++;
//     notifyListeners();
//   }
// }

// ============================================
// PASO 3: Consumer para mostrar y modificar el contador
// ============================================
// Descomenta las siguientes líneas y el `body:` de HomeScreen:
// class CounterView extends StatelessWidget {
//   const CounterView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<CounterNotifier>(
//       builder: (context, notifier, child) {
//         return Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text('${notifier.count}', style: const TextStyle(fontSize: 32)),
//             ElevatedButton(onPressed: notifier.increment, child: const Text('Sumar')),
//           ],
//         );
//       },
//     );
//   }
// }
