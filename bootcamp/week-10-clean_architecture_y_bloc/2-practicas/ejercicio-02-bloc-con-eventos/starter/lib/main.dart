/// Ejercicio 02 — Bloc con Eventos
/// Qué: el mismo contador del ejercicio 01, ahora con `Bloc<Event, State>` en
/// vez de `Cubit<int>` — eventos, `on<Event>()`, bloc.add().
/// Para qué: comparar Cubit vs Bloc con el mismo ejemplo, para decidir con
/// criterio propio cuándo usar cada uno (ver teoría 04).
library;

// PASO 1: importa Equatable
// Descomenta la siguiente línea:
// import 'package:equatable/equatable.dart';
import 'package:material_ui/material_ui.dart';
// PASO 2: importa flutter_bloc
// Descomenta la siguiente línea:
// import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  debugPrint('--- Ejercicio 02: Bloc con Eventos ---');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ejercicio 02',
      theme: ThemeData(colorSchemeSeed: const Color(0xFF0175C2)),
      // PASO 3: provee la pantalla desde arriba; HomeScreen queda por debajo y puede usarlo
      home: const HomeScreen(), // Quita esta línea en el PASO 3
      // Descomenta las siguientes líneas:
      // home: BlocProvider(
      //   create: (context) => CounterBloc(),
      //   child: const HomeScreen(),
      // ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // PASO 3: muestra el estado y dispara eventos con add()
    return const Placeholder(); // Quita esta línea en el PASO 3
    // Descomenta las siguientes líneas:
    // return Scaffold(
    //   appBar: AppBar(title: const Text('Ejercicio 02')),
    //   body: Center(
    //     child: BlocBuilder<CounterBloc, int>(
    //       builder: (context, count) => Text('$count', style: Theme.of(context).textTheme.displayMedium),
    //     ),
    //   ),
    //   floatingActionButton: Row(
    //     mainAxisAlignment: MainAxisAlignment.end,
    //     mainAxisSize: MainAxisSize.min,
    //     children: [
    //       FloatingActionButton(
    //         heroTag: 'decrement',
    //         onPressed: () => context.read<CounterBloc>().add(const CounterDecremented()),
    //         child: const Icon(Icons.remove),
    //       ),
    //       const SizedBox(width: 12),
    //       FloatingActionButton(
    //         heroTag: 'increment',
    //         onPressed: () => context.read<CounterBloc>().add(const CounterIncremented()),
    //         child: const Icon(Icons.add),
    //       ),
    //     ],
    //   ),
    // );
  }
}

// ============================================
// PASO 1: eventos
// ============================================
// Descomenta las siguientes líneas:
// sealed class CounterEvent extends Equatable {
//   const CounterEvent();
//   @override
//   List<Object?> get props => [];
// }
//
// class CounterIncremented extends CounterEvent {
//   const CounterIncremented();
// }
//
// class CounterDecremented extends CounterEvent {
//   const CounterDecremented();
// }

// ============================================
// PASO 2: CounterBloc con on<Event>()
// ============================================
// Descomenta las siguientes líneas:
// class CounterBloc extends Bloc<CounterEvent, int> {
//   CounterBloc() : super(0) {
//     on<CounterIncremented>((event, emit) => emit(state + 1));
//     on<CounterDecremented>((event, emit) => emit(state - 1));
//   }
// }
