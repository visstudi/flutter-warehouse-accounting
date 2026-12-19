import 'dart:async';

import 'package:warehouse_accounting_app/data/repositories/auth/auth_repository.dart';
import 'package:warehouse_accounting_app/data/services/remote/firebase_auth_service.dart';
import 'package:warehouse_accounting_app/data/services/remote/firebase_sql_connect_service.dart';
import 'package:warehouse_accounting_app/domain/models/user.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:warehouse_accounting_app/utils/exceptions.dart';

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
        throw Exception('Authorized with no profile loaded');
      }
    }

    return true;
  }

  @override
  Future<void> login({required String email, required String password}) async {
    try {
      await _firebaseAuthService.signIn(email, password);
    } on fb.FirebaseAuthException catch (e) {
      throw LoginException(
        'Ошибка входа: ${e.code == 'invalid-credential' ? 'неверный логин или пароль' : e.message}',
      );
    }
    await _completeSignIn();
  }

  @override
  Future<void> logout() async {
    await _firebaseAuthService.signOut();
    _currentUser = null;
    notifyListeners();
  }

  @override
  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      await _firebaseAuthService.signUp(email, password);
    } on fb.FirebaseAuthException catch (e) {
      if (e.code == 'email-already-in-use') {
        throw RegistrationException(
          'Ошибка регистрации: пользователь с таким email уже существует.',
        );
      }
    }
    await _completeSignIn(name: name);
  }

  Future<User> _loadProfile({String? name}) async {
    var profile = await _firebaseSqlConnectService.getMyProfile();
    if (profile == null) {
      await _firebaseSqlConnectService.createProfile(name: name);
      profile = await _firebaseSqlConnectService.getMyProfile();
    }
    return profile!;
  }

  Future<void> _completeSignIn({String? name}) async {
    try {
      _currentUser = await _loadProfile(name: name);
    } catch (e) {
      await _firebaseAuthService.signOut();
      throw LoginException(
        'Не удалось загрзить профиль. Проверьте соединение. $e',
      );
    }
    notifyListeners();
  }
}
