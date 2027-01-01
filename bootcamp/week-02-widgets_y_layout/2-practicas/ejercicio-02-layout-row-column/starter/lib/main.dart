/// Ejercicio 02 — Layout con Row, Column y Expanded
/// Qué: practicar composición de Row/Column/Expanded/Spacer sobre un
/// Container decorado.
/// Para qué: es el layout base de cualquier tarjeta de lista — lo usarás en
/// el proyecto de esta semana y en casi todas las semanas siguientes.
library;

import 'package:material_ui/material_ui.dart';

void main() {
  debugPrint('--- Ejercicio 02: Layout con Row, Column y Expanded ---');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ejercicio 02',
      theme: ThemeData(colorSchemeSeed: const Color(0xFF0175C2)),
      home: Scaffold(
        appBar: AppBar(title: const Text('Ejercicio 02')),
        body: const BaseCard(child: CardContent()),
      ),
    );
  }
}

/// La tarjeta: un Container que decora a su hijo.
class BaseCard extends StatelessWidget {
  const BaseCard({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    // ============================================
    // PASO 1: Container como base de la tarjeta
    // ============================================
    return child; // Quita esta línea en el PASO 1
    // Descomenta las siguientes líneas:
    // return Container(
    //   padding: const EdgeInsets.all(16),
    //   margin: const EdgeInsets.all(12),
    //   decoration: BoxDecoration(
    //     color: Colors.white,
    //     borderRadius: BorderRadius.circular(12),
    //     boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
    //   ),
    //   child: child,
    // );
  }
}

/// Lo que va dentro de la tarjeta.
class CardContent extends StatelessWidget {
  const CardContent({super.key});

  @override
  Widget build(BuildContext context) {
    // ============================================
    // PASO 2: Row + Column + Expanded
    // ============================================
    return const Text('Tarjeta base'); // Quita esta línea en el PASO 2
    // Descomenta las siguientes líneas:
    // return const Row(
    //   children: [
    //     Icon(Icons.inventory_2, size: 40),
    //     SizedBox(width: 12),
    //     Expanded(
    //       child: Column(
    //         crossAxisAlignment: CrossAxisAlignment.start,
    //         mainAxisSize: MainAxisSize.min,
    //         children: [
    //           Text('Nombre del elemento', style: TextStyle(fontWeight: FontWeight.bold)),
    //           Text(
    //             'Descripción larga que no debería desbordar la pantalla al mostrarse',
    //             overflow: TextOverflow.ellipsis,
    //           ),
    //           PriceRow(),
    //         ],
    //       ),
    //     ),
    //   ],
    // );
  }
}

/// La última fila de la tarjeta.
class PriceRow extends StatelessWidget {
  const PriceRow({super.key});

  @override
  Widget build(BuildContext context) {
    // ============================================
    // PASO 3: Spacer para alinear el precio a la derecha
    // ============================================
    return const SizedBox.shrink(); // Quita esta línea en el PASO 3
    // Descomenta las siguientes líneas:
    // return const Row(
    //   children: [
    //     Text('Precio'),
    //     Spacer(),
    //     Text(r'$45.000', style: TextStyle(fontWeight: FontWeight.bold)),
    //   ],
    // );
  }
}
