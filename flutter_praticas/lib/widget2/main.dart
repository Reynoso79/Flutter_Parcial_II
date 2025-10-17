import 'package:flutter/material.dart';
import 'package:flutter_praticas/widget2/pagina1.dart';

// -------------------------------------------------------------
// 1. Función principal 'main'
// -------------------------------------------------------------
// Es el punto de entrada de la aplicación Flutter.
// La función runApp() inicia la app y dibuja el widget raíz en pantalla.
void main() {
  runApp(const MyApp());
}

// -------------------------------------------------------------
// 2. El widget raíz 'MyApp'
// -------------------------------------------------------------
// Es un StatelessWidget, lo que significa que no cambia su estado.
// Representa la estructura base de toda la aplicación.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // -------------------------------------------------------------
    // 3. El widget 'MaterialApp'
    // -------------------------------------------------------------
    // Proporciona la estructura general de la app, como temas, rutas
    // y configuración del estilo Material Design.
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Oculta la etiqueta "Debug" en la esquina superior derecha.
      home: Pagina1(), // 4. Define la pantalla inicial que se mostrará al iniciar la app.
    );
  }
}
