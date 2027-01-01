// Estos tests fallan hasta que completes los TODOs. No los modifiques: sirven para cualquier dominio.
//
// Usan el árbol real de initDependencies(): solo se reemplazan las dos fuentes de datos remotas, y
// Hive, SharedPreferences y flutter_secure_storage trabajan en memoria.

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:domain_native_apis_app/core/di/injection_container.dart';
import 'package:domain_native_apis_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:domain_native_apis_app/features/items/data/datasources/items_remote_data_source.dart';
import 'package:domain_native_apis_app/features/items/data/models/item_model.dart';
import 'package:domain_native_apis_app/features/items/domain/repositories/items_repository.dart';
import 'package:domain_native_apis_app/features/items/domain/repositories/photo_repository.dart';
import 'package:domain_native_apis_app/features/items/presentation/cubit/create_item_cubit.dart';
import 'package:domain_native_apis_app/features/items/presentation/widgets/photo_picker_field.dart';

class FakeItemsRemote implements ItemsRemoteDataSource {
  bool fails = false;

  @override
  Future<List<ItemModel>> fetchItems() async {
    if (fails) throw Exception('Sin conexión a internet');
    return [
      ItemModel.fromJson(const {'userId': 1, 'id': 1, 'title': 'Primero', 'body': 'Descripción 1'}),
      ItemModel.fromJson(const {'userId': 1, 'id': 2, 'title': 'Segundo', 'body': 'Descripción 2'}),
    ];
  }

  @override
  Future<void> createItem(ItemModel item) async {
    if (fails) throw Exception('Sin conexión a internet');
  }
}

/// Acepta cualquier usuario con la contraseña 'correcta'.
class FakeAuthRemote implements AuthRemoteDataSource {
  @override
  Future<String> login(String username, String password) async {
    if (password != 'correcta') throw Exception('Usuario o contraseña incorrectos');
    return 'token-falso';
  }
}

void main() {
  final messenger = TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
  late List<String> calls;

  /// No hay cámara en un test: se responde en lugar del lado nativo.
  /// Códigos de permission_handler: 0 = denied, 1 = granted, 4 = permanentlyDenied.
  void mockNative({required int afterRequest, String? photo = '/tmp/foto.jpg'}) {
    messenger.setMockMethodCallHandler(
      const MethodChannel('flutter.baseflow.com/permissions/methods'),
      (call) async {
        calls.add(call.method);
        return switch (call.method) {
          'checkPermissionStatus' => 0,
          'requestPermissions' => {for (final permission in call.arguments as List) permission: afterRequest},
          _ => true,
        };
      },
    );
    messenger.setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/image_picker'),
      (call) async {
        calls.add(call.method);
        return photo;
      },
    );
  }

  late FakeItemsRemote remote;
  late Box<dynamic> box;

  setUp(() async {
    calls = [];
    FlutterSecureStorage.setMockInitialValues({'auth_token': 'token-falso'});
    SharedPreferences.setMockInitialValues({});
    box = await Hive.openBox<dynamic>('items_cache', bytes: Uint8List(0));
    await box.clear();
    await getIt.reset();
    await initDependencies(itemsBox: box, prefs: await SharedPreferences.getInstance());

    remote = FakeItemsRemote();
    getIt.allowReassignment = true;
    getIt.registerSingleton<ItemsRemoteDataSource>(remote);
    getIt.registerSingleton<AuthRemoteDataSource>(FakeAuthRemote());
  });

  test('takePhoto pide el permiso antes de abrir la cámara', () async {
    mockNative(afterRequest: 1);
    expect(await getIt<PhotoRepository>().takePhoto(), '/tmp/foto.jpg');
    expect(calls, ['checkPermissionStatus', 'requestPermissions', 'pickImage']);
  });

  test('con denegación permanente abre Ajustes y no la cámara', () async {
    mockNative(afterRequest: 4);
    expect(await getIt<PhotoRepository>().takePhoto(), isNull);
    expect(calls, ['checkPermissionStatus', 'requestPermissions', 'openAppSettings']);
  });

  test('la galería no pide permiso, y cancelar devuelve null', () async {
    mockNative(afterRequest: 1);
    expect(await getIt<PhotoRepository>().pickFromGallery(), '/tmp/foto.jpg');
    mockNative(afterRequest: 1, photo: null);
    expect(await getIt<PhotoRepository>().pickFromGallery(), isNull);
    expect(calls, ['pickImage', 'pickImage']);
  });

  testWidgets('el campo muestra la foto elegida e ignora una cancelación', (tester) async {
    final chosen = <String>[];
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: PhotoPickerField(
          onTakePhoto: () async => null,
          onPickFromGallery: () async => '/tmp/foto.jpg',
          onChanged: chosen.add,
        ),
      ),
    ));
    ImageProvider? preview() => tester.widget<CircleAvatar>(find.byType(CircleAvatar)).backgroundImage;

    await tester.tap(find.byIcon(Icons.camera_alt));
    await tester.pumpAndSettle();
    expect(preview(), isNull);
    expect(chosen, isEmpty);

    await tester.tap(find.byIcon(Icons.photo_library));
    await tester.pumpAndSettle();
    expect(preview(), isA<FileImage>());
    expect(chosen, ['/tmp/foto.jpg']);
  });

  test('la foto se queda en el dispositivo y el elemento creado aparece en la lista', () async {
    final base = ItemModel.fromJson(const {'userId': 1, 'id': 9, 'title': 'Nuevo', 'body': 'Con foto'});
    final item = ItemModel.fromCacheMap({...base.toCacheMap(), 'photoPath': '/tmp/foto.jpg'});
    expect(item.toJson().values, isNot(contains('/tmp/foto.jpg')));

    await getIt<CreateItemCubit>().submit(item);
    final items = await getIt<ItemsRepository>().getItems();
    expect(items, hasLength(3));
    expect(items.first.name, 'Nuevo');
    expect(items.first.photoPath, '/tmp/foto.jpg');
  });
}
