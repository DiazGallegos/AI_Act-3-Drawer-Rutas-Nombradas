Navegación: Configura rutas nombradas (initialRoute: '/') para las páginas: Inicio (/), Productos (/productos), Empleados (/empleados) y Mascotas (/mascotas).

Drawer Personalizado (Sin Errores):

Crea un Drawer con un cabezal manual (no uses UserAccountsDrawerHeader para evitar errores de desborde).

El cabezal debe tener un fondo rojo corporativo (#D62300).

Incluye un logo circular blanco (90x90) con una imagen de red (usa una de un Charmander como placeholder).

Debajo del logo, muestra el nombre 'BURGER KING CORP.' en negrita blanca.

Agrega tres líneas de contacto debajo del nombre (Dirección: Calle Falsa #123, Teléfono: 800-BURGER, Correo: contacto@bk.com) usando iconos sólidos blancos y un SizedBox de 10px para separar el icono del texto.

Opciones del Menú:

Usa ListTile con iconos (home, restaurant, badge, pets) en color rojo para navegar a las rutas correspondientes.

Diseño de Páginas:

Cada página debe tener un AppBar naranja.

En el body, muestra una imagen de GitHub centrada de 200x200 píxeles con bordes redondeados (ClipRRect) y un texto descriptivo debajo.

Estilo: Asegura que el texto de contacto en el Drawer no cause 'Bottom Overflow' usando MainAxisSize.min y un diseño limpio."
