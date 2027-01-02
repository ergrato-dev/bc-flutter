import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/item.dart';
import '../cubit/favorites_cubit.dart';
import '../cubit/items_cubit.dart';
import '../cubit/items_state.dart';
import '../widgets/item_avatar.dart';
import '../widgets/similar_items.dart';

// ============================================
// SCREEN: DetailScreen
// Detalle de un elemento — resuelve por `extra` (semana 3) o, si no vino,
// busca en el ItemsCubit ya cargado. Mismo patrón de semana 5-9.
// ============================================
//
// NOTA PARA EL APRENDIZ:
// Este archivo ya está completo — no necesitas modificarlo.
class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.itemId, this.preloadedItem});

  final String itemId;
  final Item? preloadedItem;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (preloadedItem != null) {
      return _DetailContent(item: preloadedItem!);
    }

    return BlocBuilder<ItemsCubit, ItemsState>(
      builder: (context, state) {
        return switch (state) {
          ItemsInitial() || ItemsLoading() => Scaffold(
              appBar: AppBar(title: Text(l10n.detailTitle)),
              body: Center(child: CircularProgressIndicator(semanticsLabel: l10n.loading)),
            ),
          ItemsError() => Scaffold(
              appBar: AppBar(title: Text(l10n.detailTitle)),
              body: Center(child: Text(l10n.loadError)),
            ),
          ItemsLoaded(:final items) => _findAndShow(items, l10n),
        };
      },
    );
  }

  Widget _findAndShow(List<Item> items, AppLocalizations l10n) {
    for (final item in items) {
      if (item.id == itemId) return _DetailContent(item: item);
    }
    return Scaffold(
      appBar: AppBar(title: Text(l10n.detailTitle)),
      body: Center(child: Text(l10n.notFound)),
    );
  }
}

class _DetailContent extends StatelessWidget {
  const _DetailContent({required this.item});

  final Item item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isFavorite = context.watch<FavoritesCubit>().isFavorite(item.id);

    return Scaffold(
      appBar: AppBar(
        title: Text(item.name),
        actions: [
          IconButton(
            tooltip: isFavorite ? l10n.removeFavorite : l10n.addFavorite,
            icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
            color: isFavorite ? Colors.red : null,
            onPressed: () => context.read<FavoritesCubit>().toggle(item.id),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: 'item-icon-${item.id}',
              child: ItemAvatar(photoPath: item.photoPath, radius: 32),
            ),
            const SizedBox(height: 16),
            Text(item.description),
            SimilarItems(item: item),
          ],
        ),
      ),
    );
  }
}
