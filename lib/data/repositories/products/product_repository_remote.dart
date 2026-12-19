import 'dart:async';

import 'package:warehouse_accounting_app/data/repositories/products/product_repository.dart';
import 'package:warehouse_accounting_app/data/services/local/local_db_service.dart';
import 'package:warehouse_accounting_app/data/services/remote/firebase_sql_connect_service.dart';
import 'package:warehouse_accounting_app/domain/models/product.dart';

class ProductRepositoryRemote extends ProductRepository {
  ProductRepositoryRemote({
    required this._firebaseSqlConnectService,
    required this._localDbService,
  });

  final FirebaseSqlConnectService _firebaseSqlConnectService;
  final LocalDbService _localDbService;

  @override
  Future<List<Product>> getProducts() async {
    final result = await _localDbService.getProducts();
    return result;
  }

  @override
  Future<Product?> getProductById(String id) async {
    final result = await _localDbService.getProductById(id.replaceAll('-', ''));
    return result;
  }

  @override
  Future<void> createOrUpdateProductStatus(Product product) async {
    final result = await getProductById(product.id.replaceAll('-', ''));
    if (result == null) {
      await _firebaseSqlConnectService.createProduct(
        product.id,
        product.name,
        product.description,
        product.imageUrl,
      );

      if (product.status == ProductStatus.taken) {
        await _firebaseSqlConnectService.updateProductStatus(
          product.id,
          product.status,
          product.takenAt!,
          product.takenById!,
        );
      }
    } else {
      await _firebaseSqlConnectService.updateProductStatus(
        product.id,
        product.status,
        product.takenAt!,
        product.takenById!,
      );
    }
  }

  @override
  Future<void> sync() async {
    try {
      final result = await _firebaseSqlConnectService.getProducts().timeout(
        const Duration(seconds: 5),
      );
      _localDbService.upsertProducts(
        result
            .map(
              (p) => Product(
                id: p.id,
                name: p.name!,
                description: p.description,
                imageUrl: p.imageUrl,
                status: ProductStatus.values.byName(p.status!),
                takenAt: p.takenAt?.toDateTime(),
                takenById: p.takenBy?.id,
                takenByName: p.takenBy?.name,
              ),
            )
            .toList(),
      );
    } on TimeoutException {
      // Timeout
    }
  }
}
