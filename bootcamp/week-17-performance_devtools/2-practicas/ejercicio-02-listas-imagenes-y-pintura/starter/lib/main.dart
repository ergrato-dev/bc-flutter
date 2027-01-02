/// Ejercicio 02 — Listas, Imágenes y Pintura
/// Qué: una galería que construye, decodifica y repinta mucho más de lo que muestra.
/// Para qué: los tres costos más comunes de una pantalla con desplazamiento se
/// arreglan con una línea cada uno, si sabes dónde están.
library;

import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => const MaterialApp(home: GalleryScreen());
}

class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  static const photoCount = 1000;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Galería')),
      body: Column(
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [PulsingDot(), SalesChart()],
          ),
          Expanded(
            // ============================================
            // PASO 1: construir solo lo que se ve
            // ============================================
            child: ListView(children: [for (var i = 0; i < photoCount; i++) PhotoTile(index: i)]), // Quita esta línea
            // Descomenta las siguientes líneas:
            // child: ListView.builder(
            //   itemCount: photoCount,
            //   itemExtent: 72,
            //   itemBuilder: (context, index) => PhotoTile(index: index),
            // ),
          ),
        ],
      ),
    );
  }
}

class PhotoTile extends StatelessWidget {
  const PhotoTile({super.key, required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    // ============================================
    // PASO 2: decodificar al tamaño que se muestra
    // ============================================
    /// La foto mide 2400 x 1600: en memoria ocupa 2400 x 1600 x 4 bytes, unos 15 MB, para pintar 56 puntos.
    const int? cacheWidth = null; // Quita esta línea
    // Descomenta la siguiente línea:
    // final cacheWidth = (56 * MediaQuery.devicePixelRatioOf(context)).round();

    return ListTile(
      leading: Image.asset(
        'assets/photo.png',
        width: 56,
        height: 40,
        fit: BoxFit.cover,
        cacheWidth: cacheWidth,
        excludeFromSemantics: true,
      ),
      title: Text('Foto $index'),
    );
  }
}

/// Punto que late sin parar: pide pintar un cuadro nuevo todo el tiempo.
class PulsingDot extends StatefulWidget {
  const PulsingDot({super.key});

  @override
  State<PulsingDot> createState() => _PulsingDotState();
}

class _PulsingDotState extends State<PulsingDot> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    duration: const Duration(seconds: 1),
    vsync: this,
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dot = CustomPaint(size: const Size.square(48), painter: DotPainter(_controller));

    // ============================================
    // PASO 3: aislar lo que se repinta
    // ============================================
    return dot; // Quita esta línea
    // Descomenta la siguiente línea:
    // return RepaintBoundary(child: dot);
  }
}

class DotPainter extends CustomPainter {
  DotPainter(this.animation) : super(repaint: animation);

  final Animation<double> animation;

  @override
  void paint(Canvas canvas, Size size) {
    final radius = 8 + 12 * animation.value;
    canvas.drawCircle(size.center(Offset.zero), radius, Paint()..color = const Color(0xFF0175C2));
  }

  @override
  bool shouldRepaint(DotPainter oldDelegate) => oldDelegate.animation != animation;
}

/// Gráfica costosa que nunca cambia. Cuenta cuántas veces se pinta.
class SalesChart extends StatelessWidget {
  const SalesChart({super.key});

  @override
  Widget build(BuildContext context) {
    return const CustomPaint(size: Size(200, 80), painter: ChartPainter());
  }
}

class ChartPainter extends CustomPainter {
  const ChartPainter();

  static int paintCount = 0;

  @override
  void paint(Canvas canvas, Size size) {
    paintCount++;
    final paint = Paint()..color = const Color(0xFF02569B);
    for (var i = 0; i < 40; i++) {
      final height = size.height * ((i * 37) % 100) / 100;
      canvas.drawRect(Rect.fromLTWH(i * 5, size.height - height, 4, height), paint);
    }
  }

  @override
  bool shouldRepaint(ChartPainter oldDelegate) => false;
}
