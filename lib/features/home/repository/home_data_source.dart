import '../../../core/error/exceptions.dart';
import '../../../core/network/api_endpoints.dart';
import '../../../core/network/dio_client.dart';
import '../models/guest_home_model.dart';

abstract class HomeDataSource {
  Future<GuestHomeModel> getGuestHome();
}

class HomeRemoteDataSource implements HomeDataSource {
  const HomeRemoteDataSource(this._dioClient);

  final DioClient _dioClient;

  @override
  Future<GuestHomeModel> getGuestHome() async {
    final response = await _dioClient.get<Map<String, dynamic>>(
      ApiEndpoints.home,
    );
    final data = response.data;
    if (data == null) throw const ServerException(message: '');
    return GuestHomeModel.fromJson(data);
  }
}
