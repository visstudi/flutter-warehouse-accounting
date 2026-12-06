import 'package:flutter/foundation.dart';
import 'package:warehouse_accounting_app/domain/models/user.dart';

abstract class AuthRepository extends ChangeNotifier {
  Future<bool> get isAuthenticated;

  Future<void> login({required String email, required String password});

  Future<void> logout();

  Future<void> register({
    required String name,
    required String email,
    required String password,
  });

  User? get currentUser;
}
