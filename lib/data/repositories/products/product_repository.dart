import 'package:flutter/foundation.dart';
import 'package:warehouse_accounting_app/domain/models/product.dart';

abstract class ProductRepository extends ChangeNotifier {
  Future<List<Product>> getProducts();

  Future<Product?> getProductById(String id);

  Future<void> addOrUpdateProduct(Product product);

  Future<void> delete(String id);
}
