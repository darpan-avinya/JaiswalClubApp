import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_list_card.dart';
import '../../../shared/widgets/developed_by.dart';
import '../models/content_models.dart';
import '../widgets/content_format.dart';
import '../widgets/content_view.dart';
import '../widgets/map_preview.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.tileContact)),
      body: ContentView<ContactInfo>(
        load: (repository) => repository.getContact(),
        // The credit below stays even before the office fills anything in.
        isEmpty: (_) => false,
        emptyMessage: l10n.noContact,
        emptyIcon: Icons.call_outlined,
        footer: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [Divider(), DevelopedBy()],
        ),
        builder: (context, info) {
          if (info.isEmpty) {
            return [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 48),
                child: Text(l10n.noContact, textAlign: TextAlign.center),
              ),
            ];
          }
          Widget row(
            IconData icon,
            String title,
            String value, {
            String? link,
            Widget end = const Icon(Icons.chevron_right),
          }) => AppListCard(
            icon: icon,
            title: title,
            subtitle: value,
            trailing: link == null ? null : end,
            onTap: link == null ? null : () => openLink(context, link),
          );
          final chat = dialNumber(info.whatsApp).replaceAll('+', '');
          // Brand name is read out and shown on long press.
          final links = [
            for (final (file, name, link) in [
              ('Facebook', l10n.facebook, info.facebook),
              ('Instagram', l10n.instagram, info.instagram),
              ('Youtube', l10n.youtube, info.youtube),
              (
                'WhatsApp',
                l10n.whatsApp,
                chat.isEmpty ? '' : 'https://wa.me/$chat',
              ),
            ])
              if (link.isNotEmpty) (file, name, link),
          ];

          return [
            if (info.mapUrl.isNotEmpty) ...[
              MapPreview(
                // A search link carries the place; otherwise the address.
                query:
                    Uri.tryParse(info.mapUrl)?.queryParameters['q'] ??
                    info.address,
                onTap: () => openLink(context, info.mapUrl),
              ),
              const SizedBox(height: 8),
            ],
            if (info.address.isNotEmpty)
              row(Icons.home_outlined, l10n.officeAddress, info.address),
            for (final phone in [info.phone, info.alternatePhone])
              if (phone.isNotEmpty)
                row(
                  Icons.call_outlined,
                  l10n.phone,
                  phone,
                  link: 'tel:${dialNumber(phone)}',
                  end: Text(l10n.call),
                ),
            if (info.email.isNotEmpty)
              row(
                Icons.mail_outline,
                l10n.email,
                info.email,
                link: 'mailto:${info.email}',
              ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                for (final (file, name, link) in links)
                  _SocialButton(
                    asset: 'assets/svg/$file.svg',
                    name: name,
                    onTap: () => openLink(context, link),
                  ),
              ],
            ),
          ];
        },
      ),
    );
  }
}

/// A social media logo in a circle.
class _SocialButton extends StatelessWidget {
  const _SocialButton({
    required this.asset,
    required this.name,
    required this.onTap,
  });

  final String asset;
  final String name;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return IconButton(
      tooltip: name,
      onPressed: onTap,
      padding: EdgeInsets.zero,
      icon: CircleAvatar(
        radius: 28,
        backgroundColor: colors.surface,
        child: SvgPicture.asset(asset, width: 32, height: 32),
      ),
    );
  }
}
