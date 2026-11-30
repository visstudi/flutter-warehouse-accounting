import 'package:material_ui/material_ui.dart';
import 'package:sandbox_app1/data/repositories/auth/auth_repository.dart';
import 'package:sandbox_app1/utils/exceptions.dart';

class RegistrationViewModel extends ChangeNotifier {
  RegistrationViewModel({required this._authRepository});

  final AuthRepository _authRepository;
  String? error;

  Future<void> register(String name, String email, String password) async {
    try {
      await _authRepository.register(
        name: name,
        email: email,
        password: password,
      );
    } on RegistrationException catch (e) {
      error = e.toString();
    }
  }
}
