/// Ejercicio 02 — Hive/hive_ce CRUD Local
/// Qué: abrir un Box, agregar/eliminar valores, y reconstruir la UI
/// automáticamente con box.listenable() — sin setState manual por cambio.
/// Para qué: el Box de este ejercicio es el mismo mecanismo que usarás para
/// cachear la lista de elementos del proyecto de esta semana.
library;

import 'package:material_ui/material_ui.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';

void main() async {
  debugPrint('--- Ejercicio 02: Hive/hive_ce CRUD Local ---');
  // PASO 1: inicia Hive y abre el Box antes de runApp()
  runApp(const Placeholder()); // Quita esta línea en el PASO 1
  // Descomenta las siguientes líneas:
  // WidgetsFlutterBinding.ensureInitialized();
  // await Hive.initFlutter();
  // final notesBox = await Hive.openBox<String>('notes');
  // runApp(MyApp(notesBox: notesBox));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.notesBox});

  final Box<String> notesBox;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ejercicio 02',
      theme: ThemeData(colorSchemeSeed: const Color(0xFF0175C2)),
      home: HomeScreen(notesBox: notesBox),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.notesBox});

  final Box<String> notesBox;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _addNote(String text) {
    if (text.trim().isEmpty) return;
    // PASO 2: guarda la nota y limpia el campo
    // Descomenta las siguientes líneas:
    // widget.notesBox.add(text.trim());
    // _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 02')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(labelText: 'Nueva nota'),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () => _addNote(_controller.text),
                ),
              ],
            ),
          ),
          // PASO 3: lista reactiva con box.listenable()
          const Expanded(child: Placeholder()), // Quita esta línea en el PASO 3
          // Descomenta las siguientes líneas:
          // Expanded(
          //   child: ValueListenableBuilder(
          //     valueListenable: widget.notesBox.listenable(),
          //     builder: (context, box, _) {
          //       return ListView.builder(
          //         itemCount: box.length,
          //         itemBuilder: (context, index) => ListTile(
          //           title: Text(box.getAt(index) ?? ''),
          //           trailing: IconButton(
          //             icon: const Icon(Icons.delete_outline),
          //             onPressed: () => box.deleteAt(index),
          //           ),
          //         ),
          //       );
          //     },
          //   ),
          // ),
        ],
      ),
    );
  }
}
