import 'dart:math';

import 'package:material_ui/material_ui.dart';

// ============================================
// WIDGET: LoadingRing
// Indicador de carga propio que reemplaza al CircularProgressIndicator de
// HomeScreen — mismo patrón del ejercicio 03.
// ============================================
//
// NOTA PARA EL APRENDIZ:
// El anillo se dibuja, pero está quieto. Tu trabajo esta semana es hacerlo
// girar con los TODOs de abajo.
class LoadingRing extends StatefulWidget {
  const LoadingRing({super.key, this.size = 48});

  final double size;

  @override
  State<LoadingRing> createState() => _LoadingRingState();
}

// TODO 1: agrega el mixin que provee el Ticker, un AnimationController que se
// repita sin fin y su dispose() (teorías 01 y 06).
class _LoadingRingState extends State<LoadingRing> {
  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(widget.size),
      // TODO 3: pásale el controller al painter.
      painter: _RingPainter(color: Theme.of(context).colorScheme.primary),
    );
  }
}

// TODO 2: recibe la animación en el constructor, pásala a `super(repaint: ...)`
// y úsala para que el ángulo inicial dé una vuelta completa (teoría 05).
class _RingPainter extends CustomPainter {
  _RingPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.shortestSide / 2 - 4;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    const startAngle = -pi / 2;
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), startAngle, pi, false, paint);
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) => oldDelegate.color != color;
}
