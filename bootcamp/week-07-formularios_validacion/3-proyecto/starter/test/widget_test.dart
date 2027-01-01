// Estos tests fallan hasta que completes los TODOs. No los modifiques: sirven para cualquier dominio.
// Única excepción: si cambias de API, ajusta `sampleJson` y la ruta `/posts`.
//
// Ningún test usa la red real (semana 6, teoría 04).
import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:domain_forms_app/main.dart';
import 'package:domain_forms_app/models/item.dart';
import 'package:domain_forms_app/providers/create_item_provider.dart';
import 'package:domain_forms_app/providers/items_repository_provider.dart';
import 'package:domain_forms_app/repositories/items_repository.dart';
import 'package:domain_forms_app/router/app_router.dart';
import 'package:domain_forms_app/screens/create_item_screen.dart';

final sampleItem = Item.fromJson(sampleJson);
const sampleJson = {'userId': 1, 'id': 1, 'title': 'Primero', 'body': 'Descripción 1'};

/// Guarda la última petición y responde con [statusCode], o falla como si no hubiera red si es `null`.
class FakeAdapter implements HttpClientAdapter {
  FakeAdapter(this.statusCode);

  final int? statusCode;
  RequestOptions? lastRequest;

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    lastRequest = options;
    if (statusCode == null) {
      throw DioException.connectionError(requestOptions: options, reason: 'sin red');
    }
    return ResponseBody.fromString('', statusCode!);
  }

  @override
  void close({bool force = false}) {}
}

/// El envío queda en curso hasta que el test complete [pending].
class FakeItemsRepository implements ItemsRepository {
  Completer<void> pending = Completer();
  int fetches = 0;
  int creates = 0;

  @override
  Future<List<Item>> fetchItems() async {
    fetches++;
    return [sampleItem];
  }

  @override
  Future<void> createItem(Item item) {
    creates++;
    return pending.future;
  }
}

/// Monta la app y abre el formulario con el botón flotante.
Future<FakeItemsRepository> openForm(WidgetTester tester) async {
  final repository = FakeItemsRepository();
  await tester.pumpWidget(
    ProviderScope(overrides: [itemsRepositoryProvider.overrideWithValue(repository)], child: const MyApp()),
  );
  await tester.pumpAndSettle();
  await tester.tap(find.byType(FloatingActionButton));
  await tester.pumpAndSettle();
  return repository;
}

/// Envía sin pasar por los campos, para no depender de los de tu dominio.
Future<void> submit(WidgetTester tester) async {
  final context = tester.element(find.byType(CreateItemScreen));
  unawaited(ProviderScope.containerOf(context).read(createItemProvider.notifier).create(sampleItem));
  await tester.pump();
}

void main() {
  // El router es global: cada test vuelve a la ruta inicial.
  setUp(() => appRouter.go('/'));

  group('DioItemsRepository.createItem', () {
    test('envía el elemento por POST', () async {
      final adapter = FakeAdapter(201);
      await DioItemsRepository(Dio()..httpClientAdapter = adapter).createItem(sampleItem);

      expect(adapter.lastRequest?.method, 'POST');
      expect(adapter.lastRequest?.path, '/posts');
      expect(adapter.lastRequest?.data, sampleItem.toJson());
    });

    for (final (name, statusCode) in [('sin red', null), ('error 500', 500)]) {
      test('$name: lanza un mensaje propio, no la DioException', () async {
        final repository = DioItemsRepository(Dio()..httpClientAdapter = FakeAdapter(statusCode));
        await expectLater(
          repository.createItem(sampleItem),
          throwsA(isA<Exception>().having((e) => e is DioException, 'es DioException', isFalse)),
        );
      });
    }
  });

  testWidgets('el formulario tiene al menos 3 campos y no envía si está vacío', (tester) async {
    final repository = await openForm(tester);
    expect(find.byWidgetPredicate((widget) => widget is FormBuilderField).evaluate().length, greaterThanOrEqualTo(3));

    await tester.ensureVisible(find.byType(ElevatedButton));
    await tester.tap(find.byType(ElevatedButton));
    await tester.pumpAndSettle();
    expect(repository.creates, 0);
    expect(find.byType(CreateItemScreen), findsOneWidget);
  });

  testWidgets('deshabilita el botón mientras envía; al terminar vuelve y recarga la lista', (tester) async {
    final repository = await openForm(tester);
    await submit(tester);
    expect(tester.widget<ElevatedButton>(find.byType(ElevatedButton)).onPressed, isNull);

    repository.pending.complete();
    await tester.pumpAndSettle();
    expect(find.byType(CreateItemScreen), findsNothing);
    expect(find.byType(SnackBar), findsOneWidget);
    expect(repository.fetches, 2);
  });

  testWidgets('si el envío falla, muestra el error y conserva el formulario', (tester) async {
    final repository = await openForm(tester);
    await submit(tester);
    repository.pending.completeError(Exception('Sin conexión a internet'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Sin conexión a internet'), findsOneWidget);
    expect(find.byType(CreateItemScreen), findsOneWidget);
    expect(tester.widget<ElevatedButton>(find.byType(ElevatedButton)).onPressed, isNotNull);
  });
}
