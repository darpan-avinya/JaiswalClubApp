import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_green_app_bar.dart';
import '../../../shared/widgets/app_avatar.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_empty_view.dart';
import '../../../shared/widgets/whatsapp_icon.dart';
import '../../content/widgets/content_format.dart';
import '../models/directory_models.dart';

/// The tapped office bearer. Call and WhatsApp show only when the server
/// gave the number.
class OfficerProfileScreen extends StatelessWidget {
  const OfficerProfileScreen({super.key, this.officer});

  final DirectoryOfficer? officer;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final person = officer;
    return Scaffold(
      appBar: AppGreenAppBar(title: l.screenDirectoryOfficer),
      body: person == null
          ? AppEmptyView(message: l.noOfficeBearers, icon: Icons.person_outline)
          : _content(context, l, person),
    );
  }

  Widget _content(
    BuildContext context,
    AppLocalizations l,
    DirectoryOfficer person,
  ) {
    final theme = Theme.of(context);
    final phone = person.phone;
    final rows = [
      (l.cityLabel, person.city),
      (l.mobileNumber, phone ?? ''),
    ].where((row) => row.$2.isNotEmpty).toList();

    return SafeArea(
      top: false,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: AppAvatar(
              name: person.name,
              imageUrl: person.photoUrl,
              radius: 48,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            person.name,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleLarge,
          ),
          Center(
            child: Chip(
              label: Text(
                [
                  person.role,
                  person.city,
                ].where((s) => s.isNotEmpty).join(' · '),
              ),
            ),
          ),
          if (rows.isNotEmpty) ...[
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    for (final (label, value) in rows)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                label,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ),
                            Expanded(child: Text(value)),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
          if (phone != null && phone.isNotEmpty) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: AppButton(
                    label: l.call,
                    icon: Icons.call_outlined,
                    onPressed: () =>
                        openLink(context, 'tel:${dialNumber(phone)}'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const WhatsAppIcon(),
                    label: Text(l.whatsApp),
                    onPressed: () => openLink(
                      context,
                      'https://wa.me/${dialNumber(phone).replaceAll('+', '')}',
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
