import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/localization/locale_cubit.dart';
import '../../../core/router/route_names.dart';
import '../../../l10n/app_localizations.dart';

/// First-launch language choice. Also reachable later from Guest Home and Menu.
class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  // A language's own name and badge stay the same in every UI language.
  static const _languages = [
    (code: 'gu', badge: 'ગુ', name: 'ગુજરાતી'),
    (code: 'hi', badge: 'हि', name: 'हिन्दी'),
    (code: 'en', badge: 'En', name: 'English'),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final selected =
        context.watch<LocaleCubit>().state?.languageCode ??
        Localizations.localeOf(context).languageCode;
    final translated = {
      'gu': l10n.languageNameGu,
      'hi': l10n.languageNameHi,
      'en': l10n.languageNameEn,
    };

    return Scaffold(
      appBar: context.canPop() ? AppBar(title: Text(l10n.language)) : null,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Image.asset('assets/images/logo.png', height: 120),
            const SizedBox(height: 24),
            Text(
              l10n.chooseLanguage,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            for (final language in _languages)
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(
                    color: language.code == selected
                        ? colors.primary
                        : colors.outlineVariant,
                    width: language.code == selected ? 2 : 1,
                  ),
                ),
                child: ListTile(
                  selected: language.code == selected,
                  leading: CircleAvatar(
                    backgroundColor: colors.primary.withValues(alpha: 0.1),
                    foregroundColor: colors.primary,
                    child: Text(language.badge),
                  ),
                  title: Text(language.name),
                  subtitle: Text(translated[language.code]!),
                  trailing: Icon(
                    language.code == selected
                        ? Icons.radio_button_checked
                        : Icons.radio_button_off,
                  ),
                  onTap: () =>
                      context.read<LocaleCubit>().select(language.code),
                ),
              ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () async {
                await context.read<LocaleCubit>().select(selected);
                if (!context.mounted) return;
                context.canPop()
                    ? context.pop()
                    : context.go(RouteNames.guestHome);
              },
              child: Text(l10n.continueLabel),
            ),
          ],
        ),
      ),
    );
  }
}
