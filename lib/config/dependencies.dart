import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:warehouse_accounting_app/data/repositories/auth/auth_repository.dart';
import 'package:warehouse_accounting_app/data/repositories/auth/auth_repository_remote.dart';
import 'package:warehouse_accounting_app/data/repositories/products/product_repository.dart';
import 'package:warehouse_accounting_app/data/repositories/products/product_repository_dev.dart';
import 'package:warehouse_accounting_app/data/repositories/products/product_repository_remote.dart';
import 'package:warehouse_accounting_app/data/services/local/local_db_service.dart';
import 'package:warehouse_accounting_app/data/services/remote/firebase_auth_service.dart';
import 'package:warehouse_accounting_app/data/services/remote/firebase_sql_connect_service.dart';
import 'package:warehouse_accounting_app/dataconnect_generated/products/products.dart';
import 'package:warehouse_accounting_app/dataconnect_generated/users/users.dart';

import '../data/repositories/auth/auth_repository_dev.dart';

List<SingleChildWidget> get providers => [
  Provider(create: (context) => FirebaseAuthService(FirebaseAuth.instance)),
  Provider(create: (context) => LocalDbService()),
  Provider(
    create: (context) => FirebaseSqlConnectService(
      usersConnector: UsersConnector.instance,
      productsConnector: ProductsConnector.instance,
    ),
  ),

  ChangeNotifierProvider(
    create: (context) => AuthRepositoryRemote(
      firebaseAuthService: context.read(),
      firebaseSqlConnectService: context.read(),
    ) as AuthRepository,
  ),
  ChangeNotifierProvider(
    create: (context) => ProductRepositoryRemote(
      firebaseSqlConnectService: context.read(),
      localDbService: context.read(),
    ) as ProductRepository,
  ),
];
