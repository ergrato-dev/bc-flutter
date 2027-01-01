/// Ejercicio 02 — Hero Entre Pantallas
/// Qué: practicar el emparejamiento de Hero por tag entre una pantalla de
/// lista y una de detalle.
/// Para qué: es el mismo mecanismo que conectará ItemCard con DetailScreen
/// en el proyecto de esta semana.
library;

import 'package:material_ui/material_ui.dart';

void main() {
  debugPrint('--- Ejercicio 02: Hero Entre Pantallas ---');
  runApp(const MyApp());
}

class ColorSquare {
  const ColorSquare({required this.index, required this.value, required this.label});

  final int index;
  final Color value;
  final String label;
}

const colors = [
  ColorSquare(index: 0, value: Colors.indigo, label: 'Índigo'),
  ColorSquare(index: 1, value: Colors.teal, label: 'Verde azulado'),
  ColorSquare(index: 2, value: Colors.deepOrange, label: 'Naranja'),
];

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

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 02')),
      body: ListView(
        children: [
          for (final color in colors)
            ListTile(
              // PASO 1: el cuadro de la lista, dentro de un Hero
              leading: Container(width: 56, height: 56, color: color.value), // Quita esta línea en el PASO 1
              // Descomenta las siguientes líneas:
              // leading: Hero(
              //   tag: 'color-square-${color.index}',
              //   child: Container(width: 56, height: 56, color: color.value),
              // ),
              title: Text(color.label),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => DetailScreen(color: color)),
              ),
            ),
        ],
      ),
    );
  }
}

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.color});

  final ColorSquare color;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(color.label)),
      body: Center(
        // PASO 2: el cuadro del detalle, en otro Hero con el mismo tag
        child: Container(width: 200, height: 200, color: color.value), // Quita esta línea en el PASO 2
        // Descomenta las siguientes líneas:
        // child: Hero(
        //   tag: 'color-square-${color.index}',
        //   child: Container(width: 200, height: 200, color: color.value),
        // ),
      ),
    );
  }
}
