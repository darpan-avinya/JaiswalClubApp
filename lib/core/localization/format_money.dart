import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// [amount] in rupees, grouped the Indian way, in the chosen language. Paise are
/// shown only when there are some.
String formatRupees(BuildContext context, num amount) => NumberFormat.currency(
  locale: '${Localizations.localeOf(context).languageCode}_IN',
  symbol: '₹',
  decimalDigits: amount == amount.roundToDouble() ? 0 : 2,
).format(amount);
