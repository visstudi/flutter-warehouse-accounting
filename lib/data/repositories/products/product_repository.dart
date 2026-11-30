import 'package:flutter/foundation.dart';
import 'package:sandbox_app1/domain/models/product.dart';

abstract class ProductRepository extends ChangeNotifier {
  Future<List<Product>> getProducts();

  Future<Product?> getProductById(int id);

  Future<void> addProduct(Product product);

  Future<void> delete(int id);
}
