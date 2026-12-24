import '../../../core/error/exceptions.dart';
import '../../../core/network/api_endpoints.dart';
import '../../../core/network/dio_client.dart';
import '../models/dashboard_data_model.dart';

/// Remote data source for dashboard API calls.
abstract class DashboardRemoteDataSource {
  Future<DashboardDataModel> getSummary();
}

class DashboardRemoteDataSourceImpl implements DashboardRemoteDataSource {
  const DashboardRemoteDataSourceImpl(this._dioClient);

  final DioClient _dioClient;

  @override
  Future<DashboardDataModel> getSummary() async {
    final response = await _dioClient.get<Map<String, dynamic>>(
      ApiEndpoints.dashboardSummary,
    );
    final data = response.data;
    if (data == null) {
      throw const ServerException(
        message: 'Empty response from dashboard API.',
      );
    }
    return DashboardDataModel.fromJson(data);
  }
}
