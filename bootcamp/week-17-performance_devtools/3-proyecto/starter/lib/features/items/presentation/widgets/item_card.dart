import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_motion.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/item.dart';
import '../cubit/favorites_cubit.dart';
import 'item_avatar.dart';

// ============================================
// WIDGET: ItemCard
// Tarjeta reutilizable con botón de favorito conectado a FavoritesCubit —
// mismo patrón que semanas 4-9, ahora con context.watch/context.read en vez
// de ref.watch/ref.read.
// ============================================
//
// NOTA PARA EL APRENDIZ:
// TODO 1: marcar un favorito reconstruye todas las tarjetas visibles. Haz que
// cada una escuche solo su propio dato (teoría 03).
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
          child: ItemAvatar(photoPath: item.photoPath),
        ),
        title: Text(
          item.name,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(item.description, maxLines: 1, overflow: TextOverflow.ellipsis),
        trailing: _FavoriteButton(itemId: item.id, isFavorite: isFavorite),
      ),
    );
  }
}

// ============================================
// WIDGET: _FavoriteButton
// AnimatedContainer (semana 11) + "pop" de escala con AnimationController
// (semana 12) — ambos ya completos.
// ============================================
class _FavoriteButton extends StatefulWidget {
  const _FavoriteButton({required this.itemId, required this.isFavorite});

  final String itemId;
  final bool isFavorite;

  @override
  State<_FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<_FavoriteButton> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    duration: AppMotion.medium,
    vsync: this,
  );

  late final Animation<double> _bounce = TweenSequence<double>([
    TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.3), weight: 50),
    TweenSequenceItem(tween: Tween(begin: 1.3, end: 1.0), weight: 50),
  ]).animate(_controller);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return AnimatedContainer(
      duration: AppMotion.medium,
      curve: AppMotion.enter,
      decoration: BoxDecoration(
        color: widget.isFavorite ? Colors.red.withValues(alpha: 0.12) : Colors.transparent,
        shape: BoxShape.circle,
      ),
      child: ScaleTransition(
        scale: _bounce,
        child: IconButton(
          tooltip: widget.isFavorite ? l10n.removeFavorite : l10n.addFavorite,
          icon: Icon(widget.isFavorite ? Icons.favorite : Icons.favorite_border),
          color: widget.isFavorite ? Colors.red : null,
          onPressed: () {
            _controller.forward(from: 0);
            context.read<FavoritesCubit>().toggle(widget.itemId);
          },
        ),
      ),
    );
  }
}
