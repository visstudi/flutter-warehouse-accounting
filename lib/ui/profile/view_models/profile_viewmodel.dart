import 'package:flutter/foundation.dart';
import 'package:warehouse_accounting_app/data/repositories/auth/auth_repository.dart';
import 'package:warehouse_accounting_app/domain/models/user.dart';

class ProfileViewModel extends ChangeNotifier {
  ProfileViewModel({required this._authRepository});

  final AuthRepository _authRepository;
  User? _user;

  User? get user => _user;

  void load() {
    _user = _authRepository.currentUser;
  }

  // TODO: Implement logout method
  void logout() {
    _authRepository.logout();
    _user = null;
    notifyListeners();
  }
}
