import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:jaiswal_club/core/di/injection_container.dart';
import 'package:jaiswal_club/core/error/exceptions.dart';
import 'package:jaiswal_club/core/pagination/paged.dart';
import 'package:jaiswal_club/features/content/models/content_models.dart';
import 'package:jaiswal_club/features/content/repository/content_data_source.dart';
import 'package:jaiswal_club/features/content/repository/content_repository.dart';
import 'package:jaiswal_club/features/content/screens/notices_screen.dart';
import 'package:jaiswal_club/l10n/app_localizations.dart';

import 'support/fake_content.dart';

/// 45 notices in pages of 20; the second page fails the first time.
class _Source extends EmptyContentDataSource {
  final asked = <int>[];
  bool _fail = true;

  @override
  Future<Paged<Notice>> getNotices(int page) async {
    asked.add(page);
    if (page == 2 && _fail) {
      _fail = false;
      throw const NetworkException(message: '');
    }
    final from = (page - 1) * 20;
    return Paged([
      for (var i = from; i < from + 20 && i < 45; i++)
        Notice(title: 'Notice $i'),
    ], hasMore: page < 3);
  }
}

void main() {
  testWidgets('the next page loads at the end, and can be tried again', (
    tester,
  ) async {
    final source = _Source();
    sl.registerSingleton<ContentDataSource>(source);
    sl.registerSingleton<ContentRepository>(ContentRepositoryImpl(source));
    addTearDown(sl.reset);
    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: NoticesScreen(),
      ),
    );
    await tester.pumpAndSettle();
    // Only what is near the screen has been asked for.
    expect(source.asked, [1]);

    final list = find.byType(Scrollable);
    await tester.scrollUntilVisible(find.text('Retry'), 300, scrollable: list);
    expect(source.asked, [1, 2]);
    await tester.ensureVisible(find.text('Retry'));
    await tester.pump();
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Notice 44'),
      300,
      scrollable: list,
    );
    expect(source.asked, [1, 2, 2, 3]);
  });
}
