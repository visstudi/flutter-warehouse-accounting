import 'package:sandbox_app1/data/repositories/products/product_repository.dart';
import 'package:sandbox_app1/data/services/local/local_db_service.dart';
import 'package:sandbox_app1/domain/models/product.dart';

class ProductRepositoryDev extends ProductRepository {
  ProductRepositoryDev({required this._localDbService});

  final LocalDbService _localDbService;

  @override
  Future<List<Product>> getProducts() {
    return _localDbService.getProducts();
  }

  @override
  Future<Product?> getProductById(int id) {
    return _localDbService.getProductById(id);
  }

  @override
  Future<void> addProduct(Product product) {
    return _localDbService.insertProduct(product);
  }

  @override
  Future<void> delete(int id) {
    return _localDbService.deleteProduct(id);
  }
}
