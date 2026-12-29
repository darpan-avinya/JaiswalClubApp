import 'package:material_ui/material_ui.dart';

import '../../../core/di/injection_container.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_green_app_bar.dart';
import '../../../shared/widgets/app_search_field.dart';
import '../../content/widgets/paged_content_view.dart';
import '../models/directory_models.dart';
import '../repository/directory_repository.dart';
import '../widgets/officer_card.dart';

/// Every office bearer, narrowed by name, city or post as the user types; the
/// server matches all three.
class DirectorySearchScreen extends StatefulWidget {
  const DirectorySearchScreen({super.key});

  @override
  State<DirectorySearchScreen> createState() => _DirectorySearchScreenState();
}

class _DirectorySearchScreenState extends State<DirectorySearchScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppGreenAppBar(title: l.screenDirectorySearch),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: AppSearchField(
              hintText: l.directorySearchHint,
              // Asks the server once typing pauses, not on every letter.
              delay: const Duration(milliseconds: 400),
              autofocus: true,
              onChanged: (query) => setState(() => _query = query),
            ),
          ),
          Expanded(
            child: PagedContentView<DirectoryOfficer>(
              // Starts over when the words change.
              key: ValueKey(_query),
              page: (page) => sl<DirectoryRepository>().search(_query, page),
              emptyMessage: _query.isEmpty ? l.noOfficeBearers : l.nothingFound,
              emptyIcon: Icons.search_off,
              builder: (context, officers, _) => [
                for (final officer in officers)
                  OfficerCard(officer: officer, showCity: true),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
