import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/expediente_model.dart';

class ExpedienteService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Obtener todos los expedientes
  Stream<List<ExpedienteModel>> getExpedientes() {
    return _firestore
        .collection('expedientes')
        .orderBy('fechaCreacion', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return ExpedienteModel.fromMap({
          'id': doc.id,
          ...doc.data(),
        });
      }).toList();
    });
  }

  // Obtener expedientes por estado
  Stream<List<ExpedienteModel>> getExpedientesPorEstado(EstadoExpediente estado) {
    return _firestore
        .collection('expedientes')
        .where('estado', isEqualTo: estado.toString().split('.').last)
        .orderBy('fechaCreacion', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return ExpedienteModel.fromMap({
          'id': doc.id,
          ...doc.data(),
        });
      }).toList();
    });
  }

  // Obtener expedientes asignados a un usuario
  Stream<List<ExpedienteModel>> getExpedientesAsignados(String userId) {
    return _firestore
        .collection('expedientes')
        .where('asignadoA', isEqualTo: userId)
        .orderBy('fechaCreacion', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return ExpedienteModel.fromMap({
          'id': doc.id,
          ...doc.data(),
        });
      }).toList();
    });
  }

  // Obtener expedientes pendientes
  Stream<List<ExpedienteModel>> getExpedientesPendientes() {
    return _firestore
        .collection('expedientes')
        .where('estado', isEqualTo: 'pendiente')
        .orderBy('prioridad', descending: true)
        .orderBy('fechaCreacion', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return ExpedienteModel.fromMap({
          'id': doc.id,
          ...doc.data(),
        });
      }).toList();
    });
  }

  // Crear nuevo expediente
  Future<void> crearExpediente(ExpedienteModel expediente) async {
    try {
      await _firestore.collection('expedientes').add(expediente.toMap());
    } catch (e) {
      throw Exception('Error al crear expediente: $e');
    }
  }

  // Actualizar expediente
  Future<void> actualizarExpediente(String id, Map<String, dynamic> data) async {
    try {
      await _firestore.collection('expedientes').doc(id).update(data);
    } catch (e) {
      throw Exception('Error al actualizar expediente: $e');
    }
  }

  // Asignar expediente a un usuario
  Future<void> asignarExpediente(String expedienteId, String userId, String asignadoPor) async {
    try {
      await _firestore.collection('expedientes').doc(expedienteId).update({
        'asignadoA': userId,
        'asignadoPor': asignadoPor,
        'fechaAsignacion': DateTime.now(),
        'estado': 'enRevision',
      });
    } catch (e) {
      throw Exception('Error al asignar expediente: $e');
    }
  }

  // Responder expediente
  Future<void> responderExpediente(String expedienteId, String respuesta) async {
    try {
      await _firestore.collection('expedientes').doc(expedienteId).update({
        'respuesta': respuesta,
        'fechaRespuesta': DateTime.now(),
        'estado': 'respondido',
      });
    } catch (e) {
      throw Exception('Error al responder expediente: $e');
    }
  }

  // Enviar expediente a otra área
  Future<void> enviarAOtraArea(String expedienteId, String areaDestino) async {
    try {
      await _firestore.collection('expedientes').doc(expedienteId).update({
        'estado': 'enviadoOtraArea',
        'areaDestino': areaDestino,
        'fechaEnvio': DateTime.now(),
      });
    } catch (e) {
      throw Exception('Error al enviar expediente: $e');
    }
  }

  // Obtener estadísticas
  Future<Map<String, int>> getEstadisticas() async {
    try {
      QuerySnapshot snapshot = await _firestore.collection('expedientes').get();
      
      int total = snapshot.docs.length;
      int pendientes = 0;
      int respondidos = 0;
      int enviadosOtraArea = 0;
      int enRevision = 0;

      for (var doc in snapshot.docs) {
        String estado = (doc.data() as Map<String, dynamic>)['estado'] ?? '';
        switch (estado) {
          case 'pendiente':
            pendientes++;
            break;
          case 'respondido':
            respondidos++;
            break;
          case 'enviadoOtraArea':
            enviadosOtraArea++;
            break;
          case 'enRevision':
            enRevision++;
            break;
        }
      }

      return {
        'total': total,
        'pendientes': pendientes,
        'respondidos': respondidos,
        'enviadosOtraArea': enviadosOtraArea,
        'enRevision': enRevision,
      };
    } catch (e) {
      throw Exception('Error al obtener estadísticas: $e');
    }
  }

  // Obtener estadísticas por usuario
  Future<Map<String, int>> getEstadisticasPorUsuario(String userId) async {
    try {
      QuerySnapshot snapshot = await _firestore
          .collection('expedientes')
          .where('asignadoA', isEqualTo: userId)
          .get();
      
      int total = snapshot.docs.length;
      int respondidos = 0;
      int pendientes = 0;

      for (var doc in snapshot.docs) {
        String estado = (doc.data() as Map<String, dynamic>)['estado'] ?? '';
        if (estado == 'respondido') {
          respondidos++;
        } else if (estado == 'pendiente' || estado == 'enRevision') {
          pendientes++;
        }
      }

      return {
        'total': total,
        'respondidos': respondidos,
        'pendientes': pendientes,
      };
    } catch (e) {
      throw Exception('Error al obtener estadísticas del usuario: $e');
    }
  }
}
