import 'package:intl/intl.dart';

class CurrencyFormatter {
  CurrencyFormatter._();

  static final NumberFormat _idrFormatter = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );

  static final NumberFormat _compactFormatter = NumberFormat.compact(
    locale: 'id_ID',
  );

  static String format(double amount) {
    return _idrFormatter.format(amount);
  }

  static String formatCompact(double amount) {
    return 'Rp ${_compactFormatter.format(amount)}';
  }

  static String formatNoSymbol(double amount) {
    return NumberFormat('#,##0', 'id_ID').format(amount);
  }

  static double? parse(String value) {
    try {
      final cleaned = value.replaceAll(RegExp(r'[^0-9]'), '');
      return double.tryParse(cleaned);
    } catch (_) {
      return null;
    }
  }
}

