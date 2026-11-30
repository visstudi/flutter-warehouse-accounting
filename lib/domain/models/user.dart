import 'dart:convert';

import 'package:crypto/crypto.dart';

class User {
  final int id;
  final String name;
  final String login;
  final String password;

  User({
    required this.id,
    required this.name,
    required this.login,
    required this.password,
  });

  factory User.fromMap(Map<String, dynamic> map) => User(
    id: map['id'],
    name: map['name'],
    login: map['login'],
    password: map['password'],
  );

  Map<String, dynamic> toMap() {
    return {
      //'id': id, - Autoincrement
      'name': name,
      'login': login,
      'password': sha256.convert(utf8.encode(password)).toString(),
    };
  }
}
