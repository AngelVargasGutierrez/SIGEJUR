import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Stream para escuchar cambios en el estado de autenticación
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Obtener usuario actual
  User? get currentUser => _auth.currentUser;

  // Iniciar sesión con email y contraseña
  Future<UserCredential> signInWithEmailAndPassword(String email, String password) async {
    try {
      return await _auth.signInWithEmailAndPassword(email: email, password: password);
    } catch (e) {
      throw Exception('Error al iniciar sesión: $e');
    }
  }

  // Registrar nuevo usuario
  Future<UserCredential> createUserWithEmailAndPassword(
    String email, 
    String password, 
    UserModel userData
  ) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email, 
        password: password
      );
      
      // Guardar datos adicionales del usuario en Firestore
      await _firestore.collection('usuarios').doc(result.user!.uid).set(userData.toMap());
      
      return result;
    } catch (e) {
      throw Exception('Error al crear usuario: $e');
    }
  }

  // Cerrar sesión
  Future<void> signOut() async {
    try {
      await _auth.signOut();
    } catch (e) {
      throw Exception('Error al cerrar sesión: $e');
    }
  }

  // Obtener datos del usuario desde Firestore
  Future<UserModel?> getUserData(String uid) async {
    try {
      DocumentSnapshot doc = await _firestore.collection('usuarios').doc(uid).get();
      if (doc.exists) {
        return UserModel.fromMap(doc.data() as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      throw Exception('Error al obtener datos del usuario: $e');
    }
  }

  // Actualizar datos del usuario
  Future<void> updateUserData(String uid, Map<String, dynamic> data) async {
    try {
      await _firestore.collection('usuarios').doc(uid).update(data);
    } catch (e) {
      throw Exception('Error al actualizar datos del usuario: $e');
    }
  }

  // Verificar si el usuario es gerente
  Future<bool> isGerente(String uid) async {
    try {
      UserModel? userData = await getUserData(uid);
      return userData?.rol == 'gerente';
    } catch (e) {
      return false;
    }
  }

  // Verificar si el usuario es especialista
  Future<bool> isEspecialista(String uid) async {
    try {
      UserModel? userData = await getUserData(uid);
      return userData?.rol == 'especialista_administrativo' || 
             userData?.rol == 'especialista_contratos';
    } catch (e) {
      return false;
    }
  }
}
