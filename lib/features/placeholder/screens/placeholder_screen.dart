import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';

/// Stands in for a screen that is not built yet, with links to try navigation.
class PlaceholderScreen extends StatelessWidget {
  const PlaceholderScreen({
    super.key,
    required this.title,
    this.subtitle,
    this.links = const {},
    this.actions = const [],
  });

  final String title;
  final String? subtitle;

  /// Label to route path.
  final Map<String, String> links;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), actions: actions),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (subtitle != null)
              Text(subtitle!, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(AppLocalizations.of(context).comingSoon),
            const SizedBox(height: 16),
            for (final link in links.entries)
              Card(
                child: ListTile(
                  title: Text(link.key),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push(link.value),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
