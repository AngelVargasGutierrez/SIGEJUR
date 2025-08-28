class UserModel {
  final String id;
  final String nombre;
  final String email;
  final String rol; // 'gerente', 'especialista_administrativo', 'especialista_contratos'
  final String area;
  final DateTime fechaRegistro;
  final bool activo;

  UserModel({
    required this.id,
    required this.nombre,
    required this.email,
    required this.rol,
    required this.area,
    required this.fechaRegistro,
    this.activo = true,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] ?? '',
      nombre: map['nombre'] ?? '',
      email: map['email'] ?? '',
      rol: map['rol'] ?? '',
      area: map['area'] ?? '',
      fechaRegistro: map['fechaRegistro']?.toDate() ?? DateTime.now(),
      activo: map['activo'] ?? true,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'email': email,
      'rol': rol,
      'area': area,
      'fechaRegistro': fechaRegistro,
      'activo': activo,
    };
  }

  UserModel copyWith({
    String? id,
    String? nombre,
    String? email,
    String? rol,
    String? area,
    DateTime? fechaRegistro,
    bool? activo,
  }) {
    return UserModel(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      email: email ?? this.email,
      rol: rol ?? this.rol,
      area: area ?? this.area,
      fechaRegistro: fechaRegistro ?? this.fechaRegistro,
      activo: activo ?? this.activo,
    );
  }
}
