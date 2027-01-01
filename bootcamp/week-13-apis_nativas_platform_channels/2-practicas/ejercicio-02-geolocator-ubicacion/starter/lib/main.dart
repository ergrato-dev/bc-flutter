/// Ejercicio 02 — geolocator: Ubicación Actual
/// Qué: practicar el patrón check → request → actuar con la API propia de
/// permisos de geolocator (LocationPermission, distinta a PermissionStatus
/// de permission_handler), y obtener la posición actual del dispositivo.
/// Para qué: el mismo patrón general del ejercicio 01, aplicado a un
/// plugin distinto.
library;

import 'package:material_ui/material_ui.dart';
// PASO 1: importa geolocator
// Descomenta la siguiente línea:
// import 'package:geolocator/geolocator.dart';

void main() {
  debugPrint('--- Ejercicio 02: geolocator Ubicación Actual ---');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ejercicio 02',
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
  String _status = 'sin consultar';

  // PASO 1: permiso de ubicación (API propia de geolocator)
  // Descomenta las siguientes líneas:
  // Future<bool> _ensurePermission() async {
  //   var permission = await Geolocator.checkPermission();
  //   if (permission == LocationPermission.denied) {
  //     permission = await Geolocator.requestPermission();
  //   }
  //   return permission == LocationPermission.always || permission == LocationPermission.whileInUse;
  // }

  // PASO 2: el servicio de ubicación del dispositivo
  // Descomenta la siguiente línea:
  // Future<bool> _ensureServiceEnabled() => Geolocator.isLocationServiceEnabled();

  // PASO 3: obtener la posición actual
  // Descomenta las siguientes líneas:
  // Future<String> _readLocation() async {
  //   if (!await _ensurePermission()) return 'Permiso de ubicación denegado';
  //   if (!await _ensureServiceEnabled()) return 'Activa la ubicación del dispositivo';
  //   final position = await Geolocator.getCurrentPosition(
  //     locationSettings: const LocationSettings(accuracy: LocationAccuracy.medium),
  //   );
  //   return 'lat: ${position.latitude}, lng: ${position.longitude}';
  // }
  //
  // Future<void> _getLocation() async {
  //   final status = await _readLocation();
  //   if (!mounted) return;
  //   setState(() => _status = status);
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 02')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_status),
            const SizedBox(height: 24),
            ElevatedButton(
              // PASO 3: conecta el botón
              onPressed: () => setState(() => _status = 'sin conectar'), // Quita esta línea en el PASO 3
              // Descomenta la siguiente línea:
              // onPressed: _getLocation,
              child: const Text('Obtener ubicación'),
            ),
          ],
        ),
      ),
    );
  }
}
