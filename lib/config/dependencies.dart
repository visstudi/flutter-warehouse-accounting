import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:warehouse_accounting_app/data/repositories/auth/auth_repository.dart';
import 'package:warehouse_accounting_app/data/repositories/products/product_repository.dart';
import 'package:warehouse_accounting_app/data/repositories/products/product_repository_dev.dart';
import 'package:warehouse_accounting_app/data/services/local/local_db_service.dart';
import 'package:warehouse_accounting_app/data/services/remote/firebase_auth_service.dart';
import 'package:warehouse_accounting_app/data/services/remote/firebase_sql_connect_service.dart';

import '../data/repositories/auth/auth_repository_dev.dart';

List<SingleChildWidget> get providers => [
  Provider(create: (context) => LocalDbService()),
  Provider(create: (context) => FirebaseAuthService(FirebaseAuth.instance)),
  Provider(create: (context) => FirebaseSqlConnectService()),
  ChangeNotifierProvider(
    create: (context) =>
        AuthRepositoryDev(localDbService: context.read()) as AuthRepository,
  ),
  ChangeNotifierProvider(
    create: (context) =>
        ProductRepositoryDev(localDbService: context.read())
            as ProductRepository,
  ),
];
