import 'dart:convert';

import 'package:crypto/crypto.dart';

enum UserRole { user, worker, admin }

class User {
  User({
    required this.id,
    required this.name,
    required this.login,
    required this.password,
    this.role = UserRole.user,
  });

  final int id;
  final String name;
  final String login;
  final String password;
  final UserRole role;

  User copyWith({
    int? id,
    String? name,
    String? login,
    String? password,
    UserRole? role,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      login: login ?? this.login,
      password: password ?? this.password,
      role: role ?? this.role,
    );
  }

  factory User.create({
    required String name,
    required String login,
    required String password,
    UserRole role = UserRole.user,
  }) {
    return User(
      id: 0, // Autoincrement
      name: name,
      login: login,
      password: password,
      role: role,
    );
  }

  factory User.fromMap(Map<String, dynamic> map) => User(
    id: map['id'],
    name: map['name'],
    login: map['login'],
    password: map['password'],
    role: map['role'] == 'admin'
        ? UserRole.admin
        : map['role'] == 'worker'
        ? UserRole.worker
        : UserRole.user,
  );

  Map<String, dynamic> toMap() {
    return {
      //'id': id, - Autoincrement
      'name': name,
      'login': login,
      'password': sha256.convert(utf8.encode(password)).toString(),
      'role': role.name,
    };
  }
}
