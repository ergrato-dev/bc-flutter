/// Ejercicio 03 — ListView, TextField y Filtrado
/// Qué: practicar ListView.builder, TextField y filtrado con setState.
/// Para qué: es la mecánica exacta del proyecto de esta semana, aplicada
/// aquí a datos de ejemplo antes de aplicarla a tu dominio.
library;

import 'package:material_ui/material_ui.dart';

void main() {
  debugPrint('--- Ejercicio 03: ListView, TextField y Filtrado ---');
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
  final _searchController = TextEditingController();

  // PASO 2: el texto que escribe el usuario
  // Descomenta la siguiente línea:
  // String _query = '';

  final _allItems = const [
    'Elemento Alfa',
    'Elemento Beta',
    'Elemento Gamma',
    'Elemento Delta',
    'Elemento Épsilon',
    'Elemento Zeta',
  ];

  List<String> get visibleItems {
    // ============================================
    // PASO 3: filtrar la lista según _query
    // ============================================
    return _allItems; // Quita esta línea en el PASO 3
    // Descomenta las siguientes líneas:
    // return _allItems
    //     .where((item) => item.toLowerCase().contains(_query.toLowerCase()))
    //     .toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 03')),
      body: Column(
        children: [
          // ============================================
          // PASO 2: TextField para capturar la búsqueda
          // ============================================
          // Descomenta las siguientes líneas:
          // TextField(
          //   controller: _searchController,
          //   decoration: const InputDecoration(labelText: 'Buscar', prefixIcon: Icon(Icons.search)),
          //   onChanged: (value) => setState(() => _query = value),
          // ),

          // ============================================
          // PASO 1: ListView.builder con datos estáticos
          // ============================================
          // Descomenta las siguientes líneas:
          // Expanded(
          //   child: ListView.builder(
          //     itemCount: visibleItems.length,
          //     itemBuilder: (context, index) => ListTile(title: Text(visibleItems[index])),
          //   ),
          // ),
        ],
      ),
    );
  }
}
