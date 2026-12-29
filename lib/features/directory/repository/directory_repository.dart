import '../../../core/error/exceptions.dart';
import '../../../core/error/failures.dart';
import '../../../core/error/result.dart';
import '../../../core/pagination/paged.dart';
import '../models/directory_models.dart';
import 'directory_data_source.dart';

abstract class DirectoryRepository {
  Future<Result<Paged<DirectoryCity>>> getCities(String query, int page);
  Future<Result<Paged<DirectoryOfficer>>> getCityOfficers(
    String cityId,
    int page,
  );
  Future<Result<Paged<DirectoryOfficer>>> search(String query, int page);
}

class DirectoryRepositoryImpl implements DirectoryRepository {
  const DirectoryRepositoryImpl(this._source);

  final DirectoryDataSource _source;

  Future<Result<T>> _run<T>(Future<T> Function() request) async {
    try {
      return Success(await request());
    } on AppException catch (e) {
      return ErrorResult(Failure.fromException(e));
    }
  }

  @override
  Future<Result<Paged<DirectoryCity>>> getCities(String query, int page) =>
      _run(() => _source.getCities(query, page));

  @override
  Future<Result<Paged<DirectoryOfficer>>> getCityOfficers(
    String cityId,
    int page,
  ) => _run(() => _source.getCityOfficers(cityId, page));

  @override
  Future<Result<Paged<DirectoryOfficer>>> search(String query, int page) =>
      _run(() => _source.search(query, page));
}
