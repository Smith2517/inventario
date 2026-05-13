import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'asset_list_screen.dart';
import 'offices_screen.dart';
import 'users_screen.dart';

/// Pantalla de Dashboard Principal.
/// 
/// Desde aquí se accede a todas las áreas del sistema.
/// Hecho con un diseño de cuadrícula (Grid) para que sea visual y moderno.

class DashboardScreen extends StatelessWidget {
  @Preview()
  const DashboardScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SISTEMA DE INVENTARIO', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 24, 53, 221),
        foregroundColor: const Color.fromARGB(255, 255, 255, 255),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(15)),
        ), 
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ClipRRect(borderRadius: BorderRadius.circular(15),
            
          child: Image.asset(
          'assets/images/LOGO COMPLETO.png',
          height: 100,
          width: double.infinity,
          fit: BoxFit.contain,
        ),
      ),

      const SizedBox(height: 20),
     
      buildMenuCard(
          context: context,
          title: 'Almacén',
          icon: Icons.inventory,
          color: Colors.blue,

          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const AssetListScreen(),
              ),
            );
          },
        ),
        buildMenuCard(
          context: context,
          title: 'Oficinas',
          icon: Icons.business,
          color: Colors.orange,

          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const OfficesScreen(),
              ),
            );
          },
        ),
        buildMenuCard(
          context: context,
          title: 'Usuarios',
          icon: Icons.people,
          color: Colors.green,

          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const UsersScreen(),
              ),
            );
          },
        ),
        buildMenuCard(
          context: context,
          title: 'Reportes',
          icon: Icons.bar_chart,
          color: Colors.purple,

          onTap: () {
            print("Navegar a Reportes");
          },
        ),
        buildMenuCard(
          context: context,
          title: 'Configuración',
          icon: Icons.settings,
          color: Colors.grey,

          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const AssetListScreen(),
              ),
            );
          },
        ),
        buildMenuCard(
          context: context,
          title: 'Perfil',
          icon: Icons.person,
          color: Colors.teal,

          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const AssetListScreen(),
              ),
            );
          },
        ),

        ],
      ),
      ),
    );
  }

Widget buildMenuCard({
  required BuildContext context,
  required String title,
  required IconData icon,
  required Color color,
  required VoidCallback onTap,
}) {

  return Center(
    child: Container(

      width: MediaQuery.of(context).size.width * 0.85,

      margin: const EdgeInsets.only(bottom: 10),

      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),

      child: ListTile(

        leading: Icon(
          icon,
          color: Colors.white,
          size: 25,
        ),

        title: Text(
          title,

          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        onTap: onTap,
      ),
    ),
  );
}
}
