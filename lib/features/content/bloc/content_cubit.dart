import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/error/failures.dart';
import '../../../core/error/result.dart';

sealed class ContentState<T> extends Equatable {
  const ContentState();

  @override
  List<Object?> get props => [];
}

final class ContentLoading<T> extends ContentState<T> {
  const ContentLoading();
}

final class ContentLoaded<T> extends ContentState<T> {
  const ContentLoaded(this.data);

  final T data;

  @override
  List<Object?> get props => [data];
}

final class ContentFailure<T> extends ContentState<T> {
  const ContentFailure(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}

/// Loads one piece of read-only content.
class ContentCubit<T> extends Cubit<ContentState<T>> {
  ContentCubit(this._request) : super(ContentLoading<T>());

  final Future<Result<T>> Function() _request;

  /// Also used by pull to refresh, which keeps the old content on screen.
  Future<void> load() async {
    final result = await _request();
    if (isClosed) return;
    switch (result) {
      case Success(data: final data):
        emit(ContentLoaded<T>(data));
      case ErrorResult(failure: final failure):
        emit(ContentFailure<T>(failure));
    }
  }
}
