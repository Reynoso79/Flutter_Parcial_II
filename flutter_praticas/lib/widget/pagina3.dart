import 'package:flutter/material.dart';

/// Página 3 como StatefulWidget.
/// Uso de const en el constructor y State privado (_Pagina3State).
class Pagina3 extends StatefulWidget {
  const Pagina3({super.key});

  @override
  State<Pagina3> createState() => _Pagina3State();
}

/// State privado para Pagina3.
/// Por convención se hace privado (prefijo _) y con nombre descriptivo.
class _Pagina3State extends State<Pagina3> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Texto constante; mejora rendimiento porque el widget es inmutable.
        title: const Text('Página 3'),
        // Puedes definir color aquí si lo deseas:
        // backgroundColor: Colors.green,
      ),
      body: const Center(
        child: Text('Contenido de la Página 3'),
      ),
    );
  }
}
