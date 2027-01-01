/// Ejercicio 03 — MultiProvider
/// Qué: combinar dos ChangeNotifier independientes con MultiProvider.
/// Para qué: el proyecto de esta semana y la mayoría de apps reales
/// necesitan más de un notifier expuesto al mismo tiempo.
library;

import 'package:material_ui/material_ui.dart';
// PASO 3: descomenta también este import
// import 'package:provider/provider.dart';

void main() {
  debugPrint('--- Ejercicio 03: MultiProvider ---');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final app = MaterialApp(
      title: 'Ejercicio 03',
      theme: ThemeData(colorSchemeSeed: const Color(0xFF0175C2)),
      home: const HomeScreen(),
    );

    // PASO 3: expón el estado a toda la app
    return app; // Quita esta línea en el PASO 3
    // Descomenta lo siguiente:
    // return MultiProvider(
    //   providers: [
    //     ChangeNotifierProvider(create: (context) => ThemeNotifier()),
    //     ChangeNotifierProvider(create: (context) => CounterNotifier()),
    //   ],
    //   child: app,
    // );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 03')),
      // PASO 3: consume los dos notifiers
      body: const Placeholder(), // Quita esta línea en el PASO 3
      // Descomenta la siguiente línea:
      // body: const Center(child: HomeContent()),
    );
  }
}

// ============================================
// PASO 1: ThemeNotifier
// ============================================
// Descomenta las siguientes líneas:
// class ThemeNotifier extends ChangeNotifier {
//   bool _isDark = false;
//   bool get isDark => _isDark;
//
//   void toggle() {
//     _isDark = !_isDark;
//     notifyListeners();
//   }
// }

// ============================================
// PASO 2: CounterNotifier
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
// PASO 3: MultiProvider + consumo de ambos
// ============================================
// Descomenta las siguientes líneas:
// class HomeContent extends StatelessWidget {
//   const HomeContent({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final theme = context.watch<ThemeNotifier>();
//     final counter = context.watch<CounterNotifier>();
//     return Container(
//       color: theme.isDark ? Colors.black87 : Colors.white,
//       padding: const EdgeInsets.all(24),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Text(
//             'Contador: ${counter.count}',
//             style: TextStyle(color: theme.isDark ? Colors.white : Colors.black),
//           ),
//           ElevatedButton(
//             onPressed: () => context.read<CounterNotifier>().increment(),
//             child: const Text('Sumar'),
//           ),
//           ElevatedButton(
//             onPressed: () => context.read<ThemeNotifier>().toggle(),
//             child: const Text('Cambiar tema'),
//           ),
//         ],
//       ),
//     );
//   }
// }
