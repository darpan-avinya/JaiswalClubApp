import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/di/injection_container.dart';
import '../../../core/error/result.dart';
import '../../../core/localization/failure_message.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_empty_view.dart';
import '../../../shared/widgets/app_error_view.dart';
import '../../../shared/widgets/app_loading_indicator.dart';
import '../bloc/content_cubit.dart';
import '../repository/content_repository.dart';

/// Loading, error, empty and pull to refresh for one content screen.
class ContentView<T> extends StatelessWidget {
  const ContentView({
    super.key,
    this.load,
    this.create,
    required this.builder,
    required this.isEmpty,
    required this.emptyMessage,
    required this.emptyIcon,
    this.footer,
    this.loading,
  }) : assert((load == null) != (create == null));

  /// Reads the content. Give this or [create].
  final Future<Result<T>> Function(ContentRepository)? load;

  /// A cubit that loads in its own way.
  final ContentCubit<T> Function()? create;

  /// Returns the children of a scrolling list.
  final List<Widget> Function(BuildContext context, T data) builder;

  final bool Function(T data) isEmpty;
  final String emptyMessage;
  final IconData emptyIcon;

  /// Stays at the bottom of the screen, or follows long content.
  final Widget? footer;

  /// Shown while loading instead of the loader.
  final Widget? loading;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ContentCubit<T>>(
      // A new language means new content from the server.
      key: ValueKey(Localizations.localeOf(context)),
      create: (_) =>
          (create?.call() ??
                ContentCubit<T>(() => load!(sl<ContentRepository>())))
            ..load(),
      child: BlocBuilder<ContentCubit<T>, ContentState<T>>(
        builder: (context, state) {
          final cubit = context.read<ContentCubit<T>>();
          return switch (state) {
            ContentLoading() =>
              loading ?? const Center(child: AppLoadingIndicator()),
            ContentFailure(:final failure) => AppErrorView(
              message: failureMessage(AppLocalizations.of(context), failure),
              onRetry: cubit.load,
            ),
            ContentLoaded(:final data) => RefreshIndicator(
              onRefresh: cubit.load,
              child: isEmpty(data)
                  ? AppEmptyView(message: emptyMessage, icon: emptyIcon)
                  : _list(context, data),
            ),
          };
        },
      ),
    );
  }

  Widget _list(BuildContext context, T data) {
    final bottom = footer;
    final end = 16 + MediaQuery.paddingOf(context).bottom;
    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverPadding(
          padding: EdgeInsets.fromLTRB(16, 16, 16, bottom == null ? end : 0),
          sliver: SliverList.list(children: builder(context, data)),
        ),
        if (bottom != null)
          // Takes the space left over, so short content ends at the bottom.
          SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: EdgeInsets.fromLTRB(16, 24, 16, end),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [bottom],
              ),
            ),
          ),
      ],
    );
  }
}
