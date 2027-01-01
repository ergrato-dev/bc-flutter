/// Ejercicio 01 — SharedPreferences Básico
/// Qué: practicar el ciclo completo de SharedPreferences — cargarlo antes de
/// runApp(), leer un valor al iniciar, escribirlo en cada cambio.
/// Para qué: es el mismo mecanismo que usarás para persistir favoritos en
/// el proyecto de esta semana.
library;

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  debugPrint('--- Ejercicio 01: SharedPreferences Básico ---');
  // PASO 1: carga SharedPreferences antes de runApp()
  runApp(const Placeholder()); // Quita esta línea en el PASO 1
  // Descomenta las siguientes líneas:
  // WidgetsFlutterBinding.ensureInitialized();
  // final prefs = await SharedPreferences.getInstance();
  // runApp(MyApp(prefs: prefs));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.prefs});

  final SharedPreferences prefs;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ejercicio 01',
      theme: ThemeData(colorSchemeSeed: const Color(0xFF0175C2)),
      home: HomeScreen(prefs: prefs),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.prefs});

  final SharedPreferences prefs;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // PASO 2: lee el valor guardado al iniciar
  int _counter = 0; // Quita esta línea en el PASO 2
  // Descomenta la siguiente línea:
  // late int _counter = widget.prefs.getInt('counter') ?? 0;

  void _increment() {
    setState(() => _counter++);
    // PASO 3: guarda el valor en cada cambio
    // Descomenta la siguiente línea:
    // widget.prefs.setInt('counter', _counter);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 01')),
      body: Center(
        child: Text('$_counter', style: Theme.of(context).textTheme.displayMedium),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _increment,
        child: const Icon(Icons.add),
      ),
    );
  }
}
