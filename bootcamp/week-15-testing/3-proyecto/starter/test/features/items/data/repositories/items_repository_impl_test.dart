// TODO 1: prueba ItemsRepositoryImpl (unit test con mocktail, teorías 01 y 02).
// Simula las dos fuentes de datos: ItemsRemoteDataSource e ItemsLocalDataSource.
// Reemplaza cada `fail` por el test que describe su nombre. Usa datos de tu dominio.

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('con red, devuelve los elementos y los guarda en cache', () async {
    fail('TODO 1a');
  });

  test('sin red, devuelve lo que hay en cache', () async {
    fail('TODO 1b');
  });

  test('sin red y sin cache, deja pasar el error', () async {
    fail('TODO 1c');
  });
}
