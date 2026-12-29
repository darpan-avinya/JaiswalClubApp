// The real app, with sample data on the screens whose API is not connected yet.
// Run: flutter run -t test/support/preview_main.dart
import 'package:material_ui/material_ui.dart';

import 'package:jaiswal_club/app.dart';
import 'package:jaiswal_club/core/di/injection_container.dart';
import 'package:jaiswal_club/core/localization/locale_cubit.dart';
import 'package:jaiswal_club/features/benefits/repository/benefits_data_source.dart';
import 'package:jaiswal_club/features/content/repository/content_data_source.dart';
import 'package:jaiswal_club/features/directory/repository/directory_data_source.dart';
import 'package:jaiswal_club/features/membership/repository/membership_data_source.dart';

import 'fake_benefits.dart';
import 'fake_content.dart';
import 'fake_directory.dart';
import 'fake_membership.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();
  await sl.unregister<ContentDataSource>();
  sl.registerLazySingleton<ContentDataSource>(
    () => ContentMockDataSource(() => sl<LocaleCubit>().state?.languageCode),
  );
  await sl.unregister<MembershipDataSource>();
  sl.registerLazySingleton<MembershipDataSource>(MembershipMockDataSource.new);
  await sl.unregister<BenefitsDataSource>();
  sl.registerLazySingleton<BenefitsDataSource>(BenefitsMockDataSource.new);
  await sl.unregister<DirectoryDataSource>();
  sl.registerLazySingleton<DirectoryDataSource>(DirectoryMockDataSource.new);
  runApp(const JaiswalClubApp());
}
