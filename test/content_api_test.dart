import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:jaiswal_club/core/constants/app_constants.dart';
import 'package:jaiswal_club/core/network/dio_client.dart';
import 'package:jaiswal_club/features/content/models/content_models.dart';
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
}
