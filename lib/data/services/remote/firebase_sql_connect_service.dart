import 'package:firebase_data_connect/firebase_data_connect.dart';
import 'package:uuid/uuid.dart';
import 'package:warehouse_accounting_app/dataconnect_generated/products/products.dart';
import 'package:warehouse_accounting_app/dataconnect_generated/users/users.dart';
import 'package:warehouse_accounting_app/domain/models/product.dart';
import 'package:warehouse_accounting_app/domain/models/user.dart';

class FirebaseSqlConnectService {
  FirebaseSqlConnectService({
    required this._usersConnector,
    required this._productsConnector,
  });

  final UsersConnector _usersConnector;
  final ProductsConnector _productsConnector;

  Future<List<ListProductsProducts>> getProducts() async {
    final result = await _productsConnector.listProducts().execute();
    return result.data.products;
  }

  Future<GetProductProduct?> getProductById(String id) async {
    final result = await _productsConnector.getProduct(id: id).execute();
    return result.data.product;
  }

  Future<void> createProduct(
    String? id,
    String name,
    String description,
    String imageUrl,
    ProductStatus status,
    DateTime takenAt,
    String takenById,
  ) async {
    await _productsConnector
        .createProduct(name: name)
        .id(id)
        .description(description)
        .imageUrl(imageUrl)
        .status(status.name)
        .takenAt(Timestamp.fromJson(takenAt.toUtc().toIso8601String()))
        .takenById(takenById)
        .execute();
  }

  Future<void> updateProductStatus(
    String id,
    ProductStatus newStatus,
    DateTime takenAt,
    String takenById,
  ) async {
    final result = await _productsConnector
        .updateProductStatus(
          id: id,
          status: newStatus == ProductStatus.free ? 'free' : 'taken',
        )
        .takenAt(Timestamp.fromJson(takenAt.toUtc().toIso8601String()))
        .takenById(takenById)
        .execute();
    if (result.data.product_updateMany == 0) {
      throw Exception('0 products were updated');
    }
  }

  Future<User?> getMyProfile() async {
    final result = await _usersConnector.getMyProfile().execute();
    final user = result.data.user;
    if (user == null) return null;
    return User(
      id: user.id,
      name: user.name ?? '',
      role: UserRole.values.byName(user.role ?? 'user'),
    );
  }

  Future<void> createProfile({String? name}) async {
    _usersConnector.createProfile(name: name ?? 'User').execute();
  }

  Future<void> setUserRole(String id, UserRole newRole) async {
    _usersConnector.setUserRole(id: id, role: newRole.name).execute();
  }
}
