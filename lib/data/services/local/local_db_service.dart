import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:sandbox_app1/domain/models/product.dart';
import 'package:sandbox_app1/domain/models/user.dart';
import 'package:sandbox_app1/utils/exceptions.dart';
import 'package:sqflite/sqflite.dart';

class LocalDbService {
  LocalDbService() {
    deleteDatabase('local_database.db');
  }

  Future<Database> _getDatabase() async {
    return openDatabase(
      'local_database.db',
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE products (
            id INTEGER PRIMARY KEY,
            name TEXT,
            description TEXT,
            imageUrl TEXT,
            status TEXT
          );
        ''');

        await db.execute('''
          CREATE TABLE users (
            id INTEGER PRIMARY KEY,
            name TEXT,
            login TEXT UNIQUE,
            password TEXT
          );
        ''');

        await db.insert(
          'users',
          User(
            id: 0,
            name: 'admin',
            login: 'admin@admin.com',
            password: 'admin',
          ).toMap(),
        );
      },
    );
  }

  // Products
  Future<void> insertProduct(Product product) async {
    final db = await _getDatabase();
    await db.insert('products', product.toMap());
  }

  Future<List<Product>> getProducts() async {
    final db = await _getDatabase();
    final result = await db.query('products');
    return result.map((row) => Product.fromMap(row)).toList();
  }

  Future<Product?> getProductById(int id) async {
    final db = await _getDatabase();
    final result = await db.query('products', where: 'id = ?', whereArgs: [id]);

    if (result.isNotEmpty) {
      return Product.fromMap(result.first);
    }

    return null;
  }

  Future<void> deleteProduct(int id) async {
    final db = await _getDatabase();
    await db.delete('products', where: 'id = ?', whereArgs: [id]);
  }

  // Users
  Future<void> insertUser(User user) async {
    final db = await _getDatabase();
    await db.insert('users', user.toMap());
  }

  Future<User?> getUserByLoginPassword(String login, String password) async {
    final db = await _getDatabase();

    final result = await db.query(
      'users',
      where: 'login = ? AND password = ?',
      whereArgs: [login, sha256.convert(utf8.encode(password)).toString()],
    );

    if (result.isNotEmpty) {
      return User.fromMap(result.first);
    }

    throw LoginException('Неверный логин или пароль');
  }
}
