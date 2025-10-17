import 'package:flutter/material.dart';

class Pagina2a extends StatefulWidget {
  final String usuario2;
  final String password2;

  const Pagina2a({
    super.key,
    required this.usuario2,
    required this.password2,
  });

  @override
  State<Pagina2a> createState() {
    return Otra();
  }
}

class Otra extends State<Pagina2a> {  // Clase que define el estado para el widget Pagina2a
  @override
  Widget build(BuildContext context) {  // Método que construye la interfaz visual
    return Scaffold(  // Estructura base de la pantalla (con AppBar y body)
      appBar: AppBar(
        title: Text("Bienvenido"), // Título de la barra superior
        backgroundColor: Colors.green, // Color de fondo del AppBar
        foregroundColor: Colors.white, // Color del texto y los íconos en el AppBar
      ),
      body: Center( // Centra el contenido dentro de la pantalla
        child: Padding(
          padding: const EdgeInsets.all(20.0), // Margen interno de 20 píxeles alrededor del contenido
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // Centra los elementos verticalmente
            children: [
              Text(
                "¡Hola, ${widget.usuario2}!", // Muestra el nombre del usuario recibido desde Pagina2a
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold), // Estilo del texto (tamaño y negrita)
              ),
              SizedBox(height: 15), // Espacio vertical entre los textos
              Text(
                "Tu contraseña es: ${widget.password2}", // Muestra la contraseña recibida desde Pagina2a
                style: TextStyle(fontSize: 18), // Estilo del texto (tamaño)
              ),
            ],
          ),
        ),
      ),
    );
  }
}
