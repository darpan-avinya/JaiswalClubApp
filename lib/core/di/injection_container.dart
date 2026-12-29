import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/auth/bloc/auth_bloc.dart';
import '../../features/auth/bloc/auth_event.dart';
import '../../features/auth/repository/auth_local_data_source.dart';
import '../../features/auth/repository/auth_remote_data_source.dart';
import '../../features/auth/repository/auth_repository.dart';
import '../../features/auth/repository/auth_repository_impl.dart';
import '../../features/benefits/repository/benefits_data_source.dart';
import '../../features/benefits/repository/benefits_repository.dart';
import '../../features/content/repository/content_data_source.dart';
import '../../features/content/repository/content_repository.dart';
import '../../features/directory/repository/directory_data_source.dart';
import '../../features/directory/repository/directory_repository.dart';
import '../../features/home/bloc/guest_home_cubit.dart';
import '../../features/home/repository/home_data_source.dart';
import '../../features/home/repository/home_repository.dart';
import '../../features/membership/repository/membership_data_source.dart';
import '../../features/membership/repository/sample_membership_data_source.dart';
import '../../features/membership/repository/membership_repository.dart';
import '../../features/startup/bloc/startup_cubit.dart';
import '../../features/startup/repository/version_data_source.dart';
import '../../features/startup/repository/version_repository.dart';
import '../constants/app_constants.dart';
import '../localization/locale_cubit.dart';
import '../../features/profile/bloc/profile_form_cubit.dart';
import '../../features/profile/bloc/profile_photo_cubit.dart';
import '../../features/profile/repository/profile_data_source.dart';
import '../../features/profile/repository/profile_repository.dart';
import '../network/auth_interceptor.dart';
import '../network/dio_client.dart';
import '../network/network_info.dart';
import '../network/session_renewer.dart';
import '../storage/local_storage_service.dart';
import '../storage/secure_storage_service.dart';

final sl = GetIt.instance;

/// Initializes all core, data, repository, and BLoC dependencies.
Future<void> initDependencies() async {
  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerSingleton<SharedPreferences>(sharedPreferences);
  sl.registerLazySingleton<FlutterSecureStorage>(
    () => const FlutterSecureStorage(
      // Token and device id stay on this phone, out of backups to another.
      iOptions: IOSOptions(
        accessibility: KeychainAccessibility.first_unlock_this_device,
      ),
    ),
  );

  final packageInfo = await PackageInfo.fromPlatform();

  // Core services
  sl.registerLazySingleton<LocalStorageService>(
    () => LocalStorageService(sl<SharedPreferences>()),
  );
  sl.registerLazySingleton<SecureStorageService>(
    () => SecureStorageService(sl<FlutterSecureStorage>()),
  );
  sl.registerLazySingleton<LocaleCubit>(
    () => LocaleCubit(sl<LocalStorageService>()),
  );
  sl.registerLazySingleton<NetworkInfo>(() => const NetworkInfoImpl());
  sl.registerLazySingleton<AuthInterceptor>(
    () => AuthInterceptor(
      secureStorage: sl<SecureStorageService>(),
      renewToken: SessionRenewer(secureStorage: sl<SecureStorageService>())
          .renew,
      onUnauthorized: () {
        if (sl.isRegistered<AuthBloc>()) {
          sl<AuthBloc>().add(const AuthSessionExpired());
        }
      },
    ),
  );
  sl.registerLazySingleton<DioClient>(
    () => DioClient(
      authInterceptor: sl<AuthInterceptor>(),
      languageCode: () => sl<LocaleCubit>().state?.languageCode,
    ),
  );

  // Feature: Startup
  sl.registerLazySingleton<VersionDataSource>(NoMinimumVersion.new);
  sl.registerLazySingleton<VersionRepository>(
    () => VersionRepositoryImpl(
      dataSource: sl<VersionDataSource>(),
      currentVersion: packageInfo.version,
    ),
  );
  sl.registerFactory<StartupCubit>(
    () => StartupCubit(
      sl<VersionRepository>(),
      minDuration: AppConstants.splashMinDuration,
    ),
  );

  // Feature: Guest Home
  sl.registerLazySingleton<HomeDataSource>(
    () => HomeRemoteDataSource(sl<DioClient>()),
  );
  sl.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(
      dataSource: sl<HomeDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );
  sl.registerFactory<GuestHomeCubit>(
    () => GuestHomeCubit(sl<HomeRepository>()),
  );

  // Feature: Public information
  sl.registerLazySingleton<ContentDataSource>(
    () => ContentRemoteDataSource(sl<DioClient>()),
  );
  sl.registerLazySingleton<ContentRepository>(
    () => ContentRepositoryImpl(sl<ContentDataSource>()),
  );

  // Feature: Membership
  sl.registerLazySingleton<MembershipDataSource>(
    () => SampleMembershipDataSource(sl<AuthLocalDataSource>()),
  );
  sl.registerLazySingleton<MembershipRepository>(
    () => MembershipRepositoryImpl(sl<MembershipDataSource>()),
  );

  // Feature: Benefits
  sl.registerLazySingleton<BenefitsDataSource>(
    () => BenefitsRemoteDataSource(sl<DioClient>()),
  );
  sl.registerLazySingleton<BenefitsRepository>(
    () => BenefitsRepositoryImpl(sl<BenefitsDataSource>()),
  );

  // Feature: Directory
  sl.registerLazySingleton<DirectoryDataSource>(
    () => DirectoryRemoteDataSource(sl<DioClient>()),
  );
  sl.registerLazySingleton<DirectoryRepository>(
    () => DirectoryRepositoryImpl(sl<DirectoryDataSource>()),
  );

  // Feature: Auth
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(sl<DioClient>(), sl<SecureStorageService>()),
  );
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(
      secureStorage: sl<SecureStorageService>(),
      localStorage: sl<LocalStorageService>(),
    ),
  );
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: sl<AuthRemoteDataSource>(),
      localDataSource: sl<AuthLocalDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );
  sl.registerLazySingleton<AuthBloc>(
    () => AuthBloc(authRepository: sl<AuthRepository>()),
  );

  // Feature: Profile
  sl.registerLazySingleton<ProfileDataSource>(
    () => ProfileRemoteDataSource(sl<DioClient>()),
  );
  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(
      source: sl<ProfileDataSource>(),
      local: sl<AuthLocalDataSource>(),
    ),
  );
  sl.registerFactory<ProfileFormCubit>(
    () => ProfileFormCubit(sl<AuthRepository>(), sl<ProfileRepository>()),
  );

  sl.registerFactory<ProfilePhotoCubit>(
    () => ProfilePhotoCubit(sl<ProfileRepository>()),
  );
}
