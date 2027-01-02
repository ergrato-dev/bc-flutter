/// Ejercicio 01 — Layout Adaptativo
/// Qué: un catálogo que cambia de navegación y de número de columnas según el ancho.
/// Para qué: la misma app debe servir en un teléfono, en una tableta y con la
/// pantalla dividida, sin escribir una versión para cada aparato.
library;

import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: CatalogScreen());
  }
}

/// Clases de ancho de Material 3. Se decide por el ancho de la ventana, nunca por el tipo de aparato.
enum WindowSize {
  compact,
  medium,
  expanded;

  static WindowSize fromWidth(double width) {
    // ============================================
    // PASO 1: clasificar el ancho de la ventana
    // ============================================
    // Descomenta las siguientes líneas:
    // if (width >= 840) return WindowSize.expanded;
    // if (width >= 600) return WindowSize.medium;
    return WindowSize.compact;
  }
}

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  int _tab = 0;

  void _selectTab(int index) => setState(() => _tab = index);

  @override
  Widget build(BuildContext context) {
    final windowSize = WindowSize.fromWidth(MediaQuery.sizeOf(context).width);
    final body = _tab == 0
        ? const ProductsPane()
        : Center(child: Text('Ventana: ${windowSize.name}'));

    // ============================================
    // PASO 2: navegación lateral cuando hay ancho
    // ============================================
    // Descomenta las siguientes líneas:
    // if (windowSize != WindowSize.compact) {
    //   return Scaffold(
    //     body: SafeArea(
    //       child: Row(
    //         children: [
    //           NavigationRail(
    //             selectedIndex: _tab,
    //             onDestinationSelected: _selectTab,
    //             labelType: NavigationRailLabelType.all,
    //             destinations: const [
    //               NavigationRailDestination(icon: Icon(Icons.list), label: Text('Catálogo')),
    //               NavigationRailDestination(icon: Icon(Icons.info), label: Text('Ventana')),
    //             ],
    //           ),
    //           const VerticalDivider(width: 1),
    //           Expanded(child: body),
    //         ],
    //       ),
    //     ),
    //   );
    // }

    return Scaffold(
      body: SafeArea(child: body),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: _selectTab,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.list), label: 'Catálogo'),
          NavigationDestination(icon: Icon(Icons.info), label: 'Ventana'),
        ],
      ),
    );
  }
}

/// Lista de productos. Mide su propio espacio con LayoutBuilder: no sabe si al lado hay un NavigationRail.
class ProductsPane extends StatefulWidget {
  const ProductsPane({super.key});

  @override
  State<ProductsPane> createState() => _ProductsPaneState();
}

class _ProductsPaneState extends State<ProductsPane> {
  int _selected = 0;

  void _openDetail(int index) {
    setState(() => _selected = index);
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => Scaffold(appBar: AppBar(), body: ProductDetail(index: index)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // ============================================
        // PASO 4: lista y detalle a la vez
        // ============================================
        // Descomenta las siguientes líneas:
        // if (constraints.maxWidth >= 720) {
        //   return Row(
        //     children: [
        //       SizedBox(
        //         width: 320,
        //         child: ProductGrid(
        //           selected: _selected,
        //           onSelected: (index) => setState(() => _selected = index),
        //         ),
        //       ),
        //       const VerticalDivider(width: 1),
        //       Expanded(child: ProductDetail(index: _selected)),
        //     ],
        //   );
        // }
        return ProductGrid(selected: _selected, onSelected: _openDetail);
      },
    );
  }
}

class ProductGrid extends StatelessWidget {
  const ProductGrid({super.key, required this.selected, required this.onSelected});

  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    /// La altura crece con el tamaño de letra que eligió el usuario, medido sobre un texto de 16.
    final height = 80 * MediaQuery.textScalerOf(context).scale(16) / 16;

    // ============================================
    // PASO 3: tantas columnas como quepan
    // ============================================
    final delegate = SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 1, mainAxisExtent: height); // Quita esta línea
    // Descomenta las siguientes líneas:
    // final delegate = SliverGridDelegateWithMaxCrossAxisExtent(
    //   maxCrossAxisExtent: 360,
    //   mainAxisExtent: height,
    // );

    return GridView.builder(
      gridDelegate: delegate,
      itemCount: 20,
      itemBuilder: (context, index) => Card(
        child: ListTile(
          leading: const Icon(Icons.inventory_2),
          title: Text('Producto $index'),
          selected: index == selected,
          onTap: () => onSelected(index),
        ),
      ),
    );
  }
}

class ProductDetail extends StatelessWidget {
  const ProductDetail({super.key, required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('Detalle del producto $index', style: Theme.of(context).textTheme.headlineSmall),
    );
  }
}
