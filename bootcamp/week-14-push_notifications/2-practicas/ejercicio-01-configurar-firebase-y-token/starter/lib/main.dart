/// Ejercicio 01 — Configurar Firebase y Registrar el Dispositivo
/// Qué: conectar la app con tu proyecto de Firebase y obtener el FID, el
/// identificador de esta instalación.
/// Para qué: sin ese identificador, un backend no tiene a quién enviarle un
/// mensaje.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
// ============================================
// PASO 1: importar Firebase (antes corre `flutterfire configure`)
// ============================================
// Descomenta las siguientes líneas:
// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ============================================
  // PASO 1: inicializar Firebase antes de runApp()
  // ============================================
  // Descomenta la siguiente línea:
  // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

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
  StreamSubscription<String>? _subscription;
  String _status = 'Sin registrar';

  void _show(String text) => setState(() => _status = text);

  @override
  void initState() {
    super.initState();
    // ============================================
    // PASO 2: escuchar el FID
    // ============================================
    // Descomenta las siguientes líneas:
    // _subscription = FirebaseMessaging.instance.onRegistered.listen((fid) {
      /// Con el FID se le puede escribir a este dispositivo: nunca va al log de release.
    //   if (kDebugMode) debugPrint('FID: $fid');
    //   _show(fid);
    // });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  // ============================================
  // PASO 3: pedir el permiso y registrar el dispositivo
  // ============================================
  // Descomenta las siguientes líneas:
  // Future<void> _register() async {
  //   final settings = await FirebaseMessaging.instance.requestPermission();
  //   if (!mounted) return;
  //   if (settings.authorizationStatus != AuthorizationStatus.authorized) {
  //     _show('Permiso de notificaciones denegado');
  //     return;
  //   }
  //   await FirebaseMessaging.instance.register();
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 01')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SelectableText(_status, textAlign: TextAlign.center),
              const SizedBox(height: 24),
              ElevatedButton(
                // PASO 3: conecta el botón con _register
                onPressed: () => _show(kDebugMode ? 'Completa el PASO 3' : ''), // Quita esta línea al completar el PASO 3
                // Descomenta la siguiente línea:
                // onPressed: _register,
                child: const Text('Registrar dispositivo'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
