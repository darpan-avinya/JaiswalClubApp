import 'package:get_it/get_it.dart';

import 'package:jaiswal_club/core/di/injection_container.dart';
import 'package:jaiswal_club/core/localization/locale_cubit.dart';
import 'package:jaiswal_club/core/network/network_info.dart';
import 'package:jaiswal_club/features/auth/repository/auth_local_data_source.dart';
import 'package:jaiswal_club/features/auth/repository/auth_remote_data_source.dart';
import 'package:jaiswal_club/features/benefits/repository/benefits_data_source.dart';
import 'package:jaiswal_club/features/content/repository/content_data_source.dart';
import 'package:jaiswal_club/features/directory/repository/directory_data_source.dart';
import 'package:jaiswal_club/features/home/repository/home_data_source.dart';
import 'package:jaiswal_club/features/membership/repository/membership_data_source.dart';
import 'package:jaiswal_club/features/profile/repository/profile_data_source.dart';

import 'fake_auth.dart';
import 'fake_benefits.dart';
import 'fake_content.dart';
import 'fake_directory.dart';
import 'fake_home.dart';
import 'fake_membership.dart';
import 'fake_network.dart';
import 'fake_profile.dart';

/// The app's dependencies with the server replaced by sample data. Pass [auth]
/// to watch it, or to keep the same "server" across a restart.
Future<void> initTestDependencies({AuthRemoteDataSource? auth}) async {
  await initDependencies();
  // Nothing has been created yet, so everything picks up the replacements.
  Future<void> replace<T extends Object>(T Function() create) async {
    await sl.unregister<T>();
    sl.registerLazySingleton<T>(create);
  }

  await replace<NetworkInfo>(AlwaysConnected.new);
  await replace<AuthRemoteDataSource>(() => auth ?? AuthMockDataSource());
  await replace<ProfileDataSource>(
    () => ProfileMockDataSource(sl<AuthLocalDataSource>()),
  );
  await replace<ContentDataSource>(
    () => ContentMockDataSource(
      () => GetIt.instance<LocaleCubit>().state?.languageCode,
    ),
  );
  await replace<MembershipDataSource>(MembershipMockDataSource.new);
  await replace<BenefitsDataSource>(BenefitsMockDataSource.new);
  await replace<DirectoryDataSource>(DirectoryMockDataSource.new);
  await replace<HomeDataSource>(
    () => HomeMockDataSource(
      () => GetIt.instance<LocaleCubit>().state?.languageCode,
    ),
  );
}
