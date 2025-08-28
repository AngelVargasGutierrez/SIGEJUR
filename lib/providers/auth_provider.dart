import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

class AuthProvider extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  User? _firebaseUser;
  UserModel? _userData;
  bool _isLoading = false;

  User? get firebaseUser => _firebaseUser;
  UserModel? get userData => _userData;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _firebaseUser != null;

  AuthProvider() {
    _init();
  }

  void _init() {
    _auth.authStateChanges().listen((User? user) {
      _firebaseUser = user;
      if (user != null) {
        _loadUserData();
      } else {
        _userData = null;
      }
      notifyListeners();
    });
  }

  Future<void> _loadUserData() async {
    if (_firebaseUser != null) {
      try {
        DocumentSnapshot doc = await _firestore
            .collection('usuarios')
            .doc(_firebaseUser!.uid)
            .get();
        
        if (doc.exists) {
          _userData = UserModel.fromMap(doc.data() as Map<String, dynamic>);
        }
        notifyListeners();
      } catch (e) {
        debugPrint('Error loading user data: $e');
      }
    }
  }

  Future<void> signIn(String email, String password) async {
    _setLoading(true);
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
    } catch (e) {
      _setLoading(false);
      throw Exception('Error al iniciar sesión: $e');
    }
  }

  Future<void> signOut() async {
    _setLoading(true);
    try {
      await _auth.signOut();
      _firebaseUser = null;
      _userData = null;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> isGerente() async {
    return _userData?.rol == 'gerente';
  }

  Future<bool> isEspecialista() async {
    return _userData?.rol == 'especialista_administrativo' || 
           _userData?.rol == 'especialista_contratos';
  }

  Future<bool> isRecepcionista() async {
    return _userData?.rol == 'recepcionista';
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
}
