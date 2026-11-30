import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:sandbox_app1/data/repositories/products/product_repository.dart';
import 'package:sandbox_app1/domain/models/product.dart';

class ProductsViewModel extends ChangeNotifier {
  ProductsViewModel({required this._productRepository});

  final ProductRepository _productRepository;
  List<Product> _products = [];
  bool _isLoading = false;

  List<Product> get products => UnmodifiableListView(_products);
  bool get isLoading => _isLoading;

  void loadProducts() async {
    _isLoading = true;
    notifyListeners();

    _products = await _productRepository.getProducts();

    _isLoading = false;
    notifyListeners();
  }
}
