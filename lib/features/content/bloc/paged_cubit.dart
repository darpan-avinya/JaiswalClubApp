import 'package:equatable/equatable.dart';

import '../../../core/error/failures.dart';
import '../../../core/error/result.dart';
import '../../../core/pagination/paged.dart';
import 'content_cubit.dart';

/// Everything loaded so far.
class PagedList<T> extends Equatable {
  const PagedList(
    this.items, {
    required this.page,
    required this.hasMore,
    this.failure,
  });

  final List<T> items;

  /// The last page read, counted from 1.
  final int page;
  final bool hasMore;

  /// Why the next page could not be read.
  final Failure? failure;

  @override
  List<Object?> get props => [items, page, hasMore, failure];
}

/// Loads a list page by page. [load] starts again from the first page.
class PagedCubit<T> extends ContentCubit<PagedList<T>> {
  PagedCubit(this._page) : super(() => _first(_page));

  final Future<Result<Paged<T>>> Function(int page) _page;

  /// Changes on every reload, so a page asked for before it is dropped.
  int _generation = 0;
  bool _loadingMore = false;

  static Future<Result<PagedList<T>>> _first<T>(
    Future<Result<Paged<T>>> Function(int page) request,
  ) async => switch (await request(1)) {
    Success(:final data) => Success(
      PagedList(data.items, page: 1, hasMore: data.hasMore),
    ),
    ErrorResult(:final failure) => ErrorResult(failure),
  };

  @override
  Future<void> load() {
    _generation++;
    _loadingMore = false;
    return super.load();
  }

  Future<void> loadMore() async {
    final current = state;
    if (current is! ContentLoaded<PagedList<T>> || _loadingMore) return;
    final list = current.data;
    if (!list.hasMore) return;
    _loadingMore = true;
    final generation = _generation;
    // Takes the error off the screen while trying again.
    emit(ContentLoaded(PagedList(list.items, page: list.page, hasMore: true)));
    final result = await _page(list.page + 1);
    if (isClosed || generation != _generation) return;
    _loadingMore = false;
    emit(
      ContentLoaded(switch (result) {
        Success(:final data) => PagedList(
          [...list.items, ...data.items],
          page: list.page + 1,
          hasMore: data.hasMore,
        ),
        ErrorResult(:final failure) => PagedList(
          list.items,
          page: list.page,
          hasMore: true,
          failure: failure,
        ),
      }),
    );
  }
}
