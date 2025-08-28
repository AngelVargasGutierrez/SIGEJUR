enum TipoDocumento {
  expediente,
  resolucion,
  contrato,
  informe,
  dictamen,
  otros,
}

class DocumentoModel {
  final String id;
  final String nombre;
  final String descripcion;
  final TipoDocumento tipo;
  final String url;
  final String extension;
  final int tamanoBytes;
  final String subidoPor;
  final DateTime fechaSubida;
  final String? expedienteId;
  final bool activo;

  DocumentoModel({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.tipo,
    required this.url,
    required this.extension,
    required this.tamanoBytes,
    required this.subidoPor,
    required this.fechaSubida,
    this.expedienteId,
    this.activo = true,
  });

  factory DocumentoModel.fromMap(Map<String, dynamic> map) {
    return DocumentoModel(
      id: map['id'] ?? '',
      nombre: map['nombre'] ?? '',
      descripcion: map['descripcion'] ?? '',
      tipo: TipoDocumento.values.firstWhere(
        (e) => e.toString() == 'TipoDocumento.${map['tipo']}',
        orElse: () => TipoDocumento.otros,
      ),
      url: map['url'] ?? '',
      extension: map['extension'] ?? '',
      tamanoBytes: map['tamanoBytes'] ?? 0,
      subidoPor: map['subidoPor'] ?? '',
      fechaSubida: map['fechaSubida']?.toDate() ?? DateTime.now(),
      expedienteId: map['expedienteId'],
      activo: map['activo'] ?? true,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'descripcion': descripcion,
      'tipo': tipo.toString().split('.').last,
      'url': url,
      'extension': extension,
      'tamanoBytes': tamanoBytes,
      'subidoPor': subidoPor,
      'fechaSubida': fechaSubida,
      'expedienteId': expedienteId,
      'activo': activo,
    };
  }

  String get tamanoFormateado {
    if (tamanoBytes < 1024) {
      return '$tamanoBytes B';
    } else if (tamanoBytes < 1024 * 1024) {
      return '${(tamanoBytes / 1024).toStringAsFixed(1)} KB';
    } else {
      return '${(tamanoBytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
  }

  bool get esPDF => extension.toLowerCase() == 'pdf';
  bool get esImagen => ['jpg', 'jpeg', 'png', 'gif'].contains(extension.toLowerCase());
  bool get esDocumento => ['doc', 'docx', 'xls', 'xlsx', 'ppt', 'pptx'].contains(extension.toLowerCase());
}
