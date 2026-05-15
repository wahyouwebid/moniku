class RouteNames {
  RouteNames._();

  static const String splash = '/';
  static const String home = '/home';
  static const String transaction = '/transaction';
  static const String savings = '/savings';
  static const String notes = '/notes';
  static const String settings = '/settings';
  static const String addTransaction = '/transaction/add';
  static const String editTransaction = '/transaction/edit/:id';
  static const String addSavings = '/savings/add';
  static const String editSavings = '/savings/edit/:id';

  // Helper untuk path dinamis dengan ID
  static String editTransactionPath(int id) => '/transaction/edit/$id';
  static String editSavingsPath(int id) => '/savings/edit/$id';
}
