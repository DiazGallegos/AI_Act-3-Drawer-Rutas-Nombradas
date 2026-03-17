import 'package:flutter/material.dart';
import 'custom_drawer.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Burger King Home')),
      drawer: const CustomDrawer(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(
              'https://raw.githubusercontent.com/DiazGallegos/imagenes-/refs/heads/main/kingg.jpg', // Imagen desde GitHub
              width: 200,
              height: 200,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 20),
            const Text('Bienvenidos a la App Oficial', style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}