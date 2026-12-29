import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:jaiswal_club/core/error/exceptions.dart';
import 'package:jaiswal_club/core/network/api_log_interceptor.dart';
import 'package:jaiswal_club/core/network/auth_interceptor.dart';
import 'package:jaiswal_club/core/network/dio_client.dart';
import 'package:jaiswal_club/core/network/session_renewer.dart';
import 'package:jaiswal_club/core/storage/secure_storage_service.dart';
import 'package:jaiswal_club/features/auth/models/login_request_model.dart';
import 'package:jaiswal_club/features/auth/models/otp_info.dart';
import 'package:jaiswal_club/features/auth/models/user_model.dart';
import 'package:jaiswal_club/features/profile/models/profile_form_data.dart';
import 'package:jaiswal_club/features/profile/repository/profile_data_source.dart';
import 'package:jaiswal_club/features/auth/repository/auth_remote_data_source.dart';
import 'package:jaiswal_club/features/home/models/guest_home_model.dart';

/// Answers requests from [reply] instead of the network.
class _Server implements HttpClientAdapter {
  _Server(this.reply);

  final (int, Map<String, dynamic>) Function(RequestOptions) reply;
  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    final (status, body) = reply(options);
    return ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

(int, Map<String, dynamic>) ok(Object? data) =>
    (200, {'success': true, 'message': 'Success', 'data': data});
(int, Map<String, dynamic>) fail(int status, String code) =>
    (status, {'success': false, 'code': code, 'message': 'English text'});

void main() {
  final form = ProfileFormData(
    firstName: 'Asha',
    lastName: 'Jaiswal',
    dateOfBirth: DateTime(1995, 8, 20),
    gender: 'female',
    stateId: 7,
    cityId: 1,
    wingId: 1,
  );
  const storage = SecureStorageService(FlutterSecureStorage());
  var expired = 0;

  setUp(() {
    expired = 0;
    FlutterSecureStorage.setMockInitialValues({'access_token': 'old'});
  });

  DioClient client(_Server server, {Future<String?> Function()? renew}) =>
      DioClient(
        adapter: server,
        authInterceptor: AuthInterceptor(
          secureStorage: storage,
          renewToken: renew ?? () async => null,
          onUnauthorized: () => expired++,
        ),
      );

  test('returns the data inside the response envelope', () async {
    final server = _Server((_) => ok({'a': 1}));
    final response = await client(server).get<Map<String, dynamic>>('/x');
    expect(response.data, {'a': 1});
    expect(server.requests.single.headers['Authorization'], 'Bearer old');
  });

  test('keeps the error code of the API', () async {
    final server = _Server((_) => fail(429, 'TOO_MANY_REQUESTS'));
    await expectLater(
      client(server).get<void>('/x'),
      throwsA(
        isA<ServerException>().having(
          (e) => e.code,
          'code',
          'TOO_MANY_REQUESTS',
        ),
      ),
    );
  });

  test('a rejected token is renewed once and the request repeated', () async {
    final server = _Server(
      (r) => r.headers['Authorization'] == 'Bearer new'
          ? ok({'a': 2})
          : fail(401, 'UNAUTHORIZED'),
    );
    final dio = client(
      server,
      renew: () async {
        await storage.saveAccessToken('new');
        return 'new';
      },
    );
    final response = await dio.get<Map<String, dynamic>>('/x');
    expect(response.data, {'a': 2});
    expect(expired, 0);
  });

  test('an expired token is renewed before it is sent', () async {
    await storage.saveAccessToken('old', expiresAt: '2020-01-01T00:00:00Z');
    var renewals = 0;
    final server = _Server((_) => ok({'a': 1}));
    final dio = client(
      server,
      renew: () async {
        renewals++;
        await storage.saveAccessToken('new', expiresAt: '2099-01-01T00:00:00Z');
        return 'new';
      },
    );
    await (
      dio.get<Map<String, dynamic>>('/x'),
      dio.get<Map<String, dynamic>>('/y'),
    ).wait;
    expect(renewals, 1);
    expect(server.requests.map((r) => r.headers['Authorization']), [
      'Bearer new',
      'Bearer new',
    ]);
  });

  test('a token still valid is sent as it is', () async {
    await storage.saveAccessToken('old', expiresAt: '2099-01-01T00:00:00Z');
    final server = _Server((_) => ok({'a': 1}));
    await client(
      server,
      renew: () async => throw StateError('must not renew'),
    ).get<Map<String, dynamic>>('/x');
    expect(server.requests.single.headers['Authorization'], 'Bearer old');
  });

  test('signs out only when the token cannot be renewed', () async {
    final server = _Server((_) => fail(401, 'UNAUTHORIZED'));
    await expectLater(
      client(server).get<void>('/x'),
      throwsA(isA<UnauthorizedException>()),
    );
    expect(expired, 1);
    expect(await storage.getAccessToken(), isNull);
  });

  test('wrong OTP or unknown path does not sign out', () async {
    final otp = _Server((_) => fail(401, 'OTP_INVALID'));
    await expectLater(client(otp).post<void>('/x'), throwsException);
    final path = _Server((_) => fail(401, 'UNAUTHORIZED'));
    await expectLater(
      client(path, renew: () async => 'new').get<void>('/nope'),
      throwsException,
    );
    expect(path.requests, hasLength(2));
    expect(expired, 0);
    expect(await storage.getAccessToken(), 'old');
  });

  test('renewal swaps the refresh token for a new pair', () async {
    await storage.saveRefreshToken('r1');
    final server = _Server((_) => ok({'token': 't2', 'refreshToken': 'r2'}));
    final renewer = SessionRenewer(
      secureStorage: storage,
      dio: Dio()..httpClientAdapter = server,
    );
    expect(await renewer.renew(), 't2');
    expect(server.requests.single.path, endsWith('/auth/refresh'));
    expect(server.requests.single.data, {'refreshToken': 'r1'});
    expect(await storage.getRefreshToken(), 'r2');
    expect(await storage.getAccessToken(), 't2');
  });

  test('renewal gives up only when the server ends the session', () async {
    SessionRenewer renewer(int status) => SessionRenewer(
      secureStorage: storage,
      dio: Dio()
        ..httpClientAdapter = _Server(
          (_) => fail(status, 'REFRESH_TOKEN_INVALID'),
        ),
    );
    // Signed in before refresh tokens: an OTP is needed.
    expect(await renewer(401).renew(), isNull);
    await storage.saveRefreshToken('r1');
    expect(await renewer(401).renew(), isNull);
    await expectLater(renewer(500).renew(), throwsA(isA<DioException>()));
    expect(await storage.getRefreshToken(), 'r1');
  });

  test('send OTP lets the server say if the number is new', () async {
    final server = _Server(
      (_) => ok({'purpose': 'register', 'resendAfterSeconds': 60}),
    );
    final source = AuthRemoteDataSourceImpl(client(server), storage);
    final info = await source.sendOtp('9876543210');
    expect(info.purpose, OtpInfo.register);
    expect(server.requests.single.data, {'phone': '9876543210'});
  });

  test('a verified new number gets no session until it registers', () async {
    final server = _Server(
      (r) => r.path.endsWith('register')
          ? ok({
              'token': 't',
              'user': {'_id': '2', 'userType': 'member', 'status': 'pending'},
            })
          : ok({'phoneVerified': true}),
    );
    final source = AuthRemoteDataSourceImpl(client(server), storage);
    expect(
      await source.verifyOtp(
        const LoginRequestModel(
          mobile: '9876543210',
          otp: '1234',
          purpose: OtpInfo.register,
        ),
      ),
      isNull,
    );
    final session = await source.register('9876543210', form);
    expect(session.user.status, 'pending');
    final sent = server.requests.last.data as Map<String, dynamic>;
    expect(sent['dateOfBirth'], '1995-08-20');
    expect(sent['deviceId'], server.requests.first.data['deviceId']);
    expect(sent['userType'], 'member');
  });

  test('saving the profile sends every field, photo goes as a file', () async {
    final server = _Server((_) => ok({'_id': '2', 'userType': 'member'}));
    final source = ProfileRemoteDataSource(client(server));
    await source.saveProfile(form);
    final saved = server.requests.last;
    expect(saved.method, 'PUT');
    expect(saved.data, containsPair('address', null));
    expect(saved.data, isNot(contains('phone')));

    final file = File('${Directory.systemTemp.path}/jc_photo_test.jpg')
      ..writeAsBytesSync([1, 2, 3]);
    addTearDown(file.deleteSync);
    await source.uploadPhoto(file.path);
    expect(
      server.requests.last.contentType,
      startsWith('multipart/form-data; boundary='),
    );
  });

  test('saves the language on the server', () async {
    final server = _Server((_) => ok(null));
    await AuthRemoteDataSourceImpl(client(server), storage).setLanguage('gu');
    expect(server.requests.single.method, 'PUT');
    expect(server.requests.single.path, '/mobile/v1/auth/language');
    expect(server.requests.single.data, {'language': 'gu'});
  });

  test('the console log shows the whole call', () async {
    final lines = <String>[];
    final dio = Dio()
      ..httpClientAdapter = _Server(
        (_) => ok({'token': 'secret-token', 'name': 'Asha'}),
      )
      ..interceptors.add(ApiLogInterceptor(write: lines.add));
    await dio.post<Map<String, dynamic>>(
      'https://example.test/verify',
      data: {'phone': '9876543210', 'otp': '4321', 'deviceId': 'device-1'},
    );
    final log = lines.join('\n');
    expect(log, contains('API → POST https://example.test/verify'));
    expect(log, contains('API ← 200'));
    expect(log, contains('"name": "Asha"'));
    for (final value in ['9876543210', '4321', 'device-1', 'secret-token']) {
      expect(log, contains(value));
    }
  });

  test('reads the user and home shapes of the API guide', () {
    final user = UserModel.fromJson({
      '_id': '3',
      'userType': 'member',
      'name': 'Ravi Jaiswal',
      'phone': '9876500000',
      'status': 'pending',
    });
    expect(user.id, '3');
    expect(user.mobile, '9876500000');
    expect(user.type, UserType.member);
    expect(UserModel.fromJson(user.toJson()), user);

    final home = GuestHomeModel.fromJson({
      'banners': [
        {
          'title': 'Annual Function',
          'image': {'url': '/api/v1/files/1'},
        },
      ],
      'notices': [
        {'title': 'General Meeting', 'publishedAt': '2026-12-25T09:11:50.99Z'},
      ],
    });
    expect(home.banners.single.imageUrl, endsWith('/api/v1/files/1'));
    expect(home.latestNotice?.title, 'General Meeting');
  });
}
