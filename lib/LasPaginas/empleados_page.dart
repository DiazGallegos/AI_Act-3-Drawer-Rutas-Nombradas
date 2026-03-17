import 'package:flutter/material.dart';
import 'custom_drawer.dart';

class EmpleadosPage extends StatelessWidget {
  const EmpleadosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nuestro Equipo'), backgroundColor: Colors.orange),
      drawer: const CustomDrawer(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(
              'https://raw.githubusercontent.com/DiazGallegos/imagenes-/refs/heads/main/empleados.jpg',
              width: 200, height: 200, fit: BoxFit.cover,
            ),
            const SizedBox(height: 20),
            const Text('Gestión de Empleados', style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}