import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:jaiswal_club/core/constants/app_constants.dart';
import 'package:jaiswal_club/core/network/dio_client.dart';
import 'package:jaiswal_club/features/benefits/repository/benefits_data_source.dart';
import 'package:jaiswal_club/features/content/models/content_models.dart';
import 'package:jaiswal_club/features/directory/repository/directory_data_source.dart';
import 'package:jaiswal_club/features/content/repository/content_data_source.dart';

/// Answers with the `data` of the examples in the API guide.
class _Client implements DioClient {
  _Client(this.answers);

  final Map<String, Object> answers;

  @override
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async => Response<T>(
    requestOptions: RequestOptions(path: path),
    data: answers[path] as T,
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  Map<String, dynamic> page(List<Map<String, dynamic>> items) => {
    'items': items,
  };
  Map<String, dynamic> file(String type) => {
    'contentType': type,
    'url': '/api/v1/files/abc',
  };
  const full = '${AppConstants.baseUrl}/api/v1/files/abc';

  test('reads notices, trustee messages, albums, videos and contact', () async {
    final source = ContentRemoteDataSource(
      _Client({
        '/api/v1/notices': page([
          {
            'title': 'General Meeting',
            'body': 'On Sunday.',
            'attachment': file('application/pdf'),
            'publishedAt': '2026-12-25T09:11:50.99Z',
          },
          {'title': 'Picture', 'body': '', 'attachment': file('image/png')},
        ]),
        '/api/v1/trustee-messages': page([
          {
            'trusteeName': 'Ramesh Jaiswal',
            'title': 'Our vision',
            'designation': null,
            'message': 'Welcome.',
            'photo': null,
          },
        ]),
        '/api/v1/gallery-albums': page([
          {'id': 1, 'title': 'Diwali', 'photoCount': 1, 'cover': null},
        ]),
        '/api/v1/gallery-albums/1': <String, dynamic>{
          'photos': [
            {'image': file('image/png')},
          ],
        },
        '/api/v1/office-bearers': page([
          {
            'name': 'Asha',
            'title': 'President',
            'phone': '+91 90000 00001',
            'showPhone': true,
            'area': {'level': 'City', 'city': 'Surat', 'state': 'Gujarat'},
          },
          {
            'name': 'Ravi',
            'title': 'Secretary',
            'phone': '+91 90000 00002',
            'showPhone': false,
            'area': {'level': 'State', 'city': null, 'state': 'Gujarat'},
          },
        ]),
        '/api/v1/videos': page([
          {'title': 'Highlights', 'url': 'https://youtu.be/x'},
          {'title': 'Shorts', 'url': 'https://www.youtube.com/shorts/a-1'},
          {'title': 'Talk', 'url': 'https://vimeo.com/76979871'},
          {'title': 'Other', 'url': 'https://example.com/v'},
        ]),
        '/api/v1/contact-info': <String, dynamic>{
          'phone': '+91 79 1234 5678',
          'alternatePhone': null,
          'facebookUrl': 'https://facebook.com/club',
          'youTubeUrl': null,
          'mapUrl': 'https://maps.google.com/?q=Ahmedabad',
        },
      }),
      web: Dio()
        ..interceptors.add(
          InterceptorsWrapper(
            onRequest: (options, handler) => handler.resolve(
              Response(
                requestOptions: options,
                data: <String, dynamic>{'thumbnail_url': 'https://i/v.jpg'},
              ),
            ),
          ),
        ),
    );

    final [pdf, picture] = (await source.getNotices(1)).items;
    expect(pdf.attachment?.url, full);
    expect(pdf.imageUrl, isNull);
    expect(pdf.date, isNotNull);
    expect(picture.imageUrl, full);
    expect(picture.attachment, isNull);

    final trustee = (await source.getTrusteeMessages(1)).items.single;
    expect((trustee.name, trustee.designation), ('Ramesh Jaiswal', ''));
    expect((await source.getAlbums(1)).items.single.id, '1');
    expect((await source.getPhotos('1')).single.url, full);
    expect(trustee.title, 'Our vision');
    final [asha, ravi] = (await source.getOfficeBearers(1)).items;
    expect(
      (asha.role, asha.level, asha.city, asha.phone),
      ('President', BearerLevel.city, 'Surat', '+91 90000 00001'),
    );
    // A number the office keeps private never reaches the screen.
    expect(
      (ravi.level, ravi.city, ravi.phone),
      (BearerLevel.state, 'Gujarat', null),
    );
    expect(
      (await source.getVideos(1)).items.map((video) => video.thumbnailUrl),
      [
        'https://i.ytimg.com/vi/x/hqdefault.jpg',
        'https://i.ytimg.com/vi/a-1/hqdefault.jpg',
        'https://i/v.jpg',
        null,
      ],
    );
    final contact = await source.getContact();
    expect(contact.facebook, 'https://facebook.com/club');
    expect(contact.youtube, '');
    expect((contact.phone, contact.alternatePhone), ('+91 79 1234 5678', ''));
  });

  test('reads benefits, with the optional date left out', () async {
    final source = BenefitsRemoteDataSource(
      _Client({
        '/api/v1/benefits': <String, dynamic>{
          'items': [
            {
              'id': 1,
              'title': 'Health check-up',
              'details': 'Discount at the clinic.\nShow your membership.',
              'validUntil': '2027-03-31',
              'discount': '20%',
              'contactPhone': '0261 245 0000',
              'image': file('image/png'),
              'area': {'level': 'City', 'city': 'Surat', 'state': 'Gujarat'},
            },
            {'id': 2, 'title': 'Coaching', 'details': null, 'validUntil': null},
          ],
          'page': 1,
          'pageSize': 2,
          'totalCount': 3,
        },
      }),
    );

    final result = await source.getBenefits(1);
    expect(result.hasMore, isTrue);
    final [first, second] = result.items;
    expect(first.summary, 'Discount at the clinic.');
    expect(first.description, contains('Show your membership.'));
    expect(first.validTill, DateTime(2027, 3, 31));
    expect(first.discount, '20%');
    expect(first.phone, '0261 245 0000');
    expect(first.imageUrl, full);
    expect(
      [first.city, first.state, first.allIndia],
      ['Surat', 'Gujarat', false],
    );
    expect(second.summary, isEmpty);
    expect(second.validTill, isNull);
  });

  test('reads the directory cities and office bearers', () async {
    final source = DirectoryRemoteDataSource(
      _Client({
        '/api/v1/office-bearers/cities': <dynamic>[
          {
            'cityId': 59,
            'city': 'Surat',
            'count': 2,
            'image': {'url': '/api/v1/files/surat'},
          },
          {'cityId': 29, 'city': 'Ahmedabad', 'count': 1},
        ],
        '/api/v1/office-bearers': page([
          {
            'id': 1,
            'name': 'Asha',
            'title': 'President',
            'team': 'Leaders',
            'phone': null,
            'showPhone': true,
            'area': {'level': 'National', 'city': null, 'state': null},
          },
        ]),
      }),
    );

    final cities = await source.getCities('sur', 1);
    final city = cities.items.single;
    expect([city.id, city.name], ['59', 'Surat']);
    expect(city.imageUrl, endsWith('/api/v1/files/surat'));
    final officer = (await source.search('asha', 1)).items.single;
    expect(
      [officer.role, officer.city, officer.phone],
      ['President', '', null],
    );
  });
}
