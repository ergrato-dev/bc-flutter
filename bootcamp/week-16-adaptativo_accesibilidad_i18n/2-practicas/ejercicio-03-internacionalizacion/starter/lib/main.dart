/// Ejercicio 03 — Internacionalización
/// Qué: la misma pantalla en español y en inglés, según el idioma del teléfono.
/// Para qué: los textos, los plurales, las fechas y los precios cambian con el idioma.
/// Ejecuta primero `flutter pub get`: genera lib/l10n/app_localizations.dart.
library;

import 'package:material_ui/material_ui.dart';
// ============================================
// PASO 1: conectar las traducciones
// ============================================
// Descomenta la siguiente línea:
// import 'l10n/app_localizations.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      // PASO 1: idiomas de la app y de los widgets de Material
      // Descomenta las siguientes líneas:
      // localizationsDelegates: AppLocalizations.localizationsDelegates,
      // supportedLocales: AppLocalizations.supportedLocales,
      home: OrderScreen(),
    );
  }
}

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  static final _deliveryDate = DateTime(2027, 3, 15);
  static const _unitPrice = 12500.0;

  int _count = 0;

  @override
  Widget build(BuildContext context) {
    // ============================================
    // PASO 2: textos fijos
    // ============================================
    const title = 'Tu pedido'; // Quita esta línea
    const addItem = 'Agregar producto'; // Quita esta línea
    // Descomenta las siguientes líneas:
    // final l10n = AppLocalizations.of(context);
    // final title = l10n.cartTitle;
    // final addItem = l10n.addItem;

    // ============================================
    // PASO 3: plurales
    // ============================================
    final itemCount = '$_count productos'; // Quita esta línea
    // Descomenta la siguiente línea:
    // final itemCount = l10n.itemCount(_count);

    // ============================================
    // PASO 4: fechas y precios
    // ============================================
    final deliveryDate = 'Entrega: $_deliveryDate'; // Quita esta línea
    final total = 'Total: ${_count * _unitPrice}'; // Quita esta línea
    // Descomenta las siguientes líneas:
    // final deliveryDate = l10n.deliveryDate(_deliveryDate);
    // final total = l10n.total(_count * _unitPrice);

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [Text(itemCount), Text(deliveryDate), Text(total)],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: addItem,
        onPressed: () => setState(() => _count++),
        child: const Icon(Icons.add),
      ),
    );
  }
}
