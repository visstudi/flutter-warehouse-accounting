import 'package:flutter/foundation.dart';
import 'package:sandbox_app1/data/repositories/products/product_repository.dart';
import 'package:sandbox_app1/domain/models/product.dart';

class ProductsAddViewModel extends ChangeNotifier {
  ProductsAddViewModel({required this._productRepository});

  final ProductRepository _productRepository;

  Future<void> addProduct({
    required String name,
    required String description,
    required String imageUrl,
    required ProductStatus status,
  }) async {
    final newProduct = Product(
      id: 0,
      name: name,
      description: description,
      imageUrl: imageUrl,
      status: status,
    );

    await _productRepository.addProduct(newProduct);
  }
}
