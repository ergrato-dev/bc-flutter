import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/di/injection_container.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/item.dart';
import '../cubit/items_cubit.dart';
import '../cubit/items_state.dart';
import '../cubit/similar_items_cubit.dart';

// ============================================
// WIDGET: SimilarItems
// Elementos parecidos, al final del detalle. No muestra nada mientras calcula:
// el detalle ya se puede leer.
// ============================================
//
// NOTA PARA EL APRENDIZ:
// Este archivo ya está completo — no necesitas modificarlo.
class SimilarItems extends StatelessWidget {
  const SimilarItems({super.key, required this.item});

  final Item item;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final cubit = getIt<SimilarItemsCubit>();
        final state = context.read<ItemsCubit>().state;
        if (state is ItemsLoaded) cubit.load(item, state.items);
        return cubit;
      },
      child: BlocBuilder<SimilarItemsCubit, List<Item>>(
        builder: (context, similar) {
          if (similar.isEmpty) return const SizedBox.shrink();
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              Text(
                AppLocalizations.of(context).similarItems,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              for (final other in similar)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(other.name),
                  onTap: () => context.push('/items/${other.id}', extra: other),
                ),
            ],
          );
        },
      ),
    );
  }
}
