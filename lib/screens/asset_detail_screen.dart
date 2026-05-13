import 'package:flutter/material.dart';
import '../models/asset.dart';

/// Vista de Detalle de un Bien.
/// 
/// Muestra toda la información de un bien patrimonial específico.
/// Incluye opciones para Editar y Generar Etiqueta.
class AssetDetailScreen extends StatelessWidget {
  const AssetDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // DATO DE EJEMPLO:
    // Creamos un bien ficticio para mostrar en esta vista.
    final asset = Asset(
      id: '1',
      area: 'Sistemas',
      bien: 'Laptop HP ProBook 450 G8',
      codigoPatrimonial: 'PAT-001-2026',
      codigoInterno: 'QR-SYS-001',
      fecha: DateTime.now(),
      estado: 'Bueno',
      ano: 2026,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle del Bien'),
        backgroundColor: Colors.blueAccent,
        actions: [
          // Botón para ir a Editar arriba a la derecha
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              print('Navegar a pantalla de edición');
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Tarjeta de encabezado con el nombre del bien
            Card(
              elevation: 3,
              color: Colors.blue[50],
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    const Icon(Icons.inventory, size: 40, color: Colors.blueAccent),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            asset.bien,
                            style: const TextStyle(
                              fontSize: 20, 
                              fontWeight: FontWeight.bold,
                              color: Colors.blueAccent
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            'Cód. Interno: ${asset.codigoInterno}',
                            style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Sección de Información Detallada
            const Text(
              'Información del Bien',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const Divider(), // Línea divisoria
            
            _buildDetailRow(Icons.business, 'Área:', asset.area),
            _buildDetailRow(Icons.tag, 'Cód. Patrimonial:', asset.codigoPatrimonial),
            _buildDetailRow(Icons.calendar_today, 'Fecha Reg.:', asset.fecha.toString().substring(0, 10)),
            _buildDetailRow(Icons.numbers, 'Año:', asset.ano.toString()),
            _buildDetailRow(Icons.thumbs_up_down, 'Estado:', asset.estado),

            const SizedBox(height: 30),

            // Botón para Generar Etiqueta (PDF)
            ElevatedButton.icon(
              onPressed: () {
                // Aquí simularemos la generación del PDF
                print('Generando PDF de la etiqueta...');
              },
              icon: const Icon(Icons.picture_as_pdf),
              label: const Text(
                'Generar Etiqueta (PDF)', 
                style: TextStyle(fontSize: 18)
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                minimumSize: const Size(double.infinity, 50), // Botón de ancho completo
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Función auxiliar para construir filas de detalle con icono.
  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.blueAccent, size: 24),
          const SizedBox(width: 15),
          SizedBox(
            width: 140, // Ancho fijo para la etiqueta
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}
