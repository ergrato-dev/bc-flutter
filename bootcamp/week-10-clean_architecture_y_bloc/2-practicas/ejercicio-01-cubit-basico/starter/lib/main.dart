/// Ejercicio 01 — Cubit Básico
/// Qué: un contador con `Cubit<int>` — emit(), BlocProvider, BlocBuilder y
/// BlocListener.
/// Para qué: es el mismo ciclo que usarás con ItemsCubit, AuthCubit y
/// CreateItemCubit en el proyecto de esta semana.
library;

import 'package:material_ui/material_ui.dart';
// PASO 1: importa flutter_bloc
// Descomenta la siguiente línea:
// import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  debugPrint('--- Ejercicio 01: Cubit Básico ---');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ejercicio 01',
      theme: ThemeData(colorSchemeSeed: const Color(0xFF0175C2)),
      // PASO 2: provee la pantalla desde arriba; HomeScreen queda por debajo y puede usarlo
      home: const HomeScreen(), // Quita esta línea en el PASO 2
      // Descomenta las siguientes líneas:
      // home: BlocProvider(
      //   create: (context) => CounterCubit(),
      //   child: const HomeScreen(),
      // ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // PASO 2: reconstruye el texto en cada estado nuevo
    return const Placeholder(); // Quita esta línea en el PASO 2
    // Descomenta las siguientes líneas:
    // return Scaffold(
    //   appBar: AppBar(title: const Text('Ejercicio 01')),
    //   body:
    // PASO 3: efecto secundario al llegar a 5
    //   BlocListener<CounterCubit, int>(
    //     listener: (context, count) {
    //       if (count == 5) {
    //         ScaffoldMessenger.of(context).showSnackBar(
    //           const SnackBar(content: Text('¡Llegaste a 5!')),
    //         );
    //       }
    //     },
    //     child:
    // PASO 2 (sigue): el contador
    //   Center(
    //     child: BlocBuilder<CounterCubit, int>(
    //       builder: (context, count) => Text('$count', style: Theme.of(context).textTheme.displayMedium),
    //     ),
    //   ),
    // PASO 3 (final): cierra BlocListener
    //   ),
    // PASO 2 (final): los botones
    //   floatingActionButton: Row(
    //     mainAxisAlignment: MainAxisAlignment.end,
    //     mainAxisSize: MainAxisSize.min,
    //     children: [
    //       FloatingActionButton(
    //         heroTag: 'decrement',
    //         onPressed: () => context.read<CounterCubit>().decrement(),
    //         child: const Icon(Icons.remove),
    //       ),
    //       const SizedBox(width: 12),
    //       FloatingActionButton(
    //         heroTag: 'increment',
    //         onPressed: () => context.read<CounterCubit>().increment(),
    //         child: const Icon(Icons.add),
    //       ),
    //     ],
    //   ),
    // );
  }
}

// ============================================
// PASO 1: CounterCubit
// ============================================
// Descomenta las siguientes líneas:
// class CounterCubit extends Cubit<int> {
//   CounterCubit() : super(0);
//
//   void increment() => emit(state + 1);
//   void decrement() => emit(state - 1);
// }
