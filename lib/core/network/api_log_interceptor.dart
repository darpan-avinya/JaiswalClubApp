import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

/// Prints every API call to the console in debug builds: URL, request and
/// response. Tokens, OTPs and phone numbers are shown too, for development;
/// release builds print nothing.
class ApiLogInterceptor extends Interceptor {
  ApiLogInterceptor({this.write});

  /// Where lines go; the console unless a test listens.
  final void Function(String line)? write;

  static const _maxLines = 120;
  static const _width = 100;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    _box('API → ${options.method} ${options.uri}', 'request', options.data);
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    final request = response.requestOptions;
    _box(
      'API ← ${response.statusCode} ${request.method} ${request.uri}',
      'response',
      response.data,
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final request = err.requestOptions;
    _box(
      'API ✖ ${err.response?.statusCode ?? err.type.name} '
          '${request.method} ${request.uri}',
      'response',
      err.response?.data,
    );
    handler.next(err);
  }

  /// One call as a box: the URL on top, then [data] line by line.
  void _box(String title, String label, Object? data) {
    _print('┌${'─' * _width}');
    _print('│ $title');
    if (data != null) {
      _print('├${'─' * _width}');
      _print('│ $label:');
      final lines = _format(data);
      for (final line in lines.take(_maxLines)) {
        // Android cuts very long console lines, so they are wrapped here.
        for (var i = 0; i < line.length; i += _width) {
          final end = i + _width < line.length ? i + _width : line.length;
          _print('│ ${line.substring(i, end)}');
        }
      }
      if (lines.length > _maxLines) {
        _print('│ … ${lines.length - _maxLines} more lines');
      }
    }
    _print('└${'─' * _width}');
  }

  List<String> _format(Object data) {
    final Object shown = switch (data) {
      List<int>() => '<${data.length} bytes>',
      FormData() => {
        for (final field in data.fields) field.key: field.value,
        for (final file in data.files) file.key: '<file>',
      },
      _ => data,
    };
    return const JsonEncoder.withIndent(
      '  ',
      _asText,
    ).convert(shown).split('\n');
  }

  static Object? _asText(Object? value) => value.toString();

  void _print(String line) => (write ?? debugPrint)(line);
}
