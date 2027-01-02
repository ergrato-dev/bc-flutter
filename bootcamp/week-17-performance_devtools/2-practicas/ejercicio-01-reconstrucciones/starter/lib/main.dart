/// Ejercicio 01 — Reconstrucciones
/// Qué: una tienda donde tocar un botón reconstruye toda la pantalla.
/// Para qué: cada reconstrucción innecesaria gasta parte de los 16 ms que hay
/// para pintar un cuadro. Aquí aprendes a limitarlas a lo que cambió.
library;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

/// Unidades de cada producto en el carrito.
class CartCubit extends Cubit<Map<int, int>> {
  CartCubit() : super(const {});

  void add(int id) => emit({...state, id: (state[id] ?? 0) + 1});
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CartCubit(),
      child: const MaterialApp(home: ShopScreen()),
    );
  }
}

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  bool _expanded = false; // Quita esta línea
  void _toggle() => setState(() => _expanded = !_expanded); // Quita esta línea

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tienda'), actions: const [CartCount()]),
      body: Column(
        children: [
          // ============================================
          // PASO 1: una constante no se reconstruye
          // ============================================
          ShopHeader(), // Quita esta línea
          // Descomenta la siguiente línea:
          // const ShopHeader(),

          // ============================================
          // PASO 2: el estado vive donde se usa
          // ============================================
          PromoView(expanded: _expanded, onTap: _toggle), // Quita esta línea
          // Descomenta la siguiente línea:
          // const PromoBanner(),

          Expanded(
            child: ListView.builder(
              itemCount: 30,
              itemBuilder: (context, index) => ProductTile(id: index),
            ),
          ),
        ],
      ),
    );
  }
}

class ShopHeader extends StatelessWidget {
  const ShopHeader({super.key});

  @override
  Widget build(BuildContext context) => const ListTile(title: Text('Ofertas de hoy'));
}

/// Dueño de su propio estado: su setState() solo lo reconstruye a él.
class PromoBanner extends StatefulWidget {
  const PromoBanner({super.key});

  @override
  State<PromoBanner> createState() => _PromoBannerState();
}

class _PromoBannerState extends State<PromoBanner> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return PromoView(
      expanded: _expanded,
      onTap: () => setState(() => _expanded = !_expanded),
    );
  }
}

class PromoView extends StatelessWidget {
  const PromoView({super.key, required this.expanded, required this.onTap});

  final bool expanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      child: Text(expanded ? 'Envío gratis desde 50.000 pesos, hasta el domingo' : 'Ver promoción'),
    );
  }
}

class ProductTile extends StatelessWidget {
  const ProductTile({super.key, required this.id});

  final int id;

  @override
  Widget build(BuildContext context) {
    // ============================================
    // PASO 3: escuchar solo el dato que se muestra
    // ============================================
    final quantity = context.watch<CartCubit>().state[id] ?? 0; // Quita esta línea
    // Descomenta la siguiente línea:
    // final quantity = context.select((CartCubit cart) => cart.state[id] ?? 0);

    return ListTile(
      title: Text('Producto $id'),
      subtitle: Text('En el carrito: $quantity'),
      trailing: IconButton(
        tooltip: 'Agregar producto $id',
        icon: const Icon(Icons.add_shopping_cart),
        onPressed: () => context.read<CartCubit>().add(id),
      ),
    );
  }
}

/// Este sí depende de todo el carrito: watch es lo correcto.
class CartCount extends StatelessWidget {
  const CartCount({super.key});

  @override
  Widget build(BuildContext context) {
    final total = context.watch<CartCubit>().state.values.fold(0, (sum, n) => sum + n);
    return Padding(padding: const EdgeInsets.all(16), child: Text('Total: $total'));
  }
}
