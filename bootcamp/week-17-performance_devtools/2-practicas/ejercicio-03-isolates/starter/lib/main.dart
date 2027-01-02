/// Ejercicio 03 — Isolates
/// Qué: un informe que congela la app mientras se calcula.
/// Para qué: async no crea hilos. Un cálculo largo bloquea la pantalla aunque
/// la función devuelva un Future; un isolate lo saca del hilo de la interfaz.
library;

// ============================================
// PASO 2: sacar el cálculo del hilo de la interfaz
// ============================================
// Descomenta la siguiente línea:
// import 'dart:isolate';
// ============================================
// PASO 1: ponerle nombre al cálculo en DevTools
// ============================================
// Descomenta la siguiente línea:
// import 'dart:developer';

import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => const MaterialApp(home: ReportScreen());
}

typedef SalesReport = ({int bestStart, int bestTotal});

/// Busca los 30 días seguidos con más ventas. Lento a propósito: recalcula cada suma desde cero, muchas veces.
SalesReport computeReport(List<int> sales) {
  SalesReport search() {
    var best = (bestStart: 0, bestTotal: 0);
    for (var round = 0; round < 200; round++) {
      for (var start = 0; start + 30 <= sales.length; start++) {
        var total = 0;
        for (var day = start; day < start + 30; day++) {
          total += sales[day];
        }
        if (total > best.bestTotal) best = (bestStart: start, bestTotal: total);
      }
    }
    return best;
  }

  // PASO 1: el bloque aparece con este nombre en la línea de tiempo
  return search(); // Quita esta línea
  // Descomenta la siguiente línea:
  // return Timeline.timeSync('computeReport', search);
}

/// Función de nivel superior: su closure solo captura la lista, nunca un State ni un context.
Future<SalesReport> loadReport(List<int> sales) async {
  // PASO 2: Isolate.run copia la lista, calcula aparte y devuelve el resultado
  return computeReport(sales); // Quita esta línea
  // Descomenta la siguiente línea:
  // return Isolate.run(() => computeReport(sales));
}

final sampleSales = [for (var i = 0; i < 2000; i++) (i * 7919) % 1000];

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  SalesReport? _report;
  bool _loading = false;

  Future<void> _load() async {
    setState(() => _loading = true);
    final report = await loadReport(sampleSales);

    // ============================================
    // PASO 3: quizá la pantalla ya no existe
    // ============================================
    // Descomenta la siguiente línea:
    // if (!mounted) return;
    setState(() {
      _report = report;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final report = _report;
    return Scaffold(
      appBar: AppBar(title: const Text('Informe de ventas')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// Si esta rueda se detiene, la interfaz está bloqueada.
            const CircularProgressIndicator(semanticsLabel: 'Animación de control'),
            const SizedBox(height: 24),
            if (report != null) Text('Mejor mes: desde el día ${report.bestStart}'),
            FilledButton(
              onPressed: _loading ? null : _load,
              child: const Text('Calcular informe'),
            ),
          ],
        ),
      ),
    );
  }
}
