import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/localization/failure_message.dart';
import '../../../core/router/route_names.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_error_view.dart';
import '../../../shared/widgets/app_shimmer.dart';
import '../bloc/guest_home_cubit.dart';
import '../models/guest_home_model.dart';
import '../widgets/banner_slider.dart';
import '../widgets/quick_menu.dart';

/// Public landing screen: banners, shortcuts and the latest notice.
class GuestHomeScreen extends StatelessWidget {
  const GuestHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset('assets/images/logo.png', height: 34),
            const SizedBox(width: 10),
            Flexible(child: Text(l10n.appName)),
          ],
        ),
        actions: [
          IconButton(
            tooltip: l10n.language,
            icon: const Icon(Icons.translate),
            onPressed: () => context.push(RouteNames.language),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => context.read<GuestHomeCubit>().load(),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Only the server content waits; shortcuts always work.
            BlocBuilder<GuestHomeCubit, GuestHomeState>(
              builder: (context, state) => switch (state) {
                GuestHomeLoading() => AppShimmer(
                  height: BannerSlider.heightOf(context),
                  borderRadius: BannerSlider.radius,
                ),
                GuestHomeFailure(:final failure) => AppErrorView(
                  message: failureMessage(l10n, failure),
                  onRetry: () => context.read<GuestHomeCubit>().load(),
                ),
                GuestHomeLoaded(:final data) =>
                  data.banners.isEmpty
                      ? const SizedBox.shrink()
                      : BannerSlider(banners: data.banners),
              },
            ),
            const SizedBox(height: 12),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: colors.secondary,
                foregroundColor: colors.onSecondary,
              ),
              onPressed: () => context.push(RouteNames.login),
              child: Text(l10n.becomeMember),
            ),
            const SizedBox(height: 16),
            QuickMenu(items: _shortcuts(context, l10n)),
            BlocBuilder<GuestHomeCubit, GuestHomeState>(
              builder: (context, state) => switch (state) {
                GuestHomeLoaded(
                  data: GuestHomeModel(latestNotice: final notice?),
                ) =>
                  _LatestNotice(notice: notice),
                _ => const SizedBox.shrink(),
              },
            ),
          ],
        ),
      ),
    );
  }

  List<QuickMenuItem> _shortcuts(BuildContext context, AppLocalizations l10n) {
    // Tabs are switched to; other screens open on top of Home.
    QuickMenuItem tab(IconData icon, String label, String path) =>
        (icon: icon, label: label, onTap: () => context.go(path));
    QuickMenuItem page(IconData icon, String label, String path) =>
        (icon: icon, label: label, onTap: () => context.push(path));

    return [
      tab(Icons.event_outlined, l10n.navEvents, RouteNames.guestEvents),
      tab(Icons.campaign_outlined, l10n.navNotices, RouteNames.guestNotices),
      page(Icons.record_voice_over_outlined, l10n.tileTrustee, '/trustee'),
      page(Icons.groups_outlined, l10n.tileOfficeBearers, '/office-bearers'),
      tab(
        Icons.photo_library_outlined,
        l10n.navGallery,
        RouteNames.guestGallery,
      ),
      page(Icons.play_circle_outline, l10n.tileVideos, '/videos'),
      page(Icons.call_outlined, l10n.tileContact, '/contact'),
      page(Icons.favorite_outline, l10n.tileBiodata, '/non-member/fee'),
    ];
  }
}

class _LatestNotice extends StatelessWidget {
  const _LatestNotice({required this.notice});

  final HomeNotice notice;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final date = notice.date;
    final details = [
      if (date != null)
        DateFormat.yMMMd(Localizations.localeOf(context).toLanguageTag())
            .format(date),
      if (notice.audience.isNotEmpty) notice.audience,
    ].join(' · ');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 16),
        Text(l10n.latestNotice, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 4),
        Card(
          child: ListTile(
            leading: const Icon(Icons.campaign_outlined),
            title: Text(notice.title),
            subtitle: Text(details),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/notices/detail'),
          ),
        ),
      ],
    );
  }
}
