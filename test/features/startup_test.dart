import 'package:flutter_test/flutter_test.dart';

import 'package:jaiswal_club/core/router/app_router.dart';
import 'package:jaiswal_club/features/auth/bloc/auth_state.dart';
import 'package:jaiswal_club/features/startup/bloc/startup_cubit.dart';
import 'package:jaiswal_club/features/startup/repository/version_data_source.dart';
import 'package:jaiswal_club/features/startup/repository/version_repository.dart';

class _Source implements VersionDataSource {
  _Source(this.minimum, {this.fails = false});

  final String? minimum;
  final bool fails;

  @override
  Future<String?> getMinimumVersion() async {
    if (fails) throw Exception('offline');
    return minimum;
  }
}

Future<StartupStatus> check(VersionDataSource source) async {
  final cubit = StartupCubit(
    VersionRepositoryImpl(dataSource: source, currentVersion: '1.9.0'),
    minDuration: Duration.zero,
  );
  await cubit.check();
  return cubit.state;
}

void main() {
  test('versions are compared number by number', () {
    expect(VersionRepositoryImpl.isOlder('1.9.0', '1.10.0'), isTrue);
    expect(VersionRepositoryImpl.isOlder('1.0.0', '1.0.0'), isFalse);
    expect(VersionRepositoryImpl.isOlder('2.0', '1.9.9'), isFalse);
  });

  test('only a too old version is blocked', () async {
    expect(await check(_Source('2.0.0')), StartupStatus.updateRequired);
    expect(await check(_Source('1.0.0')), StartupStatus.ready);
    expect(await check(_Source(null)), StartupStatus.ready);
    expect(await check(_Source('9.0.0', fails: true)), StartupStatus.ready);
  });

  test('nothing is reachable until the app is ready', () {
    String? go(String location) => AppRouter.redirectFor(
      const AuthUnauthenticated(),
      hasLanguage: true,
      location: location,
      appReady: false,
    );
    expect(go('/'), isNull);
    expect(go('/events'), '/');
  });
}
