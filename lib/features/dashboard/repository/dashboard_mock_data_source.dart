import '../models/dashboard_data_model.dart';
import 'dashboard_remote_data_source.dart';

class DashboardMockDataSource implements DashboardRemoteDataSource {
  @override
  Future<DashboardDataModel> getSummary() async => const DashboardDataModel(
    totalMembers: 1240,
    activePrograms: 3,
    pendingRequests: 2,
  );
}
