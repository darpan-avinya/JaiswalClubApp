import 'dart:async';

import '../error/exceptions.dart';
import '../pagination/paged.dart';
import 'dio_client.dart';

/// One page of an API list, each item read by [read].
Future<Paged<T>> getPage<T>(
  DioClient client,
  String path,
  int page,
  FutureOr<T> Function(Map<String, dynamic>) read, {
  Map<String, dynamic> query = const {},
}) async {
  final response = await client.get<Map<String, dynamic>>(
    path,
    queryParameters: {...query, 'page': page, 'pageSize': pageSize},
  );
  final data = response.data;
  final items = data?['items'] as List<dynamic>?;
  if (items == null) throw const ServerException(message: '');
  // The server may give fewer than asked; its own size counts.
  final size = data!['pageSize'] as int? ?? pageSize;
  final total = data['totalCount'] as int? ?? 0;
  return Paged(
    await Future.wait([
      for (final json in items.cast<Map<String, dynamic>>())
        Future.value(read(json)),
    ]),
    hasMore: items.isNotEmpty && page * size < total,
  );
}
