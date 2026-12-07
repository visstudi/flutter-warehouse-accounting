import 'package:warehouse_accounting_app/data/repositories/auth/auth_repository.dart';
import 'package:warehouse_accounting_app/domain/models/user.dart';

class AuthRepositoryDev extends AuthRepository {
  AuthRepositoryDev();

  bool _isAuthenticated = true;
  final User _user = User.create(name: 'admin', role: UserRole.admin);

  @override
  Future<bool> get isAuthenticated => Future.value(_isAuthenticated);

  @override
  Future<void> login({required String email, required String password}) async {
    _isAuthenticated = true;
    notifyListeners();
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
  }) async {}

  @override
  User? get currentUser => _user;
}
