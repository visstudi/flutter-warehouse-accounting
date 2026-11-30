import 'package:flutter/foundation.dart';
import 'package:sandbox_app1/data/repositories/products/product_repository.dart';
import 'package:sandbox_app1/domain/models/product.dart';

class ProductsDetailViewModel extends ChangeNotifier {
  ProductsDetailViewModel({
    required this._id,
    required this._productRepository,
  });

  final int _id;
  final ProductRepository _productRepository;

  Product? _product;
  bool _isLoading = false;

  Product? get product => _product;
  bool get isLoading => _isLoading;

  void load() async {
    _isLoading = true;
    notifyListeners();

    _product = await _productRepository.getProductById(_id);

    _isLoading = false;
    notifyListeners();
  }
}
