import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Guards the rule: all UI text exists in Gujarati, Hindi and English.
void main() {
  Map<String, dynamic> arb(String code) =>
      jsonDecode(File('lib/l10n/app_$code.arb').readAsStringSync())
          as Map<String, dynamic>;
  Set<String> keys(Map<String, dynamic> map) =>
      map.keys.where((k) => !k.startsWith('@')).toSet();

  // Text written directly into a widget instead of coming from the ARB files.
  const quoted = r"""['"][^'"$]*[A-Za-z\u0900-\u097F\u0A80-\u0AFF]{2}""";
  final hardCoded = RegExp(
    r'(\bText\(\s*|\b(label|labelText|title|subtitle|hintText|helperText|'
    r'tooltip|message|retryLabel|semanticLabel)\s*:\s*|\breturn\s+(?=.[A-Z][a-z]+ ))'
    '$quoted',
  );

  test('every key is present and filled in all three languages', () {
    final english = keys(arb('en'));
    for (final code in ['gu', 'hi']) {
      expect(keys(arb(code)), english, reason: 'app_$code.arb');
    }
    for (final code in ['en', 'gu', 'hi']) {
      final map = arb(code);
      for (final key in english) {
        expect((map[key] as String).trim(), isNotEmpty, reason: '$code: $key');
      }
    }
  });

  test('the check recognises hard-coded text', () {
    expect(hardCoded.hasMatch("Text('Save')"), isTrue);
    expect(hardCoded.hasMatch("label: 'Email',"), isTrue);
    expect(hardCoded.hasMatch("return 'Please enter your name';"), isTrue);
    expect(hardCoded.hasMatch('label: l.email,'), isFalse);
  });

  test('no hard-coded text in screens, widgets or navigation', () {
    final uiFile = RegExp(r'/(screens|widgets|router|shell)/|/app\.dart$');
    final found = <String>[];
    for (final file in Directory('lib').listSync(recursive: true)) {
      if (file is! File || !uiFile.hasMatch(file.path)) continue;
      final source = file.readAsStringSync();
      for (final match in hardCoded.allMatches(source)) {
        final line = '\n'.allMatches(source.substring(0, match.start)).length;
        found.add('${file.path}:${line + 1}  ${match.group(0)}');
      }
    }
    expect(found, isEmpty, reason: 'Move these into lib/l10n/*.arb');
  });
}
