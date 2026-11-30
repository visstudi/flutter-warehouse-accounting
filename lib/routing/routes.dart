abstract final class Routes {
  static const login = '/login';
  static const register = '/register';
  static const profile = '/profile';
  static const products = '/products';
  static const productDetailsRelative = ':id';
  static const productScan = '$products/$productScanRelative';
  static const productScanRelative = 'scan';
  static const productAdd = '$products/$productAddRelative';
  static const productAddRelative = 'add';

  static String productDetailsWithId(int id) => '/products/$id';
}
