import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_motion.dart';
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
// El Hero y el AnimatedContainer de semana 11 ya están completos — esta
// semana no toca ItemCard directamente. Tu trabajo está en
// _FavoriteButton (al final de este archivo): un "pop" de escala con
// AnimationController al tocar el ícono.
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
        leading: Hero(
          tag: 'item-icon-${item.id}',
          child: const CircleAvatar(child: Icon(Icons.inventory_2)),
        ),
        title: Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(item.description, maxLines: 1, overflow: TextOverflow.ellipsis),
        trailing: _FavoriteButton(itemId: item.id, isFavorite: isFavorite),
      ),
    );
  }
}

// ============================================
// WIDGET: _FavoriteButton
// AnimatedContainer (semana 11, ya completo) + "pop" de escala con
// AnimationController (semana 12, tu trabajo — ver TODOs abajo).
// ============================================
class _FavoriteButton extends StatefulWidget {
  const _FavoriteButton({required this.itemId, required this.isFavorite});

  final String itemId;
  final bool isFavorite;

  @override
  State<_FavoriteButton> createState() => _FavoriteButtonState();
}

// TODO 1: agrega el mixin que provee el Ticker, un AnimationController corto
// y su dispose() (teorías 01 y 06).
//
// TODO 2: deriva del controller una animación de escala que crezca y vuelva a
// su tamaño en una sola pasada: TweenSequence (teoría 04).
class _FavoriteButtonState extends State<_FavoriteButton> {
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: AppMotion.medium,
      curve: AppMotion.enter,
      decoration: BoxDecoration(
        color: widget.isFavorite ? Colors.red.withValues(alpha: 0.12) : Colors.transparent,
        shape: BoxShape.circle,
      ),
      // TODO 3: envuelve este IconButton en un ScaleTransition con esa escala, y
      // arranca la animación desde el principio en cada toque (teoría 03).
      child: IconButton(
        icon: Icon(widget.isFavorite ? Icons.favorite : Icons.favorite_border),
        color: widget.isFavorite ? Colors.red : null,
        onPressed: () => context.read<FavoritesCubit>().toggle(widget.itemId),
      ),
    );
  }
}

