import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'firebase_options.dart';

Future<void> main() async {
  // Asegura que Flutter inicialice correctamente antes de usar plugins nativos.
  WidgetsFlutterBinding.ensureInitialized();

  try {
    // Inicializa Firebase usando la configuración generada por FlutterFire.
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    runApp(const ProviderScope(child: OrientaPlusApp()));
  } catch (e, stackTrace) {
    // Captura errores críticos de arranque.
    debugPrint('Error al inicializar la aplicación: $e');
    debugPrintStack(stackTrace: stackTrace);

    runApp(
      const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          body: Center(
            child: Text(
              'Ocurrió un error al iniciar OrientaPlus.',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}