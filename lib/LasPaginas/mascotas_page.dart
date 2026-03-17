import 'package:flutter/material.dart';
import 'custom_drawer.dart';

class MascotasPage extends StatelessWidget {
  const MascotasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pet Friendly'), backgroundColor: Colors.orange),
      drawer: const CustomDrawer(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(
              'https://raw.githubusercontent.com/DiazGallegos/imagenes-/refs/heads/main/mascota.jpg',
              width: 200, height: 200, fit: BoxFit.cover,
            ),
            const SizedBox(height: 20),
            const Text('Sección de Mascotas', style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}