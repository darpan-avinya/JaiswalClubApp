import '../../../core/error/exceptions.dart';
import '../../../core/error/failures.dart';
import '../../../core/error/result.dart';
import '../../../core/network/network_info.dart';
import '../models/dashboard_data_model.dart';
import 'dashboard_remote_data_source.dart';
import 'dashboard_repository.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  const DashboardRepositoryImpl({
    required this._remoteDataSource,
    required this._networkInfo,
  });

  final DashboardRemoteDataSource _remoteDataSource;
  final NetworkInfo _networkInfo;

  @override
  Future<Result<DashboardDataModel>> getDashboardSummary() async {
    if (!await _networkInfo.isConnected) {
      return const ErrorResult(
        NetworkFailure(
          message: 'No internet connection. Please check your network.',
        ),
      );
    }

    try {
      final summary = await _remoteDataSource.getSummary();
      return Success(summary);
    } on AppException catch (e) {
      return ErrorResult(Failure.fromException(e));
    }
  }
}
