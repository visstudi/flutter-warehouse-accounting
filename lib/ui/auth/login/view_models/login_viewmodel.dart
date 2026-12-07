import 'package:material_ui/material_ui.dart';
import 'package:warehouse_accounting_app/data/repositories/auth/auth_repository.dart';
import 'package:warehouse_accounting_app/utils/exceptions.dart';

class LoginViewModel extends ChangeNotifier {
  LoginViewModel({required this._authRepository});

  final AuthRepository _authRepository;
  String? error;
  bool _loading = false;

  bool get loading => _loading;

  Future<void> login(String email, String password) async {
    try {
      _loading = true;
      notifyListeners();

      await _authRepository.login(email: email, password: password);
    } on LoginException catch (e) {
      error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
