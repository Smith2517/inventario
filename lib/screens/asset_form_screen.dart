import 'package:flutter/material.dart';

/// Vista de Formulario para Registrar o Editar un Bien.
/// 
/// Esta pantalla contiene los campos necesarios para ingresar la información
/// de un bien patrimonial. No contiene validaciones aún, como solicitaste.
class AssetFormScreen extends StatefulWidget {
  const AssetFormScreen({super.key});

  @override
  State<AssetFormScreen> createState() => _AssetFormScreenState();
}

class _AssetFormScreenState extends State<AssetFormScreen> {
  // CONTROLADORES:
  // Sirven para obtener el texto de los campos o poner texto en ellos.
  final _areaController = TextEditingController();
  final _bienController = TextEditingController();
  final _codigoPatrimonialController = TextEditingController();
  final _codigoInternoController = TextEditingController();
  final _fechaController = TextEditingController();
  final _anoController = TextEditingController();

  String _estadoSeleccionado = 'Bueno'; // Valor por defecto para el menú desplegable

  @override
  void dispose() {
    // Es una buena práctica liberar los controladores cuando ya no se usan
    _areaController.dispose();
    _bienController.dispose();
    _codigoPatrimonialController.dispose();
    _codigoInternoController.dispose();
    _fechaController.dispose();
    _anoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registrar / Editar Bien'),
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Campo: Área
            TextField(
              controller: _areaController,
              decoration: const InputDecoration(
                labelText: 'Área',
                hintText: 'Ej. Sistemas, Contabilidad',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.business),
              ),
            ),
            const SizedBox(height: 15),

            // Campo: Bien (Descripción)
            TextField(
              controller: _bienController,
              decoration: const InputDecoration(
                labelText: 'Bien (Descripción)',
                hintText: 'Ej. Laptop HP, Silla Giratoria',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.inventory),
              ),
            ),
            const SizedBox(height: 15),

            // Campo: Código Patrimonial
            TextField(
              controller: _codigoPatrimonialController,
              decoration: const InputDecoration(
                labelText: 'Código Patrimonial',
                hintText: 'Código oficial asignado',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.tag),
              ),
            ),
            const SizedBox(height: 15),

            // Campo: Código Interno (QR/Barra)
            TextField(
              controller: _codigoInternoController,
              decoration: InputDecoration(
                labelText: 'Código Interno (QR / Barra)',
                hintText: 'Código que se lee con la cámara',
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.qr_code),
                // Icono al final del campo para simular que abre la cámara
                suffixIcon: IconButton(
                  icon: const Icon(Icons.camera_alt),
                  onPressed: () {
                    print('Simulando abrir cámara para llenar este campo');
                  },
                ),
              ),
            ),
            const SizedBox(height: 15),

            // Campo: Fecha
            TextField(
              controller: _fechaController,
              decoration: const InputDecoration(
                labelText: 'Fecha',
                hintText: 'AA-MM-DD',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.calendar_today),
              ),
              keyboardType: TextInputType.datetime,
            ),
            const SizedBox(height: 15),

            // Campo: Año
            TextField(
              controller: _anoController,
              decoration: const InputDecoration(
                labelText: 'Año',
                hintText: 'Ej. 2026',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.numbers),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),

            // Campo: Estado (Usamos un menú desplegable/Dropdown)
            const Text(
              'Estado del Bien:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 5),
            DropdownButtonFormField<String>(
              value: _estadoSeleccionado,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.thumbs_up_down),
              ),
              items: <String>['Bueno', 'Regular', 'Malo']
                  .map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (String? nuevoValor) {
                setState(() {
                  _estadoSeleccionado = nuevoValor!;
                });
              },
            ),
            const SizedBox(height: 30),

            // Botón de Guardar
            ElevatedButton.icon(
              onPressed: () {
                // Aquí irá la acción para enviar datos a PHP
                print('Datos ingresados listos para procesar');
              },
              icon: const Icon(Icons.save),
              label: const Text('Guardar Bien', style: TextStyle(fontSize: 18)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
