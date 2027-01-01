/// Ejercicio 03 — CustomPainter Animado
/// Qué: practicar la conexión de un AnimationController (en modo repeat)
/// directamente a un CustomPainter vía el parámetro `repaint`.
/// Para qué: es el mismo patrón del indicador de carga custom que
/// reemplazará al CircularProgressIndicator en el proyecto de esta semana.
library;

import 'dart:math';

import 'package:material_ui/material_ui.dart';

void main() {
  debugPrint('--- Ejercicio 03: CustomPainter Animado ---');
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

class _HomeScreenState extends State<HomeScreen> { // Quita esta línea en el PASO 1
// Descomenta la siguiente línea:
// class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  // PASO 1: el controller en modo repeat
  // Descomenta las siguientes líneas:
  // late final AnimationController _controller = AnimationController(
  //   duration: const Duration(seconds: 2),
  //   vsync: this,
  // )..repeat();
  //
  // @override
  // void dispose() {
  //   _controller.dispose();
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 03')),
      body: Center(
        child: CustomPaint(
          size: const Size(80, 80),
          // PASO 3: conecta el painter al controller
          painter: StaticRingPainter(progress: 0.3), // Quita esta línea en el PASO 3
          // Descomenta la siguiente línea:
          // painter: ProgressRingPainter(animation: _controller),
        ),
      ),
    );
  }
}

/// Painter de referencia, con un progreso fijo. El del PASO 2 recibe la animación.
class StaticRingPainter extends CustomPainter {
  StaticRingPainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.shortestSide / 2 - 8;

    final trackPaint = Paint()
      ..color = Colors.grey.shade300
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8;
    canvas.drawCircle(center, radius, trackPaint);

    final progressPaint = Paint()
      ..color = Colors.indigo
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -pi / 2,
      2 * pi * progress,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant StaticRingPainter oldDelegate) => oldDelegate.progress != progress;
}

// ============================================
// PASO 2: el painter recibe la animación, no un valor fijo
// ============================================
// Descomenta las siguientes líneas:
// class ProgressRingPainter extends CustomPainter {
//   ProgressRingPainter({required this.animation}) : super(repaint: animation);
//
//   final Animation<double> animation;
//
//   @override
//   void paint(Canvas canvas, Size size) {
//     final center = size.center(Offset.zero);
//     final radius = size.shortestSide / 2 - 8;
//
//     final trackPaint = Paint()
//       ..color = Colors.grey.shade300
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 8;
//     canvas.drawCircle(center, radius, trackPaint);
//
//     final progressPaint = Paint()
//       ..color = Colors.indigo
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 8
//       ..strokeCap = StrokeCap.round;
//     canvas.drawArc(
//       Rect.fromCircle(center: center, radius: radius),
//       -pi / 2,
//       2 * pi * animation.value,
//       false,
//       progressPaint,
//     );
//   }
//
//   @override
//   bool shouldRepaint(covariant ProgressRingPainter oldDelegate) => true;
// }
