import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:sandbox_app1/data/repositories/auth/auth_repository.dart';
import 'package:sandbox_app1/data/services/local/local_db_service.dart';
import 'package:sandbox_app1/domain/models/user.dart';
import 'package:sandbox_app1/utils/exceptions.dart';

class AuthRepositoryDev extends AuthRepository {
  AuthRepositoryDev({required this._localDbService});

  final LocalDbService _localDbService;
  bool _isAuthenticated = false;
  User? user;

  @override
  Future<bool> get isAuthenticated => Future.value(_isAuthenticated);

  @override
  Future<void> login({required String email, required String password}) async {
    try {
      user = await _localDbService.getUserByLoginPassword(email, password);

      if (user != null) {
        _isAuthenticated = true;
        notifyListeners();
      }
    } catch (e) {
      throw LoginException("Неверный логин или пароль");
    }
  }

  @override
  Future<void> logout() async {
    _isAuthenticated = false;
    notifyListeners();
  }

  @override
  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      notifyListeners();
    } catch (e) {
      throw RegistrationException("Ошибка регистрации: ${e.toString()}");
    }
  }
}
