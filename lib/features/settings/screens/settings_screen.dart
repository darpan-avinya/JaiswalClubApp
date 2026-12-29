import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/localization/failure_message.dart';
import '../../../core/localization/locale_cubit.dart';
// import '../../../core/router/route_names.dart';
import '../../../l10n/app_localizations.dart';
// import '../../../shared/widgets/app_list_card.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../../../shared/widgets/developed_by.dart';
import '../../auth/bloc/auth_bloc.dart';
import '../../auth/bloc/auth_event.dart';
import '../../auth/bloc/auth_state.dart';
import '../../auth/widgets/logout_button.dart';
import '../../language/screens/language_screen.dart';
import '../bloc/phone_privacy_cubit.dart';

/// Language, privacy, notifications and the account actions.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  void initState() {
    super.initState();
    // Saving sends the whole profile, so it has to be the latest one.
    context.read<AuthBloc>().add(const AuthRefreshRequested());
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final auth = context.watch<AuthBloc>().state;
    final user = auth is AuthAuthenticated ? auth.user : null;
    final language = Localizations.localeOf(context).languageCode;
    final hidden = user?.profile?.hidePhoneNumber ?? false;

    Widget heading(String text) => Padding(
      padding: const EdgeInsets.fromLTRB(4, 8, 4, 8),
      child: Text(text, style: theme.textTheme.titleMedium),
    );

    return Scaffold(
      appBar: AppBar(title: Text(l.screenSettings)),
      body: BlocListener<PhonePrivacyCubit, PhonePrivacyState>(
        listener: (context, state) {
          if (state.saved case final saved?) {
            context.read<AuthBloc>().add(AuthUserUpdated(saved));
            AppSnackBar.show(
              context,
              l.profileSaved,
              type: AppSnackType.success,
            );
          }
          if (state.failure case final failure?) {
            AppSnackBar.show(
              context,
              failureMessage(l, failure),
              type: AppSnackType.error,
            );
          }
        },
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverList.list(
                children: [
                  heading(l.language),
                  Wrap(
                    spacing: 8,
                    children: [
                      for (final option in LanguageScreen.languages)
                        ChoiceChip(
                          label: Text(option.name),
                          selected: option.code == language,
                          onSelected: (_) =>
                              context.read<LocaleCubit>().select(option.code),
                        ),
                    ],
                  ),
                  if (user != null &&
                      PhonePrivacyCubit.formFor(user, hide: hidden) !=
                          null) ...[
                    heading(l.privacy),
                    Card(
                      child: BlocBuilder<PhonePrivacyCubit, PhonePrivacyState>(
                        builder: (context, state) => SwitchListTile(
                          title: Text(l.hidePhone),
                          value: hidden,
                          onChanged: state.saving
                              ? null
                              : (hide) => context
                                    .read<PhonePrivacyCubit>()
                                    .save(user, hide: hide),
                        ),
                      ),
                    ),
                  ],
                  heading(l.moduleNotifications),
                  Card(
                    // Push messages are not set up yet.
                    child: SwitchListTile(
                      title: Text(l.pushNotifications),
                      subtitle: Text(l.notAvailableYet),
                      value: false,
                      onChanged: null,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // AppListCard(
                  //   icon: Icons.edit_outlined,
                  //   title: l.screenProfileEdit,
                  //   onTap: () => context.push(RouteNames.editProfile),
                  // ),
                  // AppListCard(
                  //   icon: Icons.call_outlined,
                  //   title: l.tileContact,
                  //   onTap: () => context.push('/contact'),
                  // ),
                  const SizedBox(height: 16),
                  OutlinedButton.icon(
                    icon: const Icon(Icons.logout),
                    label: Text(l.logout),
                    onPressed: () => confirmLogout(context),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    style: TextButton.styleFrom(
                      foregroundColor: theme.colorScheme.error,
                    ),
                    onPressed: () => context.push('/settings/delete-account'),
                    child: Text(l.screenSettingsDeleteAccount),
                  ),
                ],
              ),
            ),
            // Stays at the bottom when the screen is taller than the list.
            const SliverFillRemaining(
              hasScrollBody: false,
              child: SafeArea(
                top: false,
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: DevelopedBy(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
