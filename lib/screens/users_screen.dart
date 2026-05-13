import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';

/// Vista para la gestión de Usuarios.
/// 
/// Permite listar los usuarios y registrar nuevos asignando un cargo.
/// No contiene validaciones ni conexión a base de datos.
class UsersScreen extends StatelessWidget {
  @Preview()
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // DATOS DE EJEMPLO:
    final List<Map<String, String>> dummyUsers = [
      {'nombre': 'Juan Perez', 'usuario': 'jperez', 'cargo': 'Administrador'},
      {'nombre': 'Maria Lopez', 'usuario': 'mlopez', 'cargo': 'Asistente de Almacén'},
      {'nombre': 'Carlos Gomez', 'usuario': 'cgomez', 'cargo': 'Operador / Auditor'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestión de Usuarios', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white)),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(15)),
        ),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: dummyUsers.length,
        itemBuilder: (context, index) {
          final user = dummyUsers[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.green,
                child: Icon(Icons.person, color: Colors.white),
              ),
              title: Text(
                user['nombre']!, 
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)
              ),
              subtitle: Text('Usuario: ${user['usuario']}', style: TextStyle(fontSize: 9),),
              trailing: Chip(
                label: Text(
                  user['cargo']!,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 10),
                ),
                backgroundColor: Colors.green[100],
              ),
            ),
          );
        },
      ),
      // Botón flotante para agregar nuevo usuario
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAddUserDialog(context);
        },
        backgroundColor: Colors.green,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }


  /// Función auxiliar para mostrar un diálogo para registrar usuario
  void _showAddUserDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
       return AlertDialog(

  title: const Text(
    'Registrar Nuevo Usuario',
    style: TextStyle(
      fontWeight: FontWeight.bold,
    ),
  ),

  content: SizedBox(

    width: MediaQuery.of(context).size.width * 0.9,

    child: SingleChildScrollView(

      child: Column(
        mainAxisSize: MainAxisSize.min,

        children: [

          // NOMBRE
          TextField(
            decoration: InputDecoration(
              labelText: 'Nombre Completo',

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),

              isDense: true,

              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
            ),
          ),

          const SizedBox(height: 15),

          // USUARIO
          TextField(
            decoration: InputDecoration(
              labelText: 'Nombre de Usuario',

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),

              isDense: true,

              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
            ),
          ),

          const SizedBox(height: 15),

          // CONTRASEÑA
          TextField(
            obscureText: true,

            decoration: InputDecoration(
              labelText: 'Contraseña',

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),

              isDense: true,

              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),

              prefixIcon: const Icon(
                Icons.lock,
                size: 18,
              ),
            ),
          ),

          const SizedBox(height: 15),

          // ROL
          DropdownButtonFormField<String>(

            decoration: InputDecoration(
              labelText: 'Cargo / Rol',

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),

              isDense: true,

              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
            ),

            items: const [

              DropdownMenuItem(
                value: 'Administrador',
                child: Text('Administrador'),
              ),

              DropdownMenuItem(
                value: 'Supervisor',
                child: Text('Supervisor'),
              ),

              DropdownMenuItem(
                value: 'Almacén',
                child: Text('Almacén'),
              ),

            ],

            onChanged: (value) {

            },
          ),
        ],
      ),
    ),
  ),

  actions: [

    TextButton(
      onPressed: () => Navigator.pop(context),
      style: TextButton.styleFrom(
        foregroundColor: Colors.red,
      ),
      child: const Text('Cancelar'),
      
    ),

    ElevatedButton(

      onPressed: () {

        print('Guardando nuevo usuario...');

        Navigator.pop(context);
      },

      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
     

      child: const Text('Guardar'),
    ),
  ],
);
      },
    );
  }
}
