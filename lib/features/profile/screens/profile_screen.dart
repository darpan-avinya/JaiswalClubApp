import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/router/route_names.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_button.dart';
import '../../auth/bloc/auth_bloc.dart';
import '../../auth/bloc/auth_event.dart';
import '../../auth/bloc/auth_state.dart';
import '../../auth/widgets/pending_approval_notice.dart';
import '../widgets/profile_labels.dart';
import '../widgets/profile_photo.dart';

/// The signed-in user's own details.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AuthBloc>().add(const AuthRefreshRequested());
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.profile)),
      body: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          if (state is! AuthAuthenticated) return const SizedBox.shrink();
          final user = state.user;
          final p = user.profile;
          final dob = p?.dateOfBirth;
          final place = [p?.city, p?.state].nonNulls.join(', ');
          final rows = <(String, String?)>[
            (l.mobileNumber, '+91 ${user.mobile}'),
            if (p?.hidePhoneNumber ?? false) (l.hidePhone, l.phoneHidden),
            (l.email, user.email),
            (
              l.dateOfBirth,
              dob == null ? null : DateFormat.yMMMd(l.localeName).format(dob),
            ),
            (l.gender, p?.gender == null ? null : genderLabel(l, p!.gender!)),
            (l.cityLabel, place.isEmpty ? null : place),
            (l.address, p?.address),
            (l.education, p?.education),
            (l.profession, p?.profession),
            (l.groupLabel, p?.wing ?? groupLabel(l, p?.group)),
          ];
          return SafeArea(
            top: false,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Center(
                  child: ProfilePhoto(path: p?.image, name: user.name),
                ),
                const SizedBox(height: 12),
                Text(
                  user.name,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleLarge,
                ),
                if (user.status == 'active')
                  Center(child: Chip(label: Text(l.statusActive))),
                const SizedBox(height: 12),
                const PendingApprovalNotice(),

                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        for (final (label, value) in rows)
                          if (value != null && value.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 6),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    flex: 2,
                                    child: Text(
                                      label,
                                      style: theme.textTheme.bodyMedium
                                          ?.copyWith(
                                            color: theme
                                                .colorScheme
                                                .onSurfaceVariant,
                                          ),
                                    ),
                                  ),
                                  Expanded(flex: 3, child: Text(value)),
                                ],
                              ),
                            ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                AppButton(
                  label: l.screenProfileEdit,
                  onPressed: () => context.push(RouteNames.editProfile),
                ),
                const SizedBox(height: 8),
                OutlinedButton(
                  onPressed: () => context.push(RouteNames.membershipStatus),
                  child: Text(l.membershipReceipt),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
