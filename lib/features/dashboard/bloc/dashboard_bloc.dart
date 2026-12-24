import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/error/result.dart';
import '../repository/dashboard_repository.dart';
import 'dashboard_event.dart';
import 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc({required this._dashboardRepository})
    : super(const DashboardInitial()) {
    on<DashboardLoadRequested>(_onLoadRequested);
    on<DashboardRefreshRequested>(_onLoadRequested);
  }

  final DashboardRepository _dashboardRepository;

  Future<void> _onLoadRequested(
    DashboardEvent event,
    Emitter<DashboardState> emit,
  ) async {
    emit(const DashboardLoading());
    final result = await _dashboardRepository.getDashboardSummary();
    switch (result) {
      case Success(data: final data):
        emit(DashboardLoaded(data));
      case ErrorResult(failure: final failure):
        emit(DashboardFailure(failure.message));
    }
  }
}
