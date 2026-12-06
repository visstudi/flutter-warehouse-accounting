import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:warehouse_accounting_app/data/repositories/auth/auth_repository.dart';
import 'package:warehouse_accounting_app/data/repositories/products/product_repository.dart';
import 'package:warehouse_accounting_app/routing/routes.dart';
import 'package:warehouse_accounting_app/ui/auth/login/view_models/login_viewmodel.dart';
import 'package:warehouse_accounting_app/ui/auth/login/widgets/login_screen.dart';
import 'package:warehouse_accounting_app/ui/core/ui/nav_bar.dart';
import 'package:warehouse_accounting_app/ui/products/view_models/products_add_viewmodel.dart';
import 'package:warehouse_accounting_app/ui/products/view_models/products_detail_viewmodel.dart';
import 'package:warehouse_accounting_app/ui/products/view_models/products_viewmodel.dart';
import 'package:warehouse_accounting_app/ui/products/widgets/products_add_screen.dart';
import 'package:warehouse_accounting_app/ui/products/widgets/products_detail_screen.dart';
import 'package:warehouse_accounting_app/ui/products/widgets/products_screen.dart';
import 'package:warehouse_accounting_app/ui/profile/widgets/profile_screen.dart';
import 'package:warehouse_accounting_app/ui/profile/view_models/profile_viewmodel.dart';
import 'package:warehouse_accounting_app/ui/registration/viewmodels/registration_viewmodel.dart';
import 'package:warehouse_accounting_app/ui/registration/widgets/registration_screen.dart';
import 'package:warehouse_accounting_app/ui/scanner/viewmodels/scanner_viewmodel.dart';
import 'package:warehouse_accounting_app/ui/scanner/widgets/scanner_screen.dart';

class TooltipDismissObserver extends NavigatorObserver {
  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    Tooltip.dismissAllToolTips();
    super.didPop(route, previousRoute);
  }
}

List<RouteBase> get _routes => [
  // /login
  GoRoute(
    path: Routes.login,
    builder: (context, _) => ChangeNotifierProvider(
      create: (ctx) =>
          LoginViewModel(authRepository: ctx.read<AuthRepository>()),
      child: const LoginScreen(),
    ),
  ),

  // /register
  GoRoute(
    path: Routes.register,
    builder: (context, _) => ChangeNotifierProvider(
      create: (ctx) =>
          RegistrationViewModel(authRepository: ctx.read<AuthRepository>()),
      child: const RegistrationScreen(),
    ),
  ),

  StatefulShellRoute.indexedStack(
    builder: (context, state, navigationShell) =>
        NavBar(navigationShell: navigationShell),
    branches: [
      StatefulShellBranch(
        routes: [
          // /products
          GoRoute(
            path: Routes.products,
            builder: (context, _) => ChangeNotifierProvider(
              create: (ctx) => ProductsViewModel(
                productRepository: context.read<ProductRepository>(),
                authRepository: context.read<AuthRepository>(),
              )..loadProducts(),
              child: const ProductsScreen(),
            ),
            routes: [
              // /products/add
              GoRoute(
                name: Routes.productAddName,
                path: Routes.productAddRelative,
                builder: (context, state) => ChangeNotifierProvider(
                  create: (ctx) => ProductsAddViewModel(
                    productRepository: ctx.read<ProductRepository>(),
                    authRepository: ctx.read<AuthRepository>(),
                    id: state.uri.queryParameters['id'],
                  ),
                  child: ProductsAddScreen(),
                ),
              ),

              // /products/scan
              GoRoute(
                path: Routes.productScanRelative,
                builder: (context, state) => ChangeNotifierProvider(
                  create: (ctx) => ScannerViewModel(
                    productRepository: ctx.read<ProductRepository>(),
                    authRepository: ctx.read<AuthRepository>(),
                  ),
                  child: const ScannerScreen(),
                ),
              ),

              // /products/:id
              GoRoute(
                name: Routes.productDetailsName,
                path: Routes.productDetailsRelative,
                builder: (context, state) {
                  final id = state.pathParameters['id']!;
                  final canChangeStatus =
                      state.uri.queryParameters['canChangeStatus'] == 'true';

                  return ChangeNotifierProvider(
                    create: (ctx) => ProductsDetailViewModel(
                      productRepository: ctx.read<ProductRepository>(),
                      authRepository: ctx.read<AuthRepository>(),
                      id: id,
                      canChangeStatus: canChangeStatus,
                    )..load(),
                    child: ProductsDetailScreen(),
                  );
                },
              ),
            ],
          ),
        ],
      ),
      StatefulShellBranch(
        routes: [
          // /profile
          GoRoute(
            path: Routes.profile,
            builder: (context, _) => ChangeNotifierProvider(
              create: (ctx) =>
                  ProfileViewModel(authRepository: ctx.read<AuthRepository>())
                    ..load(),
              child: const ProfileScreen(),
            ),
          ),
        ],
      ),
    ],
  ),
];

GoRouter createRouter(AuthRepository authRepository) => GoRouter(
  initialLocation: Routes.products,
  redirect: ((context, state) async {
    final loggedIn = await context.read<AuthRepository>().isAuthenticated;
    final location = state.matchedLocation;

    const publicRoutes = [Routes.login, Routes.register];
    final isPublic = publicRoutes.contains(location);

    if (!loggedIn && !isPublic) {
      return Routes.login;
    }

    if (loggedIn && isPublic) {
      return Routes.products;
    }

    return null;
  }),
  refreshListenable: authRepository,
  routes: _routes,
  debugLogDiagnostics: true,
  observers: [TooltipDismissObserver()],
);
