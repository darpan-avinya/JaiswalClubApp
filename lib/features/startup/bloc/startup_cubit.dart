import 'package:flutter_bloc/flutter_bloc.dart';

import '../repository/version_repository.dart';

enum StartupStatus { checking, ready, updateRequired }

/// Keeps the splash screen up until the version check is done.
class StartupCubit extends Cubit<StartupStatus> {
  StartupCubit(this._repository, {required this._minDuration})
    : super(StartupStatus.checking);

  final VersionRepository _repository;
  final Duration _minDuration;

  Future<void> check() async {
    final required = _repository.isUpdateRequired();
    await Future<void>.delayed(_minDuration);
    final update = await required;
    if (isClosed) return;
    emit(update ? StartupStatus.updateRequired : StartupStatus.ready);
  }
}
