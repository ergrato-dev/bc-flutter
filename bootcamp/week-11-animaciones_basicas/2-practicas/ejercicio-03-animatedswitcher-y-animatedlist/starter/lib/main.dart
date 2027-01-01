/// Ejercicio 03 — AnimatedSwitcher y AnimatedList
/// Qué: practicar la transición animada entre estados distintos y la
/// inserción/eliminación animada de elementos de una lista.
/// Para qué: es el mismo patrón que usarás en la pantalla de items y en la
/// lista de favoritos del proyecto de esta semana.
library;

import 'package:material_ui/material_ui.dart';

void main() {
  debugPrint('--- Ejercicio 03: AnimatedSwitcher y AnimatedList ---');
  runApp(const MyApp());
}

enum ViewState { loading, error, loaded }

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ejercicio 03',
      theme: ThemeData(colorSchemeSeed: const Color(0xFF0175C2)),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  ViewState _state = ViewState.loading;
  final List<String> _favorites = ['Elemento 1', 'Elemento 2'];
  int _created = 2;

  // PASO 2: la llave que da acceso al estado de la lista
  // Descomenta la siguiente línea:
  // final _listKey = GlobalKey<AnimatedListState>();

  // PASO 3: insertar y eliminar con animación
  // Descomenta las siguientes líneas:
  // void _addFavorite(String name) {
  //   _favorites.add(name);
  //   _listKey.currentState?.insertItem(_favorites.length - 1);
  // }
  //
  // void _removeFavorite(int index) {
  //   final removed = _favorites.removeAt(index);
  //   _listKey.currentState?.removeItem(
  //     index,
  //     (context, animation) => SizeTransition(
  //       sizeFactor: animation,
  //       child: ListTile(title: Text(removed)),
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 03')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Wrap(
              spacing: 8,
              children: [
                ElevatedButton(
                  onPressed: () => setState(() => _state = ViewState.loading),
                  child: const Text('Cargando'),
                ),
                ElevatedButton(
                  onPressed: () => setState(() => _state = ViewState.error),
                  child: const Text('Error'),
                ),
                ElevatedButton(
                  onPressed: () => setState(() => _state = ViewState.loaded),
                  child: const Text('Listo'),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 64,
            child: Center(
              // PASO 1: el mismo switch, dentro de un AnimatedSwitcher
              // Descomenta las siguientes líneas:
              // child: AnimatedSwitcher(
              //   duration: const Duration(milliseconds: 300),
                child: switch (_state) {
                  ViewState.loading => const CircularProgressIndicator(key: ValueKey('loading')),
                  ViewState.error => const Text('Error al cargar', key: ValueKey('error')),
                  ViewState.loaded => const Icon(Icons.check_circle, size: 48, key: ValueKey('loaded')),
                },
              // Descomenta la siguiente línea:
              // ),
            ),
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ElevatedButton(
              // PASO 3: agrega a través de la lista animada
              onPressed: () => setState(() => _favorites.add('Elemento ${++_created}')), // Quita esta línea en el PASO 3
              // Descomenta la siguiente línea:
              // onPressed: () => _addFavorite('Elemento ${++_created}'),
              child: const Text('Agregar favorito'),
            ),
          ),
          Expanded(
            // PASO 2: cada fila entra y sale con una animación
            child: ListView.builder( // Quita esta línea en el PASO 2
              itemCount: _favorites.length, // Quita esta línea en el PASO 2
              itemBuilder: (context, index) => ListTile( // Quita esta línea en el PASO 2
            // Descomenta las siguientes líneas:
            // child: AnimatedList(
            //   key: _listKey,
            //   initialItemCount: _favorites.length,
            //   itemBuilder: (context, index, animation) => SizeTransition(
            //     sizeFactor: animation,
            //     child: ListTile(
                title: Text(_favorites[index]),
                trailing: IconButton(
                  icon: const Icon(Icons.remove_circle_outline),
                  // PASO 3: quita a través de la lista animada
                  onPressed: () => setState(() => _favorites.removeAt(index)), // Quita esta línea en el PASO 3
                  // Descomenta la siguiente línea:
                  // onPressed: () => _removeFavorite(index),
                ),
              ),
            // Descomenta la siguiente línea:
            // ),
            ),
          ),
        ],
      ),
    );
  }
}
