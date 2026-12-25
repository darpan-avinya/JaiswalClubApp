import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/developed_by.dart';

/// Shown while the saved session and the app version are checked.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key, this.updateRequired = false});

  /// Blocks the app when the server no longer accepts this version.
  final bool updateRequired;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, box) => SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minWidth: box.maxWidth,
                minHeight: box.maxHeight,
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SizedBox.shrink(),
                    Column(
                      children: [
                        Image.asset(
                          'assets/images/logo.png',
                          width: 180,
                          height: 180,
                          semanticLabel: l10n.appName,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          l10n.appName,
                          textAlign: TextAlign.center,
                          style: textTheme.headlineMedium?.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                        if (updateRequired) ...[
                          const SizedBox(height: 32),
                          Text(l10n.updateTitle, style: textTheme.titleLarge),
                          const SizedBox(height: 8),
                          Text(
                            l10n.updateMessage,
                            textAlign: TextAlign.center,
                            style: textTheme.bodyLarge,
                          ),
                        ],
                      ],
                    ),
                    const DevelopedBy(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
