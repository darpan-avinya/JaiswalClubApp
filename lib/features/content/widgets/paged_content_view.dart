import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/di/injection_container.dart';
import '../../../core/error/result.dart';
import '../../../core/localization/failure_message.dart';
import '../../../core/pagination/paged.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_load_more.dart';
import '../bloc/content_cubit.dart';
import '../bloc/paged_cubit.dart';
import '../repository/content_repository.dart';
import 'content_view.dart';

/// [ContentView] for a list that the API gives page by page.
class PagedContentView<T> extends StatelessWidget {
  const PagedContentView({
    super.key,
    this.load,
    this.page,
    required this.builder,
    required this.emptyMessage,
    required this.emptyIcon,
    this.loading,
  }) : assert((load == null) != (page == null));

  /// Reads one page of public information. Give this or [page].
  final Future<Result<Paged<T>>> Function(ContentRepository, int page)? load;

  /// Reads one page from anywhere else.
  final Future<Result<Paged<T>>> Function(int page)? page;

  /// The widgets for everything loaded so far. [hasMore] says that there is
  /// still something on the server.
  final List<Widget> Function(BuildContext context, List<T> items, bool hasMore)
  builder;

  final String emptyMessage;
  final IconData emptyIcon;
  final Widget? loading;

  @override
  Widget build(BuildContext context) {
    return ContentView<PagedList<T>>(
      create: () => PagedCubit<T>(
        page ?? (number) => load!(sl<ContentRepository>(), number),
      ),
      isEmpty: (list) => list.items.isEmpty && !list.hasMore,
      emptyMessage: emptyMessage,
      emptyIcon: emptyIcon,
      loading: loading,
      builder: (context, list) {
        final cubit =
            context.read<ContentCubit<PagedList<T>>>() as PagedCubit<T>;
        final failure = list.failure;
        return [
          ...builder(context, list.items, list.hasMore),
          if (list.hasMore)
            AppLoadMore(
              key: ValueKey(list.items.length),
              onLoad: cubit.loadMore,
              errorMessage: failure == null
                  ? null
                  : failureMessage(AppLocalizations.of(context), failure),
            ),
        ];
      },
    );
  }
}
