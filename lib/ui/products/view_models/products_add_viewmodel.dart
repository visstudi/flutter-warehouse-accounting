import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import 'package:warehouse_accounting_app/data/repositories/auth/auth_repository.dart';
import 'package:warehouse_accounting_app/data/repositories/products/product_repository.dart';
import 'package:warehouse_accounting_app/domain/models/product.dart';

class ProductsAddViewModel extends ChangeNotifier {
  ProductsAddViewModel({
    required this._productRepository,
    required this._authRepository,
    required this._id,
  });

  final AuthRepository _authRepository;
  final ProductRepository _productRepository;

  final String? _id;

  String? get id => _id;

  Future<void> addProduct({
    required String name,
    required String description,
    required String? imageUrl,
    required ProductStatus status,
  }) async {
    final newProduct = Product(
      id: _id ?? Uuid().v4(),
      name: name,
      description: description,
      imageUrl: imageUrl,
      status: status,
      takenAt: status == ProductStatus.taken ? DateTime.now() : null,
      takenByName: status == ProductStatus.taken
          ? _authRepository.currentUser?.name
          : null,
      takenById: status == ProductStatus.taken
          ? _authRepository.currentUser?.id
          : null,
    );

    await _productRepository.createOrUpdateProductStatus(newProduct);
  }
}
