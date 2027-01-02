import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/item.dart';
import '../../domain/usecases/find_similar_items.dart';

// ============================================
// CUBIT: SimilarItemsCubit
// Uno por pantalla de detalle. Empieza vacío y se llena cuando termina el
// cálculo.
// ============================================
//
// NOTA PARA EL APRENDIZ:
// Este archivo ya está completo — no necesitas modificarlo.
class SimilarItemsCubit extends Cubit<List<Item>> {
  SimilarItemsCubit(this._findSimilarItems) : super(const []);

  final FindSimilarItems _findSimilarItems;

  Future<void> load(Item item, List<Item> items) async {
    final similar = await _findSimilarItems(item, items);
    // Si el usuario ya volvió atrás, el cubit está cerrado y emitir lanzaría un error.
    if (!isClosed) emit(similar);
  }
}
