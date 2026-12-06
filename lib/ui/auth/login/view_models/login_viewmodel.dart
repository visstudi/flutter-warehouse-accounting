import 'package:material_ui/material_ui.dart';
import 'package:warehouse_accounting_app/data/repositories/auth/auth_repository.dart';
import 'package:warehouse_accounting_app/utils/exceptions.dart';

class LoginViewModel extends ChangeNotifier {
  LoginViewModel({required this._authRepository});

  final AuthRepository _authRepository;
  String? error;

  Future<void> login(String email, String password) async {
    try {
      await _authRepository.login(email: email, password: password);
    } on LoginException catch (e) {
      error = e.toString();
      notifyListeners();
    }
  }
}
