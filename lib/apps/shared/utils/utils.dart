import 'package:intl/intl.dart';

String formatRupiah(double amount, {bool withDecimals = false, bool symbolHasSpace = false}) {
  final decimalDigits = withDecimals ? 2 : 0;
  // Use Indonesian locale
  final formatter = NumberFormat.currency(
    locale: 'id_ID',
    symbol: '',
    decimalDigits: decimalDigits,
  );

  String formatted = formatter.format(amount);
  // intl may produce "Rp 15.000.000" (with a space). If you prefer no space, remove it:
  if (!symbolHasSpace) {
    formatted = formatted.replaceFirst('Rp ', 'Rp');
  }
  return formatted;
}