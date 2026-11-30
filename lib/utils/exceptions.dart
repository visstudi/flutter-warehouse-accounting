class LoginException implements Exception {
  final String _message;

  LoginException(this._message);

  @override
  String toString() => _message;
}

class RegistrationException implements Exception {
  final String _message;

  RegistrationException(this._message);

  @override
  String toString() => _message;
}

class DatabaseException implements Exception {
  final String _message;

  DatabaseException(this._message);

  @override
  String toString() => _message;
}

class NetworkException implements Exception {
  final String _message;

  NetworkException(this._message);

  @override
  String toString() => _message;
}
