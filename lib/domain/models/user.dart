import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:uuid/uuid.dart';

enum UserRole { user, worker, admin }

class User {
  User({required this.id, required this.name, this.role = UserRole.user});

  final String id;
  final String name;
  final UserRole role;

  User copyWith({String? id, String? name, UserRole? role}) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      role: role ?? this.role,
    );
  }

  factory User.create({required String name, UserRole role = UserRole.user}) {
    return User(id: Uuid().v4(), name: name, role: role);
  }

  factory User.fromMap(Map<String, dynamic> map) => User(
    id: map['id'],
    name: map['name'],
    role: map['role'] == 'admin'
        ? UserRole.admin
        : map['role'] == 'worker'
        ? UserRole.worker
        : UserRole.user,
  );

  Map<String, dynamic> toMap() {
    return {'id': id, 'name': name, 'role': role.name};
  }
}
