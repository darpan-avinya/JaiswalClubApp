import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/di/injection_container.dart';
import '../../../l10n/app_localizations.dart';
// import '../../../shared/widgets/app_list_card.dart';
import '../../../shared/widgets/app_green_app_bar.dart';
import '../../../shared/widgets/app_search_field.dart';
import '../../content/widgets/paged_content_view.dart';
import '../models/directory_models.dart';
import '../repository/directory_repository.dart';
import '../widgets/city_card.dart';

/// National office bearers and the grid of cities, searched by city name.
/// People are searched from the app bar.
class DirectoryScreen extends StatefulWidget {
  const DirectoryScreen({super.key});

  @override
  State<DirectoryScreen> createState() => _DirectoryScreenState();
}

class _DirectoryScreenState extends State<DirectoryScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppGreenAppBar(
        title: l.moduleDirectory,
        actions: [
          IconButton(
            tooltip: l.searchOfficers,
            icon: const Icon(Icons.person_search_outlined),
            onPressed: () => context.push('/directory/search'),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: AppSearchField(
              hintText: l.searchCity,
              delay: const Duration(milliseconds: 400),
              onChanged: (query) => setState(() => _query = query),
            ),
          ),
          // if (_query.isEmpty)
          //   Padding(
          //     padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          //     child: AppListCard(
          //       icon: Icons.account_balance_outlined,
          //       title: l.levelNational,
          //       onTap: () => context.push(
          //         '/directory/city',
          //         extra: DirectoryCity.national,
          //       ),
          //     ),
          //   ),
          Expanded(
            child: PagedContentView<DirectoryCity>(
              // Starts over when the words change.
              key: ValueKey(_query),
              page: (page) => sl<DirectoryRepository>().getCities(_query, page),
              emptyMessage: _query.isEmpty ? l.noCities : l.nothingFound,
              emptyIcon: Icons.location_city_outlined,
              builder: (context, cities, _) => [
                LayoutBuilder(
                  builder: (context, box) => Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      for (final (index, city) in cities.indexed)
                        SizedBox(
                          // Two to a row; rounding must not wrap the second.
                          width: (box.maxWidth - 10) / 2 - 0.1,
                          child: CityCard(
                            city: city,
                            index: index,
                            // The city's screen draws the same picture.
                            onTap: () => context.push(
                              '/directory/city?art=$index',
                              extra: city,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
