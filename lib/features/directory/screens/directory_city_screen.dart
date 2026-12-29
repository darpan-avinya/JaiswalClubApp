import 'package:material_ui/material_ui.dart';

import '../../../core/di/injection_container.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_green_app_bar.dart';
import '../../../shared/widgets/app_empty_view.dart';
import '../../content/widgets/paged_content_view.dart';
import '../models/directory_models.dart';
import '../repository/directory_repository.dart';
import '../widgets/city_card.dart';
import '../widgets/officer_card.dart';

/// The office bearers of one city, under their team names.
class DirectoryCityScreen extends StatelessWidget {
  const DirectoryCityScreen({super.key, this.city, this.art = 0});

  final DirectoryCity? city;

  /// Which drawn picture stands for a city with no photo.
  final int art;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final selected = city;
    return Scaffold(
      appBar: AppGreenAppBar(
        title: selected == DirectoryCity.national
            ? l.levelNational
            : selected?.name ?? l.moduleDirectory,
      ),
      body: selected == null
          ? AppEmptyView(
              message: l.noOfficeBearers,
              icon: Icons.groups_outlined,
            )
          : PagedContentView<DirectoryOfficer>(
              page: (page) =>
                  sl<DirectoryRepository>().getCityOfficers(selected.id, page),
              emptyMessage: l.noOfficeBearers,
              emptyIcon: Icons.groups_outlined,
              builder: (context, officers, _) => [
                if (selected != DirectoryCity.national) ...[
                  CityCard(city: selected, index: art),
                  const SizedBox(height: 8),
                ],
                // Each team once, in the order the server first names it.
                for (final team in {for (final o in officers) o.team}) ...[
                  if (team.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(4, 10, 4, 4),
                      child: Text(
                        switch (team) {
                          'Leaders' => l.teamLeaders,
                          'EventsAndFinance' => l.teamEventsFinance,
                          _ => team,
                        },
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  for (final officer in officers)
                    if (officer.team == team)
                      OfficerCard(officer: officer, canCall: true),
                ],
              ],
            ),
    );
  }
}
