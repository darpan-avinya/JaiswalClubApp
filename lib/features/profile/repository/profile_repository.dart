import 'dart:typed_data';

import '../../../core/error/exceptions.dart';
import '../../../core/error/failures.dart';
import '../../../core/error/result.dart';
import '../../auth/models/user_model.dart';
import '../../auth/repository/auth_local_data_source.dart';
import '../models/lookup_item.dart';
import '../models/profile_form_data.dart';
import 'profile_data_source.dart';

/// The choices offered by the profile form.
typedef ProfileLookups = ({
  List<LookupItem> states,
  List<LookupItem> educations,
  List<LookupItem> professions,
  List<LookupItem> wings,
});

abstract class ProfileRepository {
  Future<Result<ProfileLookups>> lookups();
  Future<Result<List<LookupItem>>> cities(int stateId);
  Future<Result<UserModel>> save(ProfileFormData data);
  Future<Result<UserModel>> uploadPhoto(String path);
  Future<Result<Uint8List>> photo(String path);
}

class ProfileRepositoryImpl implements ProfileRepository {
  const ProfileRepositoryImpl({required this._source, required this._local});

  final ProfileDataSource _source;
  final AuthLocalDataSource _local;

  Future<Result<T>> _guard<T>(Future<T> Function() action) async {
    try {
      return Success(await action());
    } on AppException catch (e) {
      return ErrorResult(Failure.fromException(e));
    } on FormatException catch (e) {
      return ErrorResult(ServerFailure(message: e.message));
    }
  }

  /// Keeps the saved copy of the user up to date.
  Future<UserModel> _remember(Future<UserModel> request) async {
    final user = await request;
    await _local.saveUser(user);
    return user;
  }

  @override
  Future<Result<ProfileLookups>> lookups() => _guard(() async {
    final (states, educations, professions, wings) = await (
      _source.states(),
      _source.educations(),
      _source.professions(),
      _source.wings(),
    ).wait;
    return (
      states: states,
      educations: educations,
      professions: professions,
      wings: wings,
    );
  });

  @override
  Future<Result<List<LookupItem>>> cities(int stateId) =>
      _guard(() => _source.cities(stateId));

  @override
  Future<Result<UserModel>> save(ProfileFormData data) =>
      _guard(() => _remember(_source.saveProfile(data)));

  @override
  Future<Result<UserModel>> uploadPhoto(String path) =>
      _guard(() => _remember(_source.uploadPhoto(path)));

  @override
  Future<Result<Uint8List>> photo(String path) =>
      _guard(() => _source.photo(path));
}
