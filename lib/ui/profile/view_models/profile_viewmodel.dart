import 'package:flutter/foundation.dart';
import 'package:sandbox_app1/models/user.dart';

class ProfileViewModel extends ChangeNotifier {
  User? _user;

  User? get user => _user;

  // TODO: Implement logout method
  void logout() {
    _user = null;
    notifyListeners();
  }
}
