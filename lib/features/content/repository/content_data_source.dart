import 'dart:async';

import 'package:dio/dio.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/error/exceptions.dart';
import '../../../core/network/api_endpoints.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/pagination/paged.dart';
import '../models/content_models.dart';
import 'video_links.dart';

abstract class ContentDataSource {
  Future<Paged<Notice>> getNotices(int page);
  Future<Paged<TrusteeMessage>> getTrusteeMessages(int page);
  Future<Paged<OfficeBearer>> getOfficeBearers(int page);
  Future<Paged<Album>> getAlbums(int page);
  Future<List<GalleryPhoto>> getPhotos(String albumId);
  Future<Paged<Video>> getVideos(int page);
  Future<ContactInfo> getContact();
}

typedef _Json = Map<String, dynamic>;

/// The public endpoints (docs/Mobile-API-Guide.md, section 4).
class ContentRemoteDataSource implements ContentDataSource {
  ContentRemoteDataSource(this._client, {Dio? web})
    : _web =
          web ??
          Dio(
            BaseOptions(
              connectTimeout: const Duration(seconds: 5),
              receiveTimeout: const Duration(seconds: 5),
            ),
          );

  final DioClient _client;

  /// For other websites, so that our token never goes to them.
  final Dio _web;

  Future<_Json> _object(String path) async {
    final response = await _client.get<_Json>(path);
    final data = response.data;
    if (data == null) throw const ServerException(message: '');
    return data;
  }

  /// One page of a list, each item read by [read].
  Future<Paged<T>> _list<T>(
    String path,
    int page,
    FutureOr<T> Function(_Json) read,
  ) async {
    final response = await _client.get<_Json>(
      path,
      queryParameters: {'page': page, 'pageSize': pageSize},
    );
    final data = response.data;
    final items = data?['items'] as List<dynamic>?;
    if (items == null) throw const ServerException(message: '');
    // The server may give fewer than asked; its own size counts.
    final size = data!['pageSize'] as int? ?? pageSize;
    final total = data['totalCount'] as int? ?? 0;
    return Paged(
      await Future.wait([
        for (final json in items.cast<_Json>()) Future.value(read(json)),
      ]),
      hasMore: items.isNotEmpty && page * size < total,
    );
  }

  /// File paths in the API are relative to the server.
  static String? _fileUrl(Object? file) {
    final path = (file as _Json?)?['url'] as String?;
    return path == null ? null : '${AppConstants.baseUrl}$path';
  }

  static String _text(_Json json, String key) => json[key] as String? ?? '';

  @override
  Future<Paged<Notice>> getNotices(int page) =>
      _list(ApiEndpoints.notices, page, _notice);

  // A notice has one attachment: a picture is shown, a PDF is offered to open.
  Notice _notice(_Json json) {
    final file = json['attachment'] as _Json?;
    final url = _fileUrl(file);
    final isImage = (file?['contentType'] as String?)?.startsWith('image/');
    return Notice(
      title: _text(json, 'title'),
      body: _text(json, 'body'),
      date: DateTime.tryParse(_text(json, 'publishedAt'))?.toLocal(),
      imageUrl: isImage == true ? url : null,
      attachment: isImage == false && url != null ? Attachment(url: url) : null,
    );
  }

  @override
  Future<Paged<TrusteeMessage>> getTrusteeMessages(int page) => _list(
    ApiEndpoints.trusteeMessages,
    page,
    (json) => TrusteeMessage(
      name: _text(json, 'trusteeName'),
      title: _text(json, 'title'),
      designation: _text(json, 'designation'),
      message: _text(json, 'message'),
      photoUrl: _fileUrl(json['photo']),
    ),
  );

  @override
  Future<Paged<OfficeBearer>> getOfficeBearers(int page) =>
      _list(ApiEndpoints.officeBearers, page, _bearer);

  OfficeBearer _bearer(_Json json) {
    final area = json['area'] as _Json? ?? const {};
    final city = _text(area, 'city');
    final shares = json['showPhone'] as bool? ?? false;
    final phone = _text(json, 'phone');
    return OfficeBearer(
      name: _text(json, 'name'),
      role: _text(json, 'title'),
      level: switch (area['level']) {
        'State' => BearerLevel.state,
        'City' => BearerLevel.city,
        _ => BearerLevel.national,
      },
      city: city.isEmpty ? _text(area, 'state') : city,
      sharesPhone: shares,
      phone: shares && phone.isNotEmpty ? phone : null,
      photoUrl: _fileUrl(json['photo']),
    );
  }

  @override
  Future<Paged<Album>> getAlbums(int page) => _list(
    ApiEndpoints.albums,
    page,
    (json) => Album(
      id: '${json['id']}',
      title: _text(json, 'title'),
      photoCount: json['photoCount'] as int? ?? 0,
      coverUrl: _fileUrl(json['cover']),
    ),
  );

  @override
  Future<List<GalleryPhoto>> getPhotos(String albumId) async {
    final album = await _object('${ApiEndpoints.albums}/$albumId');
    return [
      for (final photo in album['photos'] as List<dynamic>? ?? const [])
        GalleryPhoto(url: _fileUrl((photo as _Json)['image'])),
    ];
  }

  @override
  Future<Paged<Video>> getVideos(int page) =>
      _list(ApiEndpoints.videos, page, _video);

  Future<Video> _video(_Json json) async {
    final url = _text(json, 'url');
    return Video(
      title: _text(json, 'title'),
      url: url,
      thumbnailUrl: await _thumbnail(url),
    );
  }

  /// The API gives no picture for a video. YouTube's address follows from the
  /// video id; Vimeo has to be asked. Null keeps the plain play box.
  Future<String?> _thumbnail(String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return null;
    final id = youTubeId(uri);
    if (id != null) return 'https://i.ytimg.com/vi/$id/hqdefault.jpg';
    if (!isVimeo(uri)) return null;
    try {
      final response = await _web.get<_Json>(
        'https://vimeo.com/api/oembed.json',
        queryParameters: {'url': url, 'width': 640},
      );
      return response.data?['thumbnail_url'] as String?;
    } on DioException {
      return null;
    }
  }

  @override
  Future<ContactInfo> getContact() async {
    final json = await _object(ApiEndpoints.contact);
    return ContactInfo(
      address: _text(json, 'address'),
      phone: _text(json, 'phone'),
      alternatePhone: _text(json, 'alternatePhone'),
      email: _text(json, 'email'),
      officeHours: _text(json, 'officeHours'),
      whatsApp: _text(json, 'whatsApp'),
      facebook: _text(json, 'facebookUrl'),
      instagram: _text(json, 'instagramUrl'),
      youtube: _text(json, 'youTubeUrl'),
      mapUrl: _text(json, 'mapUrl'),
    );
  }
}
