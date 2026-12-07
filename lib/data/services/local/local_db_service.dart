import 'package:warehouse_accounting_app/domain/models/product.dart';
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
            id TEXT NOT NULL PRIMARY KEY,
            name TEXT UNIQUE,
            description TEXT,
            image_url TEXT,
            status TEXT,
            taken_at TEXT,
            taken_by_id TEXT,
            taken_by_name TEXT
          )
        ''');
      },
    );
  }

  // Products
  Future<void> upsertProducts(List<Product> products) async {
    final db = await _getDatabase();
    final batch = db.batch();

    for (var product in products) {
      batch.insert(
        'products',
        product.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }

    await batch.commit(noResult: true);
  }

  Future<List<Product>> getProducts() async {
    final db = await _getDatabase();
    final result = await db.query('products');
    return result.map((row) => Product.fromMap(row)).toList();
  }

  Future<Product?> getProductById(String id) async {
    final db = await _getDatabase();
    final result = await db.query('products', where: 'id = ?', whereArgs: [id]);

    if (result.isNotEmpty) {
      return Product.fromMap(result.first);
    }

    return null;
  }

  Future<void> deleteProduct(String id) async {
    final db = await _getDatabase();
    await db.delete('products', where: 'id = ?', whereArgs: [id]);
  }
}
