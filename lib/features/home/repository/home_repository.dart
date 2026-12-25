import '../../../core/error/exceptions.dart';
import '../../../core/error/failures.dart';
import '../../../core/error/result.dart';
import '../../../core/network/network_info.dart';
import '../models/guest_home_model.dart';
import 'home_data_source.dart';

abstract class HomeRepository {
  Future<Result<GuestHomeModel>> getGuestHome();
}

class HomeRepositoryImpl implements HomeRepository {
  const HomeRepositoryImpl({
    required this._dataSource,
    required this._networkInfo,
  });

  final HomeDataSource _dataSource;
  final NetworkInfo _networkInfo;

  @override
  Future<Result<GuestHomeModel>> getGuestHome() async {
    if (!await _networkInfo.isConnected) {
      return const ErrorResult(NetworkFailure(message: ''));
    }
    try {
      return Success(await _dataSource.getGuestHome());
    } on AppException catch (e) {
      return ErrorResult(Failure.fromException(e));
    }
  }
}
