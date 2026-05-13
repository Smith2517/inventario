import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import '../models/asset.dart';
import 'asset_detail_screen.dart';
import 'asset_form_screen.dart';

/// Vista que muestra la lista de bienes patrimoniales.
/// 
/// Esta pantalla es puramente visual por ahora. Muestra una lista de ejemplo
/// para que puedas ver cómo se estructuran los datos y puedas modificar el diseño.
class AssetListScreen extends StatelessWidget {
  @Preview()
  const AssetListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // DATOS DE EJEMPLO:
    // Aquí creamos una lista ficticia de bienes para que la pantalla no esté vacía.
    // Cuando conectes el backend (PHP), estos datos vendrán de tu base de datos.
    final List<Asset> dummyAssets = [
      Asset(
        id: '1',
        area: 'Sistemas',
        bien: 'Laptop HP ProBook',
        codigoPatrimonial: 'PAT-001',
        codigoInterno: 'QR-001',
        fecha: DateTime.now(),
        estado: 'Bueno',
        ano: 2026,
      ),
      Asset(
        id: '2',
        area: 'Contabilidad',
        bien: 'Escritorio de Madera',
        codigoPatrimonial: 'PAT-002',
        codigoInterno: 'QR-002',
        fecha: DateTime.now(),
        estado: 'Regular',
        ano: 2025,
      ),
      Asset(
        id: '3',
        area: 'Logística',
        bien: 'Impresora Epson L3210',
        codigoPatrimonial: 'PAT-003',
        codigoInterno: 'QR-003',
        fecha: DateTime.now(),
        estado: 'Malo',
        ano: 2024,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Inventario de Bienes', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white)),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(15)),
        ), 
        backgroundColor: Colors.blueAccent, // Puedes cambiar el color aquí
        foregroundColor: Colors.white,
        actions: [
          // Botón de búsqueda (icono arriba a la derecha)
          IconButton(
            icon: const Icon(Icons.search),
            iconSize: 20,
            color: Colors.white,
            onPressed: () {
              // Aquí irá la lógica para buscar cuando esté listo
            },
          ),
        ],
      ),
      // ListView.builder es ideal para listas largas o dinámicas
      body: ListView.builder(
        itemCount: dummyAssets.length,
        itemBuilder: (context, index) {
          final asset = dummyAssets[index];
          
          // Cada bien se muestra dentro de una tarjeta (Card)
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            elevation: 2, // Sombra de la tarjeta
            child: ListTile(
              // Título: Nombre del bien
              title: Text(
                asset.bien, 
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              // Subtítulo: Información secundaria
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 5),
                  Text('Área: ${asset.area}'),
                  Text('Cód. Patrimonial: ${asset.codigoPatrimonial}'),
                  Text('Año: ${asset.ano}'),
                ],
              ),
              // Lado derecho: Etiqueta de estado
              trailing: _buildEstadoChip(asset.estado),
              // Acción al tocar el elemento
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AssetDetailScreen()),
                );
              },
            ),
          );
        },
      ),
      // Botón flotante para Escanear
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AssetFormScreen()),
          );
        },
        label: const Text('Escanear QR / Barra', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),),
        icon: const Icon(Icons.qr_code_scanner, color: Colors.white,),
        
        backgroundColor: Colors.blueAccent, // Color del botón flotante
      ),
    );
  }

  /// Función auxiliar para crear la etiqueta de estado con diferentes colores.
  /// Esto ayuda a mantener el código del `build` más limpio.
  Widget _buildEstadoChip(String estado) {
    Color textColor = Colors.white;
    Color bgColor = Colors.grey;

    // Cambiamos el color según el estado
    if (estado == 'Bueno') {
      bgColor = Colors.green;
    } else if (estado == 'Regular') {
      bgColor = Colors.orange;
    } else if (estado == 'Malo') {
      bgColor = Colors.red;
    }

    return Chip(
      label: Text(
        estado,
        style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
      ),
      backgroundColor: bgColor,
    );
  }
}
