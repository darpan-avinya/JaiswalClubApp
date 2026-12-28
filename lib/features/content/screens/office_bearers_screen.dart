import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/router/route_names.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_avatar.dart';
import '../../../shared/widgets/app_list_card.dart';
import '../../auth/bloc/auth_bloc.dart';
import '../../auth/bloc/auth_state.dart';
import '../models/content_models.dart';
import '../widgets/content_format.dart';
import '../widgets/paged_content_view.dart';

class OfficeBearersScreen extends StatefulWidget {
  const OfficeBearersScreen({super.key});

  @override
  State<OfficeBearersScreen> createState() => _OfficeBearersScreenState();
}

class _OfficeBearersScreenState extends State<OfficeBearersScreen> {
  /// Null shows every level.
  BearerLevel? _level;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final loggedIn = context.watch<AuthBloc>().state is AuthAuthenticated;
    final filters = <BearerLevel?, String>{
      null: l10n.filterAll,
      BearerLevel.national: l10n.levelNational,
      BearerLevel.state: l10n.stateLabel,
      BearerLevel.city: l10n.cityLabel,
    };

    return Scaffold(
      appBar: AppBar(title: Text(l10n.tileOfficeBearers)),
      body: PagedContentView<OfficeBearer>(
        load: (repository, page) => repository.getOfficeBearers(page),
        emptyMessage: l10n.noOfficeBearers,
        emptyIcon: Icons.groups_outlined,
        builder: (context, bearers, hasMore) {
          final shown = [
            for (final b in bearers)
              if (_level == null || b.level == _level) b,
          ];
          return [
            Wrap(
              spacing: 8,
              children: [
                for (final MapEntry(key: level, value: name) in filters.entries)
                  ChoiceChip(
                    label: Text(name),
                    selected: _level == level,
                    onSelected: (_) => setState(() => _level = level),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            if (shown.isEmpty && !hasMore)
              Padding(
                padding: const EdgeInsets.all(32),
                child: Text(l10n.noOfficeBearers, textAlign: TextAlign.center),
              ),
            for (final bearer in shown) _card(bearer, loggedIn),
          ];
        },
      ),
    );
  }

  Widget _card(OfficeBearer bearer, bool loggedIn) {
    final l10n = AppLocalizations.of(context);
    final phone = bearer.phone;
    return AppListCard(
      leading: AppAvatar(name: bearer.name, imageUrl: bearer.photoUrl),
      title: bearer.name,
      subtitle: [
        [bearer.role, bearer.city].where((s) => s.isNotEmpty).join(' · '),
        if (!loggedIn && bearer.sharesPhone)
          '🔒 ${l10n.loginForPhone}'
        else if (loggedIn)
          ?phone,
      ].join('\n'),
      trailing: loggedIn && phone != null
          ? IconButton(
              tooltip: l10n.call,
              icon: const Icon(Icons.call_outlined),
              onPressed: () => openLink(context, 'tel:${dialNumber(phone)}'),
            )
          : null,
      onTap: loggedIn || !bearer.sharesPhone
          ? null
          : () => context.push(RouteNames.login),
    );
  }
}
