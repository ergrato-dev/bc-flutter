// Estos tests fallan hasta que completes los TODOs. No los modifiques: sirven para cualquier dominio.
// Única excepción: si cambias de API, ajusta `sampleJson`.
//
// Ningún test usa la red ni el disco: el Box de Hive vive en memoria y SharedPreferences es simulado.
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:domain_persistence_app/main.dart';
import 'package:domain_persistence_app/models/item.dart';
import 'package:domain_persistence_app/providers/favorites_provider.dart';
import 'package:domain_persistence_app/providers/items_repository_provider.dart';
import 'package:domain_persistence_app/providers/shared_preferences_provider.dart';
import 'package:domain_persistence_app/repositories/items_repository.dart';
import 'package:domain_persistence_app/router/app_router.dart';
import 'package:domain_persistence_app/widgets/item_card.dart';

const sampleJson = [
  {'userId': 1, 'id': 1, 'title': 'Primero', 'body': 'Descripción 1'},
  {'userId': 1, 'id': 2, 'title': 'Segundo', 'body': 'Descripción 2'},
];

/// Hace de API: responde mientras [online] es `true` y falla cuando no.
class FakeRemote implements ItemsRepository {
  bool online = true;

  @override
  Future<List<Item>> fetchItems() async {
    if (!online) throw Exception('Sin conexión a internet');
    return sampleJson.map(Item.fromJson).toList();
  }

  @override
  Future<void> createItem(Item item) async {}
}

Future<SharedPreferences> prefsWith(Map<String, Object> values) {
  SharedPreferences.setMockInitialValues(values);
  return SharedPreferences.getInstance();
}

void main() {
  late FakeRemote remote;
  late CachedItemsRepository repository;

  setUp(() async {
    appRouter.go('/'); // el router es global: cada test vuelve a la ruta inicial
    final box = await Hive.openBox<dynamic>('items_cache', bytes: Uint8List(0));
    await box.clear();
    remote = FakeRemote();
    repository = CachedItemsRepository(remote, box);
  });

  group('CachedItemsRepository', () {
    test('sin red, devuelve lo último que llegó de la API', () async {
      final online = await repository.fetchItems();
      remote.online = false;
      final offline = await repository.fetchItems();

      expect(online.map((item) => item.id), ['1', '2']);
      // toJson() incluye las propiedades de tu dominio que envíes a la API.
      expect(offline.map((item) => item.toJson()), online.map((item) => item.toJson()));
    });

    test('sin red y sin cache, propaga el error', () async {
      remote.online = false;
      await expectLater(repository.fetchItems(), throwsA(isA<Exception>()));
    });
  });

  test('los favoritos sobreviven a un reinicio', () async {
    final prefs = await prefsWith({});
    // Cada contenedor equivale a un arranque de la app.
    ProviderContainer start() =>
        ProviderContainer.test(overrides: [sharedPreferencesProvider.overrideWithValue(prefs)]);

    start().read(favoritesProvider.notifier).toggle('1');
    final second = start();
    expect(second.read(favoritesProvider), {'1'});

    second.read(favoritesProvider.notifier).toggle('1');
    expect(start().read(favoritesProvider), isEmpty);
  });

  testWidgets('sin red, la app muestra la lista y los favoritos guardados', (tester) async {
    await repository.fetchItems();
    remote.online = false;
    final prefs = await prefsWith({
      'favorite_ids': ['1'],
    });

    await tester.pumpWidget(
      MyApp(
        overrides: [
          itemsRepositoryProvider.overrideWithValue(repository),
          sharedPreferencesProvider.overrideWithValue(prefs),
        ],
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(ItemCard), findsNWidgets(2));
    expect(find.text('1'), findsOneWidget); // contador de favoritos
  });
}
