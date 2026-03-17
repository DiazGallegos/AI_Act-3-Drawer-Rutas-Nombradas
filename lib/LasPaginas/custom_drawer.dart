import 'package:flutter/material.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  // ====================================================================
  // 🔽 CAMBIA AQUÍ LA IMAGEN Y DATOS FÁCILMENTE 🔽
  // ====================================================================
  static const String urlDelLogo = 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/4.png';
  static const String nombreEmpresa = 'BURGER KING CORP.';
  static const String direccionBK = 'Calle Falsa #123, Col. Centro';
  static const String telefonoBK = '800-BURGER-KING';
  static const String correoBK = 'contacto@burgerking.com';
  // ====================================================================

  @override
  Widget build(BuildContext context) {
    const Color bkRed = Color(0xFFD62300); // Rojo Corporativo

    return Drawer(
      child: Container(
        color: Colors.white,
        child: Column(
          children: [
            // Cabezal Personalizado (Sin Error de Desborde)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 50, 20, 20),
              color: bkRed,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Logo Circular con borde sólido
                  Container(
                    width: 85,
                    height: 85,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3),
                      image: const DecorationImage(
                        fit: BoxFit.contain, // Para que el logo se vea completo
                        image: NetworkImage(urlDelLogo),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  // Nombre de la empresa
                  const Text(
                    nombreEmpresa,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Información de contacto con iconos sólidos
                  _buildInfoLine(Icons.location_on, direccionBK),
                  _buildInfoLine(Icons.phone, telefonoBK),
                  _buildInfoLine(Icons.email, correoBK),
                ],
              ),
            ),
            // Opciones del Menú
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _createItem(context, Icons.home, 'Inicio', '/'),
                  _createItem(context, Icons.restaurant_menu, 'Productos', '/productos'),
                  _createItem(context, Icons.badge, 'Empleados', '/empleados'),
                  _createItem(context, Icons.pets, 'Mascotas', '/mascotas'),
                ],
              ),
            ),
            const Divider(),
            const Padding(
              padding: EdgeInsets.only(bottom: 20),
              child: Text('BK App v2.0', style: TextStyle(color: Colors.grey)),
            ),
          ],
        ),
      ),
    );
  }

  // Widget de línea de información corregido (Iconos sólidos y alineados)
  Widget _buildInfoLine(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 18), // Blanco sólido
          const SizedBox(width: 10), // Espacio limpio
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  ListTile _createItem(BuildContext context, IconData icon, String title, String route) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFFD62300)),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      onTap: () {
        if (ModalRoute.of(context)?.settings.name != route) {
          Navigator.pushNamed(context, route);
        } else {
          Navigator.pop(context);
        }
      },
    );
  }
}