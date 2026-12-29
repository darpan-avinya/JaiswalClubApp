import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';

/// The only search box in the app: pill shaped, with a button to clear it.
class AppSearchField extends StatefulWidget {
  const AppSearchField({
    super.key,
    required this.hintText,
    required this.onChanged,
    this.delay = Duration.zero,
    this.autofocus = false,
  });

  final String hintText;
  final ValueChanged<String> onChanged;

  /// Waits until typing pauses this long, for searches that ask the server.
  final Duration delay;
  final bool autofocus;

  @override
  State<AppSearchField> createState() => _AppSearchFieldState();
}

class _AppSearchFieldState extends State<AppSearchField> {
  final _controller = TextEditingController();
  Timer? _wait;

  void _changed(String text) {
    // Shows or hides the clear button.
    setState(() {});
    _wait?.cancel();
    if (widget.delay == Duration.zero || text.isEmpty) {
      widget.onChanged(text.trim());
    } else {
      _wait = Timer(widget.delay, () => widget.onChanged(text.trim()));
    }
  }

  @override
  void dispose() {
    _wait?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    OutlineInputBorder border(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(100),
          borderSide: BorderSide(color: color, width: width),
        );

    return TextField(
      controller: _controller,
      onChanged: _changed,
      autofocus: widget.autofocus,
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: widget.hintText,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        prefixIcon: Icon(Icons.search, color: colors.primary),
        suffixIcon: _controller.text.isEmpty
            ? null
            : IconButton(
                tooltip: AppLocalizations.of(context).clearSearch,
                icon: const Icon(Icons.close),
                onPressed: () {
                  _controller.clear();
                  _changed('');
                },
              ),
        enabledBorder: border(colors.outlineVariant),
        focusedBorder: border(colors.primary, 1.5),
      ),
    );
  }
}
