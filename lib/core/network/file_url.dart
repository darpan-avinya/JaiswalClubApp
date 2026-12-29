import '../constants/app_constants.dart';

/// The address of an API file object (`{"url": "/api/v1/files/..."}`), whose
/// path is relative to the server. `null` when there is no file.
String? fileUrl(Object? file) {
  final path = (file as Map<String, dynamic>?)?['url'] as String?;
  return path == null ? null : '${AppConstants.baseUrl}$path';
}
