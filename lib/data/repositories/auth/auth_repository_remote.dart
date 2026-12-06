import 'dart:async';

import 'package:warehouse_accounting_app/data/repositories/auth/auth_repository.dart';
import 'package:warehouse_accounting_app/data/services/remote/firebase_auth_service.dart';
import 'package:warehouse_accounting_app/data/services/remote/firebase_sql_connect_service.dart';
import 'package:warehouse_accounting_app/domain/models/user.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;

class AuthRepositoryRemote extends AuthRepository {
  AuthRepositoryRemote({
    required this._firebaseAuthService,
    required this._firebaseSqlConnectService,
  });

  final FirebaseAuthService _firebaseAuthService;
  final FirebaseSqlConnectService _firebaseSqlConnectService;

  User? _currentUser;

  @override
  User? get currentUser => _currentUser;

  @override
  Future<bool> get isAuthenticated async {
    final fbUser = await _firebaseAuthService.authStateChanges.first;
    if (fbUser == null) return false;

    if (_currentUser == null) {
      try {
        _currentUser = await _loadProfile();
        notifyListeners();
      } catch (e) {
        return false;
      }
    }
    return true;
  };

  @override
  Future<void> login({required String email, required String password}) {
    
  }

  @override
  Future<void> logout() {
    throw UnimplementedError();
  }

  @override
  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) {
    throw UnimplementedError();
  }

  Future<User> _loadProfile() async {
    
  }
}
