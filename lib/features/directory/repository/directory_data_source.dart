import '../../../core/error/exceptions.dart';
import '../../../core/network/api_endpoints.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/network/file_url.dart';
import '../../../core/network/get_page.dart';
import '../../../core/pagination/paged.dart';
import '../models/directory_models.dart';

abstract class DirectoryDataSource {
  /// [query] narrows the list to matching city names; empty gives all.
  Future<Paged<DirectoryCity>> getCities(String query, int page);

  /// The office bearers of one city, or of [DirectoryCity.national].
  Future<Paged<DirectoryOfficer>> getCityOfficers(String cityId, int page);

  /// Matches the name, city or post; empty gives everyone.
  Future<Paged<DirectoryOfficer>> search(String query, int page);
}

class DirectoryRemoteDataSource implements DirectoryDataSource {
  const DirectoryRemoteDataSource(this._client);

  final DioClient _client;

  // The server gives every city at once and cannot search them.
  @override
  Future<Paged<DirectoryCity>> getCities(String query, int page) async {
    final response = await _client.get<List<dynamic>>(
      ApiEndpoints.officeBearerCities,
    );
    final data = response.data;
    if (data == null) throw const ServerException(message: '');
    final wanted = query.toLowerCase();
    return Paged([
      for (final json in data.cast<Map<String, dynamic>>())
        if ((json['city'] as String? ?? '').toLowerCase().contains(wanted))
          DirectoryCity(
            id: '${json['cityId']}',
            name: json['city'] as String? ?? '',
            imageUrl: fileUrl(json['image']),
          ),
    ]);
  }

  @override
  Future<Paged<DirectoryOfficer>> getCityOfficers(String cityId, int page) =>
      getPage(
        _client,
        ApiEndpoints.officeBearers,
        page,
        _officer,
        query: cityId == DirectoryCity.national.id
            ? {'level': 'National'}
            : {'cityId': cityId},
      );

  @override
  Future<Paged<DirectoryOfficer>> search(String query, int page) => getPage(
    _client,
    ApiEndpoints.officeBearers,
    page,
    _officer,
    query: {if (query.isNotEmpty) 'search': query},
  );

  // `phone` is null without a token or when it is not to be shown.
  DirectoryOfficer _officer(Map<String, dynamic> json) {
    final area = json['area'] as Map<String, dynamic>? ?? const {};
    final phone = json['phone'] as String?;
    return DirectoryOfficer(
      id: '${json['id']}',
      name: json['name'] as String? ?? '',
      role: json['title'] as String? ?? '',
      city: area['city'] as String? ?? area['state'] as String? ?? '',
      team: json['team'] as String? ?? '',
      phone: json['showPhone'] == false || phone == null || phone.isEmpty
          ? null
          : phone,
      photoUrl: fileUrl(json['photo']),
    );
  }
}
