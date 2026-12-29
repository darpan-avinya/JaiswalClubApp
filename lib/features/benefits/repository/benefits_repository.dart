import '../../../core/error/exceptions.dart';
import '../../../core/error/failures.dart';
import '../../../core/error/result.dart';
import '../../../core/pagination/paged.dart';
import '../models/benefit.dart';
import 'benefits_data_source.dart';

abstract class BenefitsRepository {
  Future<Result<Paged<Benefit>>> getBenefits(int page);
}

class BenefitsRepositoryImpl implements BenefitsRepository {
  const BenefitsRepositoryImpl(this._source);

  final BenefitsDataSource _source;

  @override
  Future<Result<Paged<Benefit>>> getBenefits(int page) async {
    try {
      return Success(await _source.getBenefits(page));
    } on AppException catch (e) {
      return ErrorResult(Failure.fromException(e));
    }
  }
}
