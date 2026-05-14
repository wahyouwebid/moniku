import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

/// TextInputFormatter yang auto-format angka ke format Rupiah (1.000.000)
/// saat user mengetik. Gunakan [CurrencyFormatter.parse] untuk membaca
/// nilai numeriknya kembali dari controller.
class RupiahInputFormatter extends TextInputFormatter {
  static final _formatter = NumberFormat('#,###', 'id_ID');

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // Jika kosong, kembalikan apa adanya
    if (newValue.text.isEmpty) return newValue;

    // Ambil hanya digit
    final digits = newValue.text.replaceAll(RegExp(r'[^\d]'), '');
    if (digits.isEmpty) return newValue.copyWith(text: '');

    final number = int.tryParse(digits) ?? 0;
    final formatted = _formatter.format(number);

    return newValue.copyWith(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}

