import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';

/// Vista para la gestión de Oficinas.
/// 
/// Permite listar las oficinas existentes y registrar nuevas mediante un diálogo.
/// No contiene validaciones ni conexión a base de datos.
class OfficesScreen extends StatelessWidget {
  @Preview()
  const OfficesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // DATOS DE EJEMPLO:
    final List<Map<String, String>> dummyOffices = [
      {'nombre': 'Sistemas', 'piso': 'Piso 3', 'responsable': 'Ing. Juan Perez'},
      {'nombre': 'Contabilidad', 'piso': 'Piso 2', 'responsable': 'Lic. Maria Lopez'},
      {'nombre': 'Logística', 'piso': 'Piso 1', 'responsable': 'Sr. Carlos Gomez'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestión de Oficinas', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white),),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(15)),
        ),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: dummyOffices.length,
        itemBuilder: (context, index) {
          final office = dummyOffices[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: ListTile(
              leading: const Icon(Icons.business, color: Colors.orange, size: 30),
              title: Text(
                office['nombre']!, 
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)
              ),
              subtitle: Text('${office['piso']} - Resp: ${office['responsable']}'),
              trailing: IconButton(
                icon: const Icon(Icons.edit, color: Colors.blue),
                onPressed: () {
                  print('Editar oficina: ${office['nombre']}');
                },
              ),
            ),
          );
        },
      ),
      // Botón flotante para agregar nueva oficina
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAddOfficeDialog(context);
        },
        backgroundColor: Colors.orange,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  /// Función auxiliar para mostrar un diálogo flotante para registrar oficina
  void _showAddOfficeDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Registrar Nueva Oficina'),

          content: SizedBox(
            width: MediaQuery.of(context).size.width * 0.9,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // NOMBRE DE LA OFICINA
                  TextField(
                    decoration: InputDecoration(
                      labelText: 'Nombre de la Oficina',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10
                      ),

                    ),
                  ),
                  const SizedBox(height: 15),

                  // UBICACIÓN
                  TextField(
                    decoration: InputDecoration(
                      labelText: 'Ubicación / Piso',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10
                      ),

                    ),
                  ),
                  const SizedBox(height: 15),

                  // Responsable
                  TextField(
                    decoration: InputDecoration(
                      labelText: 'Responsable',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10
                      ),

                    ),
                  ),
                  const SizedBox(height: 15),
                ]
            )
          ),
          ),
          
          actions: [
              TextButton(
              onPressed: () => Navigator.pop(context),
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              

              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                print('Guardando nueva oficina...');
                Navigator.pop(context); // Cierra el diálogo
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: Colors.white),
              child: const Text('Guardar'),
            ),
          ],
        );
      },
    );
  }
}
