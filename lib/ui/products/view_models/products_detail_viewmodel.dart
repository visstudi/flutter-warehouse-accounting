import 'package:flutter/foundation.dart';
import 'package:warehouse_accounting_app/data/repositories/auth/auth_repository.dart';
import 'package:warehouse_accounting_app/data/repositories/products/product_repository.dart';
import 'package:warehouse_accounting_app/domain/models/product.dart';
import 'package:warehouse_accounting_app/domain/models/user.dart';

class ProductsDetailViewModel extends ChangeNotifier {
  ProductsDetailViewModel({
    required this._id,
    required this._productRepository,
    required this._canChangeStatus,
    required this._authRepository,
  });

  final String _id;
  final bool _canChangeStatus;
  final ProductRepository _productRepository;
  final AuthRepository _authRepository;

  Product? _product;
  bool _isLoading = false;

  Product? get product => _product;
  bool get isLoading => _isLoading;
  bool get canChangeStatus =>
      _canChangeStatus &&
      _authRepository.currentUser!.role.index >= UserRole.worker.index &&
      _authRepository.currentUser?.id == _product?.takenById;

  void load() async {
    _isLoading = true;
    notifyListeners();

    await _productRepository.sync();
    _product = await _productRepository.getProductById(_id);

    _isLoading = false;
    notifyListeners();
  }

  void toggleStatus() async {
    if (_product == null) return;

    final newStatus = _product!.status == ProductStatus.free
        ? ProductStatus.taken
        : ProductStatus.free;

    final updatedProduct = _product!.copyWith(
      status: newStatus,
      takenAt: newStatus == ProductStatus.taken
          ? DateTime.now()
          : _product!.takenAt,
      takenByName: newStatus == ProductStatus.taken
          ? _authRepository.currentUser?.name
          : _product!.takenByName,
      takenById: newStatus == ProductStatus.taken
          ? _authRepository.currentUser?.id
          : _product!.takenById,
    );

    await _productRepository.createOrUpdateProductStatus(updatedProduct);
    _product = updatedProduct;
    notifyListeners();
  }
}
