import 'package:material_ui/material_ui.dart';
import 'package:warehouse_accounting_app/data/repositories/auth/auth_repository.dart';
import 'package:warehouse_accounting_app/utils/exceptions.dart';

class RegistrationViewModel extends ChangeNotifier {
  RegistrationViewModel({required this._authRepository});

  final AuthRepository _authRepository;
  String? _error;

  String? get error => _error;

  void setError(String? error) {
    _error = error;
    notifyListeners();
  }

  Future<void> register(String name, String email, String password) async {
    try {
      await _authRepository.register(
        name: name,
        email: email,
        password: password,
      );
      setError(null);
    } on RegistrationException catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }
}
