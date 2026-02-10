import 'package:flutter/material.dart';

void main() => runApp(AppLibros());

class AppLibros extends StatelessWidget {
  const AppLibros({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Libros",
      home: Lecturas(),
    );
  }
}// fin clase AppLibros

class Lecturas extends StatelessWidget {
  const Lecturas({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Libreria Roldan"),
        backgroundColor: const Color.fromARGB(255, 250, 197, 215),
        actions: [
          Icon(Icons.book),
          Icon(Icons.flight),
        ],
      ),
      drawer: Drawer(),

      body: Center(
        child: Column(
        mainAxisAlignment: MainAxisAlignment.center, // Centra la tarjeta verticalmente
        children: [
        Card(
          color: Colors.black, // Fondo negro solicitado
        elevation: 8,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          width: 300, // Ancho fijo opcional para mejor estética
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min, // Ajusta el alto al contenido
            children: [
              const CircleAvatar(
                radius: 45,
                backgroundImage: NetworkImage(
                  'https://raw.githubusercontent.com/RoldanOrtega/IAMoviles-Act5-appBarCard-Gpo-6I/refs/heads/main/andy.jpg',
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Andrea Roldan',
                style: TextStyle(
                  color: Color(0xFFFFB6C1), // Rosa claro
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Administradora (Creadora)',
                style: TextStyle(
                  color: Color(0xFFFFD1DC), // Rosa claro secundario
                  fontSize: 16,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ),
      ),
    ],
  ),
)
    );
  }
}// fin clase Libreria Roldan