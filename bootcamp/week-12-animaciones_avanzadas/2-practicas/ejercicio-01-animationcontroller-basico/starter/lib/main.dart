/// Ejercicio 01 — AnimationController Básico
/// Qué: practicar el ciclo completo de un AnimationController — mixin,
/// dispose, Tween con curva, y alternar forward/reverse según isCompleted.
/// Para qué: es el mismo patrón que usarás para el "pop" de favorito en el
/// ItemCard del proyecto de esta semana.
library;

import 'package:material_ui/material_ui.dart';

void main() {
  debugPrint('--- Ejercicio 01: AnimationController Básico ---');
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

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> { // Quita esta línea en el PASO 1
// Descomenta la siguiente línea:
// class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  // PASO 1: el controller y su dispose
  // Descomenta las siguientes líneas:
  // late final AnimationController _controller = AnimationController(
  //   duration: const Duration(milliseconds: 300),
  //   vsync: this,
  // );
  //
  // @override
  // void dispose() {
  //   _controller.dispose();
  //   super.dispose();
  // }

  // PASO 2: Tween con curva
  // Descomenta las siguientes líneas:
  // late final Animation<double> _scale = Tween<double>(begin: 1.0, end: 1.4).animate(
  //   CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
  // );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 01')),
      body: Center(
        child: GestureDetector(
          // PASO 3: cada toque alterna entre avanzar y retroceder
          onTap: () => debugPrint('toca el logo'), // Quita esta línea en el PASO 3
          child: const FlutterLogo(size: 120), // Quita esta línea en el PASO 3
          // Descomenta las siguientes líneas:
          // onTap: () {
          //   if (_controller.isCompleted) {
          //     _controller.reverse();
          //   } else {
          //     _controller.forward();
          //   }
          // },
          // child: ScaleTransition(scale: _scale, child: const FlutterLogo(size: 120)),
        ),
      ),
    );
  }
}
