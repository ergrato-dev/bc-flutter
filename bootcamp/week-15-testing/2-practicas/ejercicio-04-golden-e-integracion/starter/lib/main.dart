/// Ejercicio 04 — Golden e Integración
/// Qué: una lista de tareas con un anillo de progreso dibujado a mano.
/// Para qué: el anillo solo se puede verificar mirando píxeles (golden) y el
/// flujo completo, recorriéndolo en un dispositivo (integración).
/// Este archivo ya está completo. Tu trabajo está en test/ y en
/// integration_test/.
library;

import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ejercicio 04',
      theme: ThemeData(colorSchemeSeed: const Color(0xFF0175C2)),
      home: const TasksScreen(),
    );
  }
}

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  final _done = <String, bool>{'Comprar pan': false, 'Pagar la luz': false};

  @override
  Widget build(BuildContext context) {
    final completed = _done.values.where((done) => done).length;

    return Scaffold(
      appBar: AppBar(title: const Text('Mis tareas')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: ProgressRing(progress: completed / _done.length),
          ),
          Text(completed == _done.length ? '¡Todo listo!' : '$completed de ${_done.length}'),
          for (final MapEntry(key: title, value: done) in _done.entries)
            CheckboxListTile(
              title: Text(title),
              value: done,
              onChanged: (value) => setState(() => _done[title] = value!),
            ),
        ],
      ),
    );
  }
}

/// Anillo que se llena de 0 a 1, en sentido horario desde arriba.
class ProgressRing extends StatelessWidget {
  const ProgressRing({super.key, required this.progress});

  final double progress;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Semantics(
      label: 'Progreso',
      value: '${(progress * 100).round()} %',
      child: CustomPaint(
        size: const Size.square(96),
        painter: _RingPainter(progress, colors.primary, colors.surfaceContainerHighest),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter(this.progress, this.color, this.trackColor);

  final double progress;
  final Color color;
  final Color trackColor;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 12;
    final arc = (Offset.zero & size).deflate(6);

    canvas.drawArc(arc, 0, 2 * math.pi, false, paint..color = trackColor);
    canvas.drawArc(arc, -math.pi / 2, 2 * math.pi * progress, false, paint..color = color);
  }

  @override
  bool shouldRepaint(_RingPainter oldDelegate) =>
      progress != oldDelegate.progress ||
      color != oldDelegate.color ||
      trackColor != oldDelegate.trackColor;
}
