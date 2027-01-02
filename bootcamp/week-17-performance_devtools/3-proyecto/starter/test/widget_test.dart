// Tests de la semana: fallan hasta completar los TODO. No los modifiques.
// Miden trabajo (reconstrucciones, tamaño, repintado), no tiempo: el tiempo se mide en un dispositivo.

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:domain_performance_app/features/items/domain/entities/item.dart';
import 'package:domain_performance_app/features/items/domain/usecases/find_similar_items.dart';
import 'package:domain_performance_app/features/items/presentation/widgets/item_avatar.dart';
import 'package:domain_performance_app/features/items/presentation/widgets/item_card.dart';
import 'package:domain_performance_app/shared/widgets/loading_ring.dart';

import 'pump_app.dart';

void main() {
  testWidgets('TODO 1: marcar un favorito reconstruye solo su tarjeta', (tester) async {
    await pumpApp(tester);
    var rebuilt = 0;
    debugOnRebuildDirtyWidget = (element, builtOnce) {
      if (element.widget is ItemCard) rebuilt++;
    };
    await tester.tap(
      find.descendant(of: find.byType(ItemCard).first, matching: find.byType(IconButton)),
    );
    await tester.pumpAndSettle();
    debugOnRebuildDirtyWidget = null;

    expect(find.descendant(of: find.byType(ItemCard), matching: find.byIcon(Icons.favorite)), findsOneWidget);
    expect(rebuilt, 1);
  });

  testWidgets('TODO 2: la foto se decodifica al tamaño en que se muestra', (tester) async {
    // PNG de 1 x 1: aquí importa el tamaño que se pide, no la imagen.
    final photo = File('${Directory.systemTemp.createTempSync().path}/photo.png')
      ..writeAsBytesSync(base64Decode(
        'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwADhgGAWjR9awAAAABJRU5ErkJggg==',
      ));
    addTearDown(() => photo.parent.deleteSync(recursive: true));
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    for (final radius in [20.0, 32.0]) {
      await tester.pumpWidget(MaterialApp(home: ItemAvatar(photoPath: photo.path, radius: radius)));
      final image = tester.widget<CircleAvatar>(find.byType(CircleAvatar)).backgroundImage;
      expect(image, isA<ResizeImage>());
      final resized = image! as ResizeImage;
      expect(resized.width ?? resized.height, radius * 2 * 3);
    }
  });

  testWidgets('TODO 3: el anillo de carga repinta solo lo suyo', (tester) async {
    final items = await pumpApp(tester, offline: true);
    items.delay = const Duration(seconds: 2);
    await tester.tap(find.byType(ElevatedButton));
    await tester.pump(const Duration(seconds: 1));

    Finder inRing(Type type) =>
        find.descendant(of: find.byType(LoadingRing), matching: find.byType(type));
    expect(inRing(RepaintBoundary), findsOneWidget);
    final painter = tester.widget<CustomPaint>(inRing(CustomPaint)).painter!;
    expect(painter.shouldRepaint(painter), isFalse, reason: 'nada cambió entre los dos');
    await tester.pumpAndSettle();
  });

  group('TODO 4: elementos parecidos', () {
    Item item(int id, String description) => Item(id: '$id', name: 'Elemento $id', description: description);

    test('ordena por parecido y no incluye el propio elemento', () async {
      final items = [item(1, 'casa roja'), item(2, 'zzzzzzzzzzzz'), item(3, 'casa rota'), item(4, 'cama roja')];
      final similar = await const FindSimilarItems()(items.first, items);
      expect(similar.map((i) => i.id), ['3', '4', '2']);
    });

    test('no bloquea el hilo de la interfaz', () async {
      final items = [for (var i = 0; i < 100; i++) item(i, 'texto número $i ' * 10)];
      var attended = false;
      final similar = const FindSimilarItems()(items.first, items);
      Timer.run(() => attended = true);
      await similar;
      expect(attended, isTrue, reason: 'el temporizador no corrió hasta que terminó el cálculo');
    });
  });
}
