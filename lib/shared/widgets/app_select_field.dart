import 'package:material_ui/material_ui.dart';

import 'app_loading_indicator.dart';

import '../../l10n/app_localizations.dart';
import 'app_bottom_sheet.dart';
import 'app_field_frame.dart';

/// A form field that picks one of [options] from a bottom sheet.
class AppSelectField<T> extends StatelessWidget {
  const AppSelectField({
    super.key,
    required this.label,
    required this.options,
    required this.value,
    required this.onChanged,
    this.isRequired = false,
    this.enabled = true,
    this.loading = false,
    this.hint,
  });

  final String label;

  /// Value and the text shown for it.
  final List<(T, String)> options;
  final T? value;
  final ValueChanged<T> onChanged;
  final bool isRequired;
  final bool enabled;
  final bool loading;

  /// Shown under the field, for example why nothing can be chosen yet.
  final String? hint;

  /// Longer lists get a search box.
  static const searchFrom = 9;

  Future<void> _pick(BuildContext context) async {
    FocusScope.of(context).unfocus();
    final l = AppLocalizations.of(context);
    final searchable = options.length >= searchFrom;
    final query = ValueNotifier('');
    final picked = await showAppBottomSheet<T>(
      context,
      title: label,
      fill: searchable,
      header: searchable
          ? TextField(
              onChanged: (v) => query.value = v,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: l.search,
                prefixIcon: const Icon(Icons.search),
              ),
            )
          : null,
      builder: (context) => ValueListenableBuilder(
        valueListenable: query,
        builder: (context, typed, _) {
          final wanted = typed.trim().toLowerCase();
          final shown = [
            for (final o in options)
              if (o.$2.toLowerCase().contains(wanted)) o,
          ];
          return Column(
            children: [
              if (shown.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(options.isEmpty ? l.noOptions : l.noMatches),
                ),
              for (final (option, text) in shown)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(text),
                  trailing: option == value ? const Icon(Icons.check) : null,
                  onTap: () => Navigator.pop(context, option),
                ),
            ],
          );
        },
      ),
    );
    if (picked != null) onChanged(picked);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final text = options.where((o) => o.$1 == value).firstOrNull?.$2;
    return FormField<T>(
      validator: (_) => isRequired && value == null ? l.requiredField : null,
      builder: (field) => AppFieldFrame(
        label: label,
        isRequired: isRequired,
        child: InkWell(
          onTap: enabled && !loading ? () => _pick(context) : null,
          child: InputDecorator(
            decoration: InputDecoration(
              helperText: hint,
              helperMaxLines: 2,
              errorText: field.errorText,
              enabled: enabled,
              suffixIcon: loading
                  ? const Padding(
                      padding: EdgeInsets.only(right: 8),
                      child: AppLoader(size: 20),
                    )
                  : const Icon(Icons.arrow_drop_down),
            ),
            child: Text(
              text ?? l.select,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              // The text size of a typed field, so the boxes match.
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: text == null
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
