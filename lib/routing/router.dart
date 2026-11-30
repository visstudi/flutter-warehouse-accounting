import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:sandbox_app1/data/repositories/auth/auth_repository.dart';
import 'package:sandbox_app1/data/repositories/products/product_repository.dart';
import 'package:sandbox_app1/routing/routes.dart';
import 'package:sandbox_app1/ui/auth/login/view_models/login_viewmodel.dart';
import 'package:sandbox_app1/ui/auth/login/widgets/login_screen.dart';
import 'package:sandbox_app1/ui/core/ui/nav_bar.dart';
import 'package:sandbox_app1/ui/products/view_models/products_add_viewmodel.dart';
import 'package:sandbox_app1/ui/products/view_models/products_detail_viewmodel.dart';
import 'package:sandbox_app1/ui/products/view_models/products_viewmodel.dart';
import 'package:sandbox_app1/ui/products/widgets/products_add_screen.dart';
import 'package:sandbox_app1/ui/products/widgets/products_detail_screen.dart';
import 'package:sandbox_app1/ui/products/widgets/products_screen.dart';
import 'package:sandbox_app1/ui/profile/widgets/profile_screen.dart';
import 'package:sandbox_app1/ui/profile/view_models/profile_viewmodel.dart';
import 'package:sandbox_app1/ui/registration/viewmodels/registration_viewmodel.dart';
import 'package:sandbox_app1/ui/registration/widgets/registration_screen.dart';
import 'package:sandbox_app1/ui/scanner/viewmodels/scanner_viewmodel.dart';
import 'package:sandbox_app1/ui/scanner/widgets/scanner_screen.dart';

List<RouteBase> get _routes => [
  GoRoute(
    path: Routes.login,
    builder: (context, _) => ChangeNotifierProvider(
      create: (ctx) =>
          LoginViewModel(authRepository: ctx.read<AuthRepository>()),
      child: const LoginScreen(),
    ),
  ),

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
          GoRoute(
            path: Routes.products,
            builder: (context, _) => ChangeNotifierProvider(
              create: (ctx) => ProductsViewModel(
                productRepository: context.read<ProductRepository>(),
              )..loadProducts(),
              child: const ProductsScreen(),
            ),
            routes: [
              GoRoute(
                path: Routes.productAddRelative,
                builder: (context, state) => ChangeNotifierProvider(
                  create: (ctx) => ProductsAddViewModel(
                    productRepository: ctx.read<ProductRepository>(),
                  ),
                  child: ProductsAddScreen(),
                ),
              ),
              GoRoute(
                path: Routes.productScanRelative,
                builder: (context, state) => ChangeNotifierProvider(
                  create: (ctx) => ScannerViewModel(),
                  child: const ScannerScreen(),
                ),
              ),
              GoRoute(
                path: Routes.productDetailsRelative,
                builder: (context, state) {
                  final id = int.parse(state.pathParameters['id']!);
                  return ChangeNotifierProvider(
                    create: (ctx) => ProductsDetailViewModel(
                      productRepository: ctx.read<ProductRepository>(),
                      id: id,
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
          GoRoute(
            path: Routes.profile,
            builder: (context, _) => ChangeNotifierProvider(
              create: (ctx) => ProfileViewModel(),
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
);
