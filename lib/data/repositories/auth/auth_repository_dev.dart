import 'package:warehouse_accounting_app/data/repositories/auth/auth_repository.dart';
import 'package:warehouse_accounting_app/data/services/local/local_db_service.dart';
import 'package:warehouse_accounting_app/domain/models/user.dart';
import 'package:warehouse_accounting_app/utils/exceptions.dart';

class AuthRepositoryDev extends AuthRepository {
  AuthRepositoryDev({required this._localDbService});

  final LocalDbService _localDbService;
  bool _isAuthenticated = false;
  User? _user;

  @override
  Future<bool> get isAuthenticated => Future.value(_isAuthenticated);

  @override
  Future<void> login({required String email, required String password}) async {
    _user = await _localDbService.getUserByLoginPassword(email, password);

    if (_user != null) {
      _isAuthenticated = true;
      notifyListeners();
    } else {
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
      await _localDbService.getUserByLoginPassword(email, null).then((user) {
        if (user != null) {
          throw RegistrationException(
            "Пользователь с таким email уже существует",
          );
        }
      });

      await _localDbService.insertUser(
        User.create(name: name, login: email, password: password),
      );

      notifyListeners();
    } catch (e) {
      throw RegistrationException("Ошибка регистрации: ${e.toString()}");
    }
  }

  @override
  User? get currentUser => _user;
}
