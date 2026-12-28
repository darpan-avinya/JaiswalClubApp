import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/localization/failure_message.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_error_view.dart';
import '../../../shared/widgets/app_shimmer.dart';
import '../bloc/guest_home_cubit.dart';
import 'banner_slider.dart';

/// The server's banners, on both Home screens.
class HomeBanners extends StatelessWidget {
  const HomeBanners({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return BlocBuilder<GuestHomeCubit, GuestHomeState>(
      builder: (context, state) => switch (state) {
        GuestHomeLoading() => AppShimmer(
          height: BannerSlider.heightOf(context),
          borderRadius: BannerSlider.radius,
        ),
        GuestHomeFailure(:final failure) => AppErrorView(
          message: failureMessage(l, failure),
          onRetry: () => context.read<GuestHomeCubit>().load(),
        ),
        GuestHomeLoaded(:final data) =>
          data.banners.isEmpty
              ? const SizedBox.shrink()
              : BannerSlider(banners: data.banners),
      },
    );
  }
}
