import '../../domain/entities/item.dart';
import '../../domain/repositories/items_repository.dart';
import '../datasources/items_local_data_source.dart';
import '../datasources/items_remote_data_source.dart';
import '../models/item_model.dart';

// ============================================
// REPOSITORY IMPL: ItemsRepositoryImpl
// Implementa el contrato del dominio orquestando las dos fuentes de datos
// — red primero, cache como respaldo (mismo patrón que CachedItemsRepository
// de semana 8, ahora con datasources en vez de un Box directo).
// ============================================
//
// NOTA PARA EL APRENDIZ:
// Este archivo ya está completo. Si agregaste propiedades a Item, pásalas
// también en createItem().
//
// jsonplaceholder acepta el POST pero no guarda nada: por eso los elementos
// creados se guardan en el dispositivo, y así se ven en la lista con su foto.
class ItemsRepositoryImpl implements ItemsRepository {
  ItemsRepositoryImpl(this._remote, this._local);

  final ItemsRemoteDataSource _remote;
  final ItemsLocalDataSource _local;

  @override
  Future<List<Item>> getItems() async {
    final created = await _local.getCreatedItems();
    try {
      final items = await _remote.fetchItems();
      await _local.cacheItems(items);
      return [...created, ...items];
    } catch (_) {
      final cached = await _local.getCachedItems();
      if (cached != null) return [...created, ...cached];
      rethrow;
    }
  }

  @override
  Future<void> createItem(Item item) async {
    final model = ItemModel(
      // La API de prueba responde siempre el mismo id: se genera uno local.
      id: 'local-${DateTime.now().microsecondsSinceEpoch}',
      name: item.name,
      description: item.description,
      photoPath: item.photoPath,
    );
    await _remote.createItem(model);
    await _local.saveCreatedItem(model);
  }
}
