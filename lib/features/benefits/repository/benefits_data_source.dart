import '../../../core/network/api_endpoints.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/network/file_url.dart';
import '../../../core/network/get_page.dart';
import '../../../core/pagination/paged.dart';
import '../models/benefit.dart';

abstract class BenefitsDataSource {
  Future<Paged<Benefit>> getBenefits(int page);
}

class BenefitsRemoteDataSource implements BenefitsDataSource {
  const BenefitsRemoteDataSource(this._client);

  final DioClient _client;

  @override
  Future<Paged<Benefit>> getBenefits(int page) =>
      getPage(_client, ApiEndpoints.benefits, page, _benefit);

  // The server answers in the language of the request.
  Benefit _benefit(Map<String, dynamic> json) {
    final details = (json['details'] as String? ?? '').trim();
    final area = json['area'] as Map<String, dynamic>? ?? const {};
    return Benefit(
      id: '${json['id']}',
      title: json['title'] as String? ?? '',
      summary: details.split('\n').first,
      description: details,
      imageUrl: fileUrl(json['image']),
      discount: json['discount'] as String? ?? '',
      validTill: DateTime.tryParse(json['validUntil'] as String? ?? ''),
      city: area['city'] as String? ?? '',
      state: area['state'] as String? ?? '',
      allIndia: area['level'] == 'National',
      phone: json['contactPhone'] as String? ?? '',
    );
  }
}
