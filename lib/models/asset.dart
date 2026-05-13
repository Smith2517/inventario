/// Modelo de datos para representar un Bien Patrimonial.
/// 
/// Este modelo se utiliza para estructurar la información de los bienes
/// y poder pasarla fácilmente entre las pantallas (vistas).
/// No contiene lógica de base de datos ni validaciones aún.
class Asset {
  /// Identificador único del bien (puede ser auto-generado o el código interno)
  final String id;
  
  /// Área a la que pertenece el bien (ej. Contabilidad, Sistemas)
  final String area;
  
  /// Nombre o descripción del bien (ej. Laptop HP, Silla Giratoria)
  final String bien;
  
  /// Código oficial asignado por la empresa o estado
  final String codigoPatrimonial;
  
  /// Código interno usado para el código de barras o QR
  final String codigoInterno;
  
  /// Fecha de registro o de adquisición
  final DateTime fecha;
  
  /// Estado actual del bien (ej. Bueno, Regular, Malo)
  final String estado;
  
  /// Año del inventario o del bien
  final int ano;

  Asset({
    required this.id,
    required this.area,
    required this.bien,
    required this.codigoPatrimonial,
    required this.codigoInterno,
    required this.fecha,
    required this.estado,
    required this.ano,
  });

  /// Método útil para crear una copia de un objeto Asset con algunos campos modificados.
  /// Esto es útil para actualizar el estado sin mutar el objeto original.
  Asset copyWith({
    String? id,
    String? area,
    String? bien,
    String? codigoPatrimonial,
    String? codigoInterno,
    DateTime? fecha,
    String? estado,
    int? ano,
  }) {
    return Asset(
      id: id ?? this.id,
      area: area ?? this.area,
      bien: bien ?? this.bien,
      codigoPatrimonial: codigoPatrimonial ?? this.codigoPatrimonial,
      codigoInterno: codigoInterno ?? this.codigoInterno,
      fecha: fecha ?? this.fecha,
      estado: estado ?? this.estado,
      ano: ano ?? this.ano,
    );
  }
}
