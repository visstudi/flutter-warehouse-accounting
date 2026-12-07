import 'package:warehouse_accounting_app/data/repositories/products/product_repository.dart';
import 'package:warehouse_accounting_app/data/services/local/local_db_service.dart';
import 'package:warehouse_accounting_app/domain/models/product.dart';

class ProductRepositoryDev extends ProductRepository {
  ProductRepositoryDev({required this._localDbService});

  final LocalDbService _localDbService;

  @override
  Future<List<Product>> getProducts() {
    return _localDbService.getProducts();
  }

  @override
  Future<Product?> getProductById(String id) {
    return _localDbService.getProductById(id);
  }

  @override
  Future<void> createOrUpdateProductStatus(Product product) {
    return _localDbService.upsertProducts([product]);
  }

  @override
  Future<void> sync() async {}
}
