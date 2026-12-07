import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:warehouse_accounting_app/data/repositories/auth/auth_repository.dart';
import 'package:warehouse_accounting_app/data/repositories/products/product_repository.dart';
import 'package:warehouse_accounting_app/domain/models/product.dart';
import 'package:warehouse_accounting_app/domain/models/user.dart';

class ProductsViewModel extends ChangeNotifier {
  ProductsViewModel({
    required this._productRepository,
    required this._authRepository,
  });

  final ProductRepository _productRepository;
  final AuthRepository _authRepository;

  List<Product> _products = [];
  bool _isLoading = false;

  List<Product> get products => UnmodifiableListView(_products);
  bool get isLoading => _isLoading;
  bool get canAddProduct =>
      _authRepository.currentUser!.role.index >= UserRole.worker.index;

  void loadProducts() async {
    _isLoading = true;
    notifyListeners();

    await _productRepository.sync();
    _products = await _productRepository.getProducts();

    _isLoading = false;
    notifyListeners();
  }
}
