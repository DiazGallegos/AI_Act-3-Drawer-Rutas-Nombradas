import 'package:flutter/material.dart';
import 'custom_drawer.dart';

class ProductosPage extends StatelessWidget {
  const ProductosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nuestros Productos'), backgroundColor: Colors.orange),
      drawer: const CustomDrawer(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(
              'https://raw.githubusercontent.com/DiazGallegos/imagenes-/refs/heads/main/productos.jpg',
              width: 200, height: 200, fit: BoxFit.cover,
            ),
            const SizedBox(height: 20),
            const Text('Menú de Hamburguesas', style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}