import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/error/failures.dart';
import '../../../core/error/result.dart';
import '../models/guest_home_model.dart';
import '../repository/home_repository.dart';

sealed class GuestHomeState extends Equatable {
  const GuestHomeState();

  @override
  List<Object?> get props => [];
}

final class GuestHomeLoading extends GuestHomeState {
  const GuestHomeLoading();
}

final class GuestHomeLoaded extends GuestHomeState {
  const GuestHomeLoaded(this.data);

  final GuestHomeModel data;

  @override
  List<Object?> get props => [data];
}

final class GuestHomeFailure extends GuestHomeState {
  const GuestHomeFailure(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}

class GuestHomeCubit extends Cubit<GuestHomeState> {
  GuestHomeCubit(this._repository) : super(const GuestHomeLoading());

  final HomeRepository _repository;

  /// Also used by pull to refresh, which keeps the old content on screen.
  Future<void> load() async {
    final result = await _repository.getGuestHome();
    if (isClosed) return;
    switch (result) {
      case Success(data: final data):
        emit(GuestHomeLoaded(data));
      case ErrorResult(failure: final failure):
        emit(GuestHomeFailure(failure));
    }
  }
}
