// Estos tests fallan hasta que completes los TODOs del repositorio. No los modifiques: sirven para
// cualquier dominio.
import 'package:test/test.dart';

import 'package:domain_modeler_console/services/item_repository.dart';

void main() {
  final repository = ItemRepository();

  test('fetchItems devuelve al menos 4 elementos con id distinto', () async {
    final items = await repository.fetchItems();

    expect(items.length, greaterThanOrEqualTo(4));
    expect(items.map((item) => item.id).toSet(), hasLength(items.length));
  });

  test('findById encuentra un elemento que existe', () async {
    final expected = (await repository.fetchItems()).last;

    final found = await repository.findById(expected.id);

    expect(found?.id, expected.id);
    expect(found?.name, expected.name);
  });

  test('findById devuelve null si el id no existe', () async {
    expect(await repository.findById('no-existe'), isNull);
  });
}
