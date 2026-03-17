import 'package:flutter/material.dart';
import 'package:myapp/LasPaginas/mascotas_page.dart';
import 'LasPaginas/home_page.dart';
import 'LasPaginas/productos_page.dart';
import 'LasPaginas/empleados_page.dart';
import 'Las_Paginas/mascotas_page.dart';

void main() => runApp(const BurgerKingApp());

class BurgerKingApp extends StatelessWidget {
  const BurgerKingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Burger King App',
      // Definición de Rutas Nombradas
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/productos': (context) => const ProductosPage(),
        '/empleados': (context) => const EmpleadosPage(),
        '/mascotas': (context) => const MascotasPage(),
      },
      theme: ThemeData(
        primarySwatch: Colors.orange,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
    );
  }
}