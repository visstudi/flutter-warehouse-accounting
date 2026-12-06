import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:warehouse_accounting_app/domain/models/product.dart';
import 'package:warehouse_accounting_app/domain/models/user.dart';
import 'package:sqflite/sqflite.dart';

class LocalDbService {
  LocalDbService() {
    deleteDatabase('local_database.db');
  }

  Future<Database> _getDatabase() async {
    return openDatabase(
      'local_database.db',
      version: 1,
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE products (
            id TEXT NOT NULL PRIMARY KEY,
            name TEXT UNIQUE,
            description TEXT,
            image_url TEXT,
            status TEXT,
            taken_at TEXT,
            taken_by INTEGER,
            CONSTRAINT fk_taken_by
              FOREIGN KEY (taken_by)
              REFERENCES users(id)
              ON DELETE SET NULL
          )
        ''');

        await db.execute('''
          CREATE TABLE users (
            id INTEGER PRIMARY KEY,
            name TEXT,
            login TEXT UNIQUE,
            password TEXT,
            role TEXT
          )
        ''');

        await db.insert(
          'users',
          User(
            id: 0,
            name: 'admin',
            login: 'admin@admin.com',
            password: 'admin',
            role: UserRole.admin,
          ).toMap(),
        );
      },
    );
  }

  // Products
  Future<void> upsertProduct(Product product) async {
    final db = await _getDatabase();
    await db.insert(
      'products',
      product.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Product>> getProducts() async {
    final db = await _getDatabase();
    final result = await db.rawQuery('''
    SELECT 
      p.id,
      p.name,
      p.description,
      p.image_url,
      p.status,
      p.taken_at,
      u.id as taken_by_id,
      u.name as taken_by_name
    FROM products p
    LEFT JOIN users u
    ON p.taken_by = u.id
    ''');
    return result.map((row) => Product.fromMap(row)).toList();
  }

  Future<Product?> getProductById(String id) async {
    final db = await _getDatabase();
    final result = await db.rawQuery(
      '''
      SELECT 
        p.id,
        p.name,
        p.description,
        p.image_url,
        p.status,
        p.taken_at,
        u.id as taken_by_id,
        u.name as taken_by_name
      FROM products p
      LEFT JOIN users u
      ON p.taken_by = u.id
      WHERE p.id = ?
    ''',
      [id],
    );

    if (result.isNotEmpty) {
      return Product.fromMap(result.first);
    }

    return null;
  }

  Future<void> deleteProduct(String id) async {
    final db = await _getDatabase();
    await db.delete('products', where: 'id = ?', whereArgs: [id]);
  }

  // Users
  Future<void> insertUser(User user) async {
    final db = await _getDatabase();
    await db.insert('users', user.toMap());
  }

  Future<User?> getUserByLoginPassword(String login, String? password) async {
    final db = await _getDatabase();

    late final List<Map<String, Object?>> result;
    if (password != null) {
      result = await db.query(
        'users',
        where: 'login = ? AND password = ?',
        whereArgs: [login, sha256.convert(utf8.encode(password)).toString()],
      );
    } else {
      result = await db.query('users', where: 'login = ?', whereArgs: [login]);
    }

    if (result.isNotEmpty) {
      return User.fromMap(result.first);
    }

    return null;
  }
}
