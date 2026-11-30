import 'package:flutter/foundation.dart';

abstract class AuthRepository extends ChangeNotifier {
  Future<bool> get isAuthenticated;

  Future<void> login({required String email, required String password});

  Future<void> logout();

  Future<void> register({
    required String name,
    required String email,
    required String password,
  });
}
