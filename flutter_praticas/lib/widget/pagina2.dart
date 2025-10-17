import 'package:flutter/material.dart';
import 'package:flutter_praticas/widget/pagina3.dart'; // Importa la página destino (Pagina3)

/* 
  Pagina2 es un StatefulWidget porque su estado (aunque ahora no cambie) puede modificarse.
  Mantenerlo como Stateful permite añadir funcionalidades dinámicas después.
*/
class Pagina2 extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return disenio(); // Crea la instancia del State asociado (clase 'disenio')
  }
}

/*
  Clase que contiene la implementación del estado de Pagina2.
  Nota: por convención de Dart/Flutter, el nombre de la clase State suele comenzar con mayúscula
  (p. ej. Disenio). Aquí mantengo tu nombre original para no cambiar la estructura.
*/
class disenio extends State<Pagina2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Pagina 2"),        // Título que aparece en la barra superior
        backgroundColor: Colors.blue,   // Color de fondo de la AppBar
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center, // Centra verticalmente los hijos
        crossAxisAlignment: CrossAxisAlignment.center, // Centra horizontalmente los hijos
        children: [
          Center(
            child: Text("Pagina 2"), // Texto simple en el centro
          ),
          SizedBox(
            height: 20, // Espacio vertical entre widgets
          ),
          SizedBox(
            width: double.infinity, // Botón ocupa todo el ancho disponible
            child: ElevatedButton(
              onPressed: () {
                // Al presionar, se navega a Pagina3 usando una ruta construída (MaterialPageRoute)
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Pagina3(),
                  ),
                );
              },
              child: Text("aceptar"), // Texto del botón
            ),
          )
        ],
      ),
    );
  }
}
