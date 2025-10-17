import 'package:flutter/material.dart'; // Importa las herramientas básicas de Flutter para interfaz gráfica
import 'pagina2a.dart'; // Importa la siguiente página a la que se navegará (Pagina2a)


// Definición del widget principal Pagina1
class Pagina1 extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // Retorna la clase que manejará el estado de Pagina1
    return Disenio();
  }
}

// Clase que define el diseño y comportamiento de la página
class Disenio extends State<Pagina1> {

  // Controladores para obtener los valores de los TextField
  final TextEditingController usuario = TextEditingController();
  final TextEditingController password = TextEditingController();


  // Función que se ejecuta al presionar el botón "Aceptar"
  void enviar(){
    final String u = usuario.text; // Obtiene el texto del campo usuario
    final String p = password.text; // Obtiene el texto del campo contraseña
    
    // Navega a la siguiente página (Pagina2a) enviando los datos ingresados
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Pagina2a(
          usuario2 : u,   // Pasa el valor del usuario a la siguiente página
          password2 : p,  // Pasa el valor del password a la siguiente página
        ),
      ),
    );
  }

  // Método que construye la interfaz visual
  @override
  Widget build(BuildContext context) {
    return Scaffold( // Estructura base de la pantalla
      appBar: AppBar(
        title: Text("Login"), // Título de la barra superior
        backgroundColor: Colors.blue, // Color de fondo de la AppBar
        foregroundColor: Colors.white, // Color del texto del título
      ),
      body: Padding(
        padding:EdgeInsets.all(15), // Espaciado interno de 15px en todos los lados
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Centra verticalmente los elementos
          crossAxisAlignment: CrossAxisAlignment.center, // Centra horizontalmente los elementos
          children: [
            Center(
              child: Text(
                "Inicio de Sesión", // Título en el cuerpo de la pantalla
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold), // Estilo del texto
              ),
            ),
            SizedBox(
              height: 20, // Espacio vertical entre el texto y el siguiente widget
            ),
            TextField(
              controller: usuario, // Controlador para capturar el texto ingresado
              decoration: InputDecoration(
                labelText: "Usuario", // Texto que aparece sobre el campo
                border: OutlineInputBorder(), // Borde visible del campo de texto
              ),
            ),
            SizedBox(height: 15), // Espacio entre los campos de texto
            TextField(
              controller: password, // Controlador del campo de contraseña
              obscureText: true, // Oculta el texto con puntos para mayor seguridad
              decoration: InputDecoration(
                labelText: "Password", // Texto sobre el campo
                border: OutlineInputBorder(), // Borde visible del campo
              ),
            ),
            SizedBox(height: 20), // Espacio antes del botón
            SizedBox(
              width: double.infinity, // Hace que el botón ocupe todo el ancho disponible
              child: ElevatedButton(
                onPressed: enviar, // Llama a la función enviar() al presionar el botón
                child: Text("Aceptar"), // Texto del botón
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue, // Color de fondo del botón
                  foregroundColor: Colors.white, // Color del texto del botón
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
