/// Ejercicio 01 — permission_handler: Permiso de Cámara
/// Qué: practicar el ciclo completo de un permiso — verificar, solicitar,
/// y manejar la denegación permanente con openAppSettings().
/// Para qué: es el mismo patrón que usarás para pedir la foto de tu
/// dominio en el proyecto de esta semana.
library;

import 'package:material_ui/material_ui.dart';
import 'package:permission_handler/permission_handler.dart';

void main() {
  debugPrint('--- Ejercicio 01: permission_handler Permiso de Cámara ---');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ejercicio 01',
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
  PermissionStatus? _status;

  // PASO 1: verificar el estado sin pedirlo
  // Descomenta las siguientes líneas:
  // Future<void> _checkStatus() async {
  //   final status = await Permission.camera.status;
  //   if (!mounted) return;
  //   setState(() => _status = status);
  // }

  // PASO 2: solicitar el permiso
  // Descomenta las siguientes líneas:
  // Future<void> _requestPermission() async {
  //   final status = await Permission.camera.request();
  //   if (!mounted) return;
  //   setState(() => _status = status);
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 01')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Estado: ${_status?.toString() ?? 'sin verificar'}'),
            const SizedBox(height: 24),
            ElevatedButton(
              // PASO 1: conecta el botón
              onPressed: () => debugPrint('verificar estado'), // Quita esta línea en el PASO 1
              // Descomenta la siguiente línea:
              // onPressed: _checkStatus,
              child: const Text('Verificar estado'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              // PASO 2: conecta el botón
              onPressed: () => debugPrint('solicitar permiso'), // Quita esta línea en el PASO 2
              // Descomenta la siguiente línea:
              // onPressed: _requestPermission,
              child: const Text('Solicitar permiso'),
            ),
            // PASO 3: la salida cuando el sistema ya no muestra el diálogo
            // Descomenta las siguientes líneas:
            // if (_status?.isPermanentlyDenied ?? false)
            //   const ElevatedButton(onPressed: openAppSettings, child: Text('Abrir Ajustes')),
          ],
        ),
      ),
    );
  }
}
