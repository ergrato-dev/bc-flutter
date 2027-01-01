import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/item.dart';
import '../cubit/favorites_cubit.dart';

// ============================================
// WIDGET: ItemCard
// Tarjeta reutilizable con botón de favorito conectado a FavoritesCubit —
// mismo patrón que semanas 4-9, ahora con context.watch/context.read en vez
// de ref.watch/ref.read.
// ============================================
//
// NOTA PARA EL APRENDIZ:
// Tu trabajo esta semana es agregar dos animaciones (TODOs abajo):
// 1. Envolver el leading en un Hero — debe emparejar con el de DetailScreen.
// 2. Animar el fondo del ícono de favorito con AnimatedContainer.
class ItemCard extends StatelessWidget {
  const ItemCard({super.key, required this.item, this.onTap});

  final Item item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isFavorite = context.watch<FavoritesCubit>().isFavorite(item.id);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        onTap: onTap,
        // TODO 1: envuelve este CircleAvatar en un Hero. El tag identifica al
        // elemento y debe ser el mismo que uses en DetailScreen (teoría 04).
        leading: const CircleAvatar(child: Icon(Icons.inventory_2)),
        title: Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(item.description, maxLines: 1, overflow: TextOverflow.ellipsis),
        // TODO 2: envuelve este IconButton en un AnimatedContainer que anime el
        // color de fondo según isFavorite, con la duración y la curva de
        // AppMotion (teorías 02 y 03).
        trailing: IconButton(
          icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
          color: isFavorite ? Colors.red : null,
          onPressed: () => context.read<FavoritesCubit>().toggle(item.id),
        ),
      ),
    );
  }
}

