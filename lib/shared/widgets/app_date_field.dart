import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import 'app_field_frame.dart';

/// A form field for a past date, such as a date of birth.
class AppDateField extends StatelessWidget {
  const AppDateField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.isRequired = false,
    this.enabled = true,
  });

  final String label;
  final DateTime? value;
  final ValueChanged<DateTime> onChanged;
  final bool isRequired;
  final bool enabled;

  Future<void> _pick(BuildContext context) async {
    FocusScope.of(context).unfocus();
    final picked = await showDatePicker(
      context: context,
      initialDate: value ?? DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) onChanged(picked);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final date = value;
    return FormField<DateTime>(
      validator: (_) => isRequired && value == null ? l.requiredField : null,
      builder: (field) => AppFieldFrame(
        label: label,
        isRequired: isRequired,
        child: InkWell(
          onTap: enabled ? () => _pick(context) : null,
          child: InputDecorator(
            decoration: InputDecoration(
              errorText: field.errorText,
              enabled: enabled,
              suffixIcon: const Padding(
                padding: EdgeInsets.only(right: 8),
                child: Icon(Icons.calendar_today_outlined, size: 18),
              ),
            ),
            child: Text(
              date == null
                  ? l.select
                  : DateFormat.yMMMd(l.localeName).format(date),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: date == null
                    ? Theme.of(context).colorScheme.outline
                    : null,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
