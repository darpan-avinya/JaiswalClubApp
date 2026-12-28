import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// [date] as in the approved design (05 Jan 2027), in the chosen language.
/// Empty when there is no date.
String formatDate(BuildContext context, DateTime? date) => date == null
    ? ''
    : DateFormat(
        'dd MMM y',
        Localizations.localeOf(context).toLanguageTag(),
      ).format(date);
