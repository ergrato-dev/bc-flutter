import 'dart:math';

import '../entities/item.dart';

// ============================================
// USE CASE: FindSimilarItems
// Los elementos cuya descripción se parece más a la de uno dado, por
// distancia de edición (cuántas letras hay que cambiar para pasar de una
// a otra). Compara letra por letra contra toda la lista: es costoso.
// ============================================
//
// NOTA PARA EL APRENDIZ:
// TODO 4: el cálculo corre en el hilo de la interfaz y detiene la animación al
// abrir el detalle. Mídelo en DevTools y sácalo de ahí (teoría 05).
class FindSimilarItems {
  const FindSimilarItems();

  Future<List<Item>> call(Item item, List<Item> items) async => rankBySimilarity(item, items);
}

/// Función pura y de nivel superior: se puede probar y mover sin arrastrar nada más.
List<Item> rankBySimilarity(Item item, List<Item> items, {int limit = 3}) {
  final distances = [
    for (final other in items)
      if (other.id != item.id) (other, _editDistance(item.description, other.description)),
  ]..sort((a, b) => a.$2.compareTo(b.$2));
  return [for (final (other, _) in distances.take(limit)) other];
}

/// Distancia de Levenshtein: largo de [a] por largo de [b] comparaciones.
int _editDistance(String a, String b) {
  var previous = List.generate(b.length + 1, (i) => i);
  for (var i = 1; i <= a.length; i++) {
    final current = List.filled(b.length + 1, i);
    for (var j = 1; j <= b.length; j++) {
      final replace = previous[j - 1] + (a.codeUnitAt(i - 1) == b.codeUnitAt(j - 1) ? 0 : 1);
      current[j] = min(replace, min(previous[j], current[j - 1]) + 1);
    }
    previous = current;
  }
  return previous[b.length];
}
