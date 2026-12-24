import '../../../core/error/result.dart';
import '../models/dashboard_data_model.dart';

/// Contract for dashboard data operations.
abstract class DashboardRepository {
  Future<Result<DashboardDataModel>> getDashboardSummary();
}
