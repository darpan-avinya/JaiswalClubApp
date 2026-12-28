import 'package:material_ui/material_ui.dart';

import '../../../core/di/injection_container.dart';
import '../../../l10n/app_localizations.dart';
import '../../content/bloc/content_cubit.dart';
import '../../content/widgets/content_view.dart';
import '../models/membership.dart';
import '../repository/membership_repository.dart';

/// Loading, error and "nothing yet" around the membership details.
class MembershipView extends StatelessWidget {
  const MembershipView({super.key, required this.builder});

  final List<Widget> Function(BuildContext context, Membership membership)
  builder;

  @override
  Widget build(BuildContext context) => ContentView<Membership>(
    create: () => ContentCubit<Membership>(
      () => sl<MembershipRepository>().getMembership(),
    ),
    isEmpty: (membership) => membership.isEmpty,
    emptyMessage: AppLocalizations.of(context).noMembershipDetails,
    emptyIcon: Icons.card_membership_outlined,
    builder: builder,
  );
}
