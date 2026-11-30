import 'package:intl/intl.dart';

class CurrencyFormatter {
  CurrencyFormatter._();

  static final _formatter = NumberFormat.currency(
    locale: 'fr_FR',
    symbol: 'CFA',
    decimalDigits: 0,
  );

  static String format(num amount) => _formatter.format(amount);
}
