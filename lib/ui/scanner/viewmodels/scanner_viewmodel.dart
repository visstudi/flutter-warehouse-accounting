import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import 'package:warehouse_accounting_app/data/repositories/auth/auth_repository.dart';
import 'package:warehouse_accounting_app/data/repositories/products/product_repository.dart';
import 'package:warehouse_accounting_app/domain/models/user.dart';

class ScannerViewModel extends ChangeNotifier {
  ScannerViewModel({
    required this._productRepository,
    required this._authRepository,
  });

  final ProductRepository _productRepository;
  final AuthRepository _authRepository;

  bool _productFound = false;

  bool get productFound => _productFound;

  bool get canAddProduct =>
      _authRepository.currentUser!.role.index >= UserRole.worker.index;

  Future<void> findProduct(String uuid) async {
    await _productRepository.sync();
    final product = await _productRepository.getProductById(uuid);
    _productFound = product != null;
    notifyListeners();
  }
}
