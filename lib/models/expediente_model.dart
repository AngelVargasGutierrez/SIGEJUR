enum EstadoExpediente {
  pendiente,
  enRevision,
  respondido,
  enviadoOtraArea,
  cerrado,
}

enum TipoExpediente {
  administrativo,
  contratos,
  laboral,
  fiscal,
  otros,
}

class ExpedienteModel {
  final String id;
  final String numeroExpediente;
  final String titulo;
  final String descripcion;
  final TipoExpediente tipo;
  final EstadoExpediente estado;
  final String solicitante;
  final String areaSolicitante;
  final DateTime fechaCreacion;
  final DateTime? fechaLimite;
  final String? asignadoA;
  final String? asignadoPor;
  final DateTime? fechaAsignacion;
  final DateTime? fechaRespuesta;
  final String? respuesta;
  final List<String> documentos;
  final List<String> historial;
  final int prioridad; // 1: Baja, 2: Media, 3: Alta, 4: Urgente

  ExpedienteModel({
    required this.id,
    required this.numeroExpediente,
    required this.titulo,
    required this.descripcion,
    required this.tipo,
    required this.estado,
    required this.solicitante,
    required this.areaSolicitante,
    required this.fechaCreacion,
    this.fechaLimite,
    this.asignadoA,
    this.asignadoPor,
    this.fechaAsignacion,
    this.fechaRespuesta,
    this.respuesta,
    this.documentos = const [],
    this.historial = const [],
    this.prioridad = 2,
  });

  factory ExpedienteModel.fromMap(Map<String, dynamic> map) {
    return ExpedienteModel(
      id: map['id'] ?? '',
      numeroExpediente: map['numeroExpediente'] ?? '',
      titulo: map['titulo'] ?? '',
      descripcion: map['descripcion'] ?? '',
      tipo: TipoExpediente.values.firstWhere(
        (e) => e.toString() == 'TipoExpediente.${map['tipo']}',
        orElse: () => TipoExpediente.otros,
      ),
      estado: EstadoExpediente.values.firstWhere(
        (e) => e.toString() == 'EstadoExpediente.${map['estado']}',
        orElse: () => EstadoExpediente.pendiente,
      ),
      solicitante: map['solicitante'] ?? '',
      areaSolicitante: map['areaSolicitante'] ?? '',
      fechaCreacion: map['fechaCreacion']?.toDate() ?? DateTime.now(),
      fechaLimite: map['fechaLimite']?.toDate(),
      asignadoA: map['asignadoA'],
      asignadoPor: map['asignadoPor'],
      fechaAsignacion: map['fechaAsignacion']?.toDate(),
      fechaRespuesta: map['fechaRespuesta']?.toDate(),
      respuesta: map['respuesta'],
      documentos: List<String>.from(map['documentos'] ?? []),
      historial: List<String>.from(map['historial'] ?? []),
      prioridad: map['prioridad'] ?? 2,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'numeroExpediente': numeroExpediente,
      'titulo': titulo,
      'descripcion': descripcion,
      'tipo': tipo.toString().split('.').last,
      'estado': estado.toString().split('.').last,
      'solicitante': solicitante,
      'areaSolicitante': areaSolicitante,
      'fechaCreacion': fechaCreacion,
      'fechaLimite': fechaLimite,
      'asignadoA': asignadoA,
      'asignadoPor': asignadoPor,
      'fechaAsignacion': fechaAsignacion,
      'fechaRespuesta': fechaRespuesta,
      'respuesta': respuesta,
      'documentos': documentos,
      'historial': historial,
      'prioridad': prioridad,
    };
  }

  ExpedienteModel copyWith({
    String? id,
    String? numeroExpediente,
    String? titulo,
    String? descripcion,
    TipoExpediente? tipo,
    EstadoExpediente? estado,
    String? solicitante,
    String? areaSolicitante,
    DateTime? fechaCreacion,
    DateTime? fechaLimite,
    String? asignadoA,
    String? asignadoPor,
    DateTime? fechaAsignacion,
    DateTime? fechaRespuesta,
    String? respuesta,
    List<String>? documentos,
    List<String>? historial,
    int? prioridad,
  }) {
    return ExpedienteModel(
      id: id ?? this.id,
      numeroExpediente: numeroExpediente ?? this.numeroExpediente,
      titulo: titulo ?? this.titulo,
      descripcion: descripcion ?? this.descripcion,
      tipo: tipo ?? this.tipo,
      estado: estado ?? this.estado,
      solicitante: solicitante ?? this.solicitante,
      areaSolicitante: areaSolicitante ?? this.areaSolicitante,
      fechaCreacion: fechaCreacion ?? this.fechaCreacion,
      fechaLimite: fechaLimite ?? this.fechaLimite,
      asignadoA: asignadoA ?? this.asignadoA,
      asignadoPor: asignadoPor ?? this.asignadoPor,
      fechaAsignacion: fechaAsignacion ?? this.fechaAsignacion,
      fechaRespuesta: fechaRespuesta ?? this.fechaRespuesta,
      respuesta: respuesta ?? this.respuesta,
      documentos: documentos ?? this.documentos,
      historial: historial ?? this.historial,
      prioridad: prioridad ?? this.prioridad,
    );
  }

  bool get isUrgente => prioridad == 4;
  bool get isPendiente => estado == EstadoExpediente.pendiente;
  bool get isRespondido => estado == EstadoExpediente.respondido;
  bool get isEnviadoOtraArea => estado == EstadoExpediente.enviadoOtraArea;
}
