// Estos tests fallan hasta que completes los TODOs. No los modifiques: sirven para cualquier dominio.
//
// Ningún test usa la red, el disco ni el Keychain/Keystore: todo se reemplaza por versiones falsas.
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:domain_auth_app/main.dart';
import 'package:domain_auth_app/models/item.dart';
import 'package:domain_auth_app/providers/auth_provider.dart';
import 'package:domain_auth_app/providers/auth_repository_provider.dart';
import 'package:domain_auth_app/providers/items_cache_box_provider.dart';
import 'package:domain_auth_app/providers/items_repository_provider.dart';
import 'package:domain_auth_app/providers/shared_preferences_provider.dart';
import 'package:domain_auth_app/repositories/auth_repository.dart';
import 'package:domain_auth_app/repositories/items_repository.dart';
import 'package:domain_auth_app/screens/home_screen.dart';
import 'package:domain_auth_app/screens/login_screen.dart';
import 'package:domain_auth_app/services/auth_interceptor.dart';

class FakeItemsRepository implements ItemsRepository {
  @override
  Future<List<Item>> fetchItems() async => [
    Item.fromJson(const {'userId': 1, 'id': 1, 'title': 'Primero', 'body': 'Descripción 1'}),
  ];

  @override
  Future<void> createItem(Item item) async {}
}

/// Acepta cualquier usuario con la contraseña 'correcta' y renueva solo el token 'refresh-1'.
class FakeAuthRepository implements AuthRepository {
  @override
  Future<AuthTokens> login(String username, String password) async {
    if (password != 'correcta') throw Exception('Usuario o contraseña incorrectos');
    return (access: 'access-1', refresh: 'refresh-1');
  }

  @override
  Future<AuthTokens> refresh(String refreshToken) async {
    if (refreshToken != 'refresh-1') throw const SessionExpiredException();
    return (access: 'access-2', refresh: 'refresh-2');
  }
}

/// Responde 200 si el token es [validToken] y 401 si no. Guarda el header de cada petición.
class FakeServer implements HttpClientAdapter {
  FakeServer(this.validToken);

  final String validToken;
  final List<Object?> received = [];

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    final header = options.headers['Authorization'];
    received.add(header);
    return ResponseBody.fromString('', header == 'Bearer $validToken' ? 200 : 401);
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  const storage = FlutterSecureStorage();
  late SharedPreferences prefs;
  late Box<dynamic> box;
  late List<Override> overrides;

  setUp(() async {
    FlutterSecureStorage.setMockInitialValues({});
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    box = await Hive.openBox<dynamic>('items_cache', bytes: Uint8List(0));
    await box.clear();
    overrides = [
      authRepositoryProvider.overrideWithValue(FakeAuthRepository()),
      itemsRepositoryProvider.overrideWithValue(FakeItemsRepository()),
      itemsCacheBoxProvider.overrideWithValue(box),
      sharedPreferencesProvider.overrideWithValue(prefs),
    ];
  });

  group('AuthNotifier', () {
    /// Cada contenedor equivale a un arranque de la app. `listen` mantiene vivo el provider.
    Future<ProviderContainer> start() async {
      final container = ProviderContainer.test(overrides: overrides, retry: (retryCount, error) => null);
      container.listen(authProvider, (previous, next) {});
      await container.read(authProvider.future);
      return container;
    }

    test('la sesión sobrevive a un reinicio', () async {
      await (await start()).read(authProvider.notifier).login('emilys', 'correcta');
      expect((await start()).read(authProvider).value, 'access-1');
    });

    test('logout borra los tokens y el cache local', () async {
      final container = await start();
      await container.read(authProvider.notifier).login('emilys', 'correcta');
      await prefs.setStringList('favorite_ids', ['1']);
      await box.put('items', ['dato']);
      expect(await storage.readAll(), hasLength(2));

      await container.read(authProvider.notifier).logout();
      expect(await storage.readAll(), isEmpty);
      expect(prefs.getKeys(), isEmpty);
      expect(box.isEmpty, isTrue);
      expect(container.read(authProvider).value, isNull);
    });

    test('renueva la sesión una vez y la cierra cuando el servidor la rechaza', () async {
      final container = await start();
      await container.read(authProvider.notifier).login('emilys', 'correcta');
      expect(await container.read(authProvider.notifier).refreshSession(), 'access-2');
      expect((await storage.readAll()).values, containsAll(['access-2', 'refresh-2']));

      // 'refresh-2' ya no es válido para FakeAuthRepository.
      expect(await container.read(authProvider.notifier).refreshSession(), isNull);
      expect(container.read(authProvider).value, isNull);
    });
  });

  group('AuthInterceptor', () {
    /// Un Dio con el interceptor, para el servidor `api.test`.
    Dio dioWith(FakeServer server, {String? token, String? renewedToken}) {
      final plain = Dio()..httpClientAdapter = server;
      return Dio(BaseOptions(baseUrl: 'https://api.test'))
        ..httpClientAdapter = server
        ..interceptors.add(
          AuthInterceptor(
            host: 'api.test',
            readToken: () async => token,
            refreshSession: () async => renewedToken,
            retry: (request) => plain.fetch<dynamic>(request),
          ),
        );
    }

    final fails401 = throwsA(isA<DioException>().having((e) => e.response?.statusCode, 'status', 401));

    test('envía el token al servidor que lo emitió', () async {
      final server = FakeServer('bueno');
      await dioWith(server, token: 'bueno').get<void>('/auth/me');
      expect(server.received, ['Bearer bueno']);
    });

    test('NO envía el token a otro servidor, ni renueva la sesión por su 401', () async {
      final server = FakeServer('bueno');
      await expectLater(dioWith(server, token: 'bueno', renewedToken: 'bueno').get<void>('https://otro.test/'), fails401);
      expect(server.received, [null]);
    });

    test('ante un 401 renueva la sesión y repite la petición', () async {
      final server = FakeServer('nuevo');
      final response = await dioWith(server, token: 'vencido', renewedToken: 'nuevo').get<void>('/auth/me');
      expect(response.statusCode, 200);
      expect(server.received, ['Bearer vencido', 'Bearer nuevo']);
    });

    test('si no se puede renovar, entrega el 401 sin repetir', () async {
      final server = FakeServer('nuevo');
      await expectLater(dioWith(server, token: 'vencido').get<void>('/auth/me'), fails401);
      expect(server.received, ['Bearer vencido']);
    });
  });

  testWidgets('el guard lleva a login sin sesión, y a la lista al iniciarla', (tester) async {
    await tester.pumpWidget(MyApp(overrides: overrides));
    await tester.pumpAndSettle();
    expect(find.byType(LoginScreen), findsOneWidget);

    final fields = find.byType(FormBuilderTextField);
    await tester.enterText(fields.first, 'emilys');
    await tester.enterText(fields.last, 'incorrecta');
    await tester.tap(find.byType(ElevatedButton));
    await tester.pumpAndSettle();
    expect(find.textContaining('Usuario o contraseña incorrectos'), findsOneWidget);
    expect(find.text('emilys'), findsOneWidget); // el formulario conserva lo escrito

    await tester.enterText(fields.last, 'correcta');
    await tester.tap(find.byType(ElevatedButton));
    await tester.pumpAndSettle();
    expect(find.byType(HomeScreen), findsOneWidget);

    await tester.tap(find.byIcon(Icons.logout));
    await tester.pumpAndSettle();
    expect(find.byType(LoginScreen), findsOneWidget);
  });
}
