// Estos tests fallan hasta que completes los TODOs. No los modifiques: sirven para cualquier dominio.
// Única excepción: si cambias de API, ajusta `sampleJson` al JSON que devuelve la tuya.
//
// Ningún test usa la red real: el repository se prueba con un adaptador falso de Dio y las pantallas,
// con un repository falso (teoría 04).
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:domain_networking_app/main.dart';
import 'package:domain_networking_app/models/item.dart';
import 'package:domain_networking_app/providers/items_repository_provider.dart';
import 'package:domain_networking_app/repositories/items_repository.dart';
import 'package:domain_networking_app/router/app_router.dart';
import 'package:domain_networking_app/widgets/item_card.dart';

const sampleJson = [
  {'userId': 1, 'id': 1, 'title': 'Primero', 'body': 'Descripción 1'},
  {'userId': 1, 'id': 2, 'title': 'Segundo', 'body': 'Descripción 2'},
];

/// Responde siempre con [statusCode] y [sampleJson], o falla como si no hubiera red si es `null`.
class FakeAdapter implements HttpClientAdapter {
  FakeAdapter(this.statusCode);

  final int? statusCode;

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    if (statusCode == null) {
      throw DioException.connectionError(requestOptions: options, reason: 'sin red');
    }
    return ResponseBody.fromString(
      jsonEncode(sampleJson),
      statusCode!,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

DioItemsRepository repositoryWith(int? statusCode) =>
    DioItemsRepository(Dio(BaseOptions(baseUrl: 'https://example.com'))..httpClientAdapter = FakeAdapter(statusCode));

/// Falla las primeras [failures] veces y después devuelve los elementos de [sampleJson].
class FakeItemsRepository implements ItemsRepository {
  FakeItemsRepository({this.failures = 0});

  int failures;
  int calls = 0;

  @override
  Future<List<Item>> fetchItems() async {
    calls++;
    if (failures-- > 0) throw Exception('Sin conexión a internet');
    return sampleJson.map(Item.fromJson).toList();
  }
}

Future<void> pumpApp(WidgetTester tester, ItemsRepository repository) async {
  await tester.pumpWidget(
    ProviderScope(
      retry: (retryCount, error) => null,
      overrides: [itemsRepositoryProvider.overrideWithValue(repository)],
      child: const MyApp(),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  // El router es global: cada test vuelve a la ruta inicial.
  setUp(() => appRouter.go('/'));

  group('DioItemsRepository', () {
    test('convierte el JSON de la API en elementos', () async {
      final items = await repositoryWith(200).fetchItems();
      expect(items.map((item) => item.id), ['1', '2']);
    });

    for (final (name, statusCode) in [('sin red', null), ('error 500', 500)]) {
      test('$name: lanza un mensaje propio, no la DioException', () async {
        await expectLater(
          repositoryWith(statusCode).fetchItems(),
          throwsA(isA<Exception>().having((e) => e is DioException, 'es DioException', isFalse)),
        );
      });
    }
  });

  testWidgets('si la carga falla, muestra el mensaje y un botón para reintentar', (tester) async {
    await pumpApp(tester, FakeItemsRepository(failures: 1));
    expect(find.textContaining('Sin conexión a internet'), findsOneWidget);

    await tester.tap(find.byType(ElevatedButton));
    await tester.pumpAndSettle();
    expect(find.byType(ItemCard), findsNWidgets(2));
  });

  testWidgets('deslizar hacia abajo vuelve a pedir los datos', (tester) async {
    final repository = FakeItemsRepository();
    await pumpApp(tester, repository);
    expect(repository.calls, 1);

    await tester.fling(find.byType(ListView), const Offset(0, 300), 1000);
    await tester.pumpAndSettle();
    expect(repository.calls, 2);
  });

  testWidgets('la pestaña "Acerca de" describe tu dominio', (tester) async {
    await pumpApp(tester, FakeItemsRepository());
    await tester.tap(find.byIcon(Icons.info));
    await tester.pumpAndSettle();

    expect(find.textContaining('reemplaza este texto'), findsNothing);
  });

  testWidgets('marcar favorito actualiza el contador', (tester) async {
    await pumpApp(tester, FakeItemsRepository());
    await tester.tap(find.byIcon(Icons.favorite_border).first);
    await tester.pumpAndSettle();

    expect(find.widgetWithText(Chip, '1'), findsOneWidget);
  });
}
