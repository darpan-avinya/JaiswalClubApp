import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';

/// The only way to show a bottom sheet: drag handle, title, close button and
/// scrollable content that stays above the keyboard. It takes at most 70% of
/// the screen. [header] stays put above the scrolling content; with [fill] the
/// sheet keeps that height however little there is to show.
Future<T?> showAppBottomSheet<T>(
  BuildContext context, {
  required String title,
  required WidgetBuilder builder,
  Widget? header,
  bool fill = false,
}) {
  return showModalBottomSheet<T>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    useSafeArea: true,
    // The height is set below, as it depends on the keyboard.
    constraints: const BoxConstraints(maxWidth: 640),
    builder: (context) {
      final keyboard = MediaQuery.viewInsetsOf(context).bottom;
      // The theme's drag handle sits above this content and counts too.
      final limit =
          MediaQuery.sizeOf(context).height * 0.7 - kMinInteractiveDimension;
      final content = Column(
        mainAxisSize: fill ? MainAxisSize.max : MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 8, 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                IconButton(
                  tooltip: AppLocalizations.of(context).close,
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
          if (header != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: header,
            ),
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
              child: builder(context),
            ),
          ),
        ],
      );
      return ConstrainedBox(
        // Room for the keyboard is added, so the list does not get tiny.
        constraints: BoxConstraints(maxHeight: limit + keyboard),
        child: Padding(
          padding: EdgeInsets.only(bottom: keyboard),
          child: SafeArea(top: false, child: content),
        ),
      );
    },
  );
}

/// The only way to ask for confirmation: a centred [icon], title and question
/// above a Cancel and a confirm button. Returns `true` when confirmed, `false`
/// on cancel, swipe down or a tap outside. Set [destructive] for actions that
/// cannot be undone or that end the session.
Future<bool> showAppConfirmSheet(
  BuildContext context, {
  required IconData icon,
  required String title,
  required String message,
  required String confirmLabel,
  bool destructive = false,
}) async {
  final confirmed = await showModalBottomSheet<bool>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (context) {
      final theme = Theme.of(context);
      final colors = theme.colorScheme;
      final accent = destructive ? colors.error : colors.primary;
      return SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 34,
                backgroundColor: accent.withValues(alpha: 0.1),
                child: Icon(icon, color: accent, size: 30),
              ),
              const SizedBox(height: 20),
              Text(
                title,
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              Text(
                message,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 28),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(52),
                        foregroundColor: colors.onSurface,
                        side: BorderSide(color: colors.outlineVariant),
                      ),
                      onPressed: () => Navigator.pop(context, false),
                      child: Text(AppLocalizations.of(context).cancel),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: accent,
                        foregroundColor: destructive
                            ? colors.onError
                            : colors.onPrimary,
                      ),
                      onPressed: () => Navigator.pop(context, true),
                      child: Text(confirmLabel),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
  return confirmed ?? false;
}
