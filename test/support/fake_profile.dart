import 'dart:io';
import 'dart:typed_data';

import 'package:jaiswal_club/features/auth/models/user_model.dart';
import 'package:jaiswal_club/features/auth/repository/auth_local_data_source.dart';
import 'package:jaiswal_club/features/profile/models/lookup_item.dart';
import 'package:jaiswal_club/features/profile/models/profile_form_data.dart';
import 'package:jaiswal_club/features/profile/models/profile_model.dart';
import 'package:jaiswal_club/features/profile/repository/profile_data_source.dart';

/// Sample lists for development; "saving" changes the user kept on the phone.
class ProfileMockDataSource implements ProfileDataSource {
  const ProfileMockDataSource(this._local);

  final AuthLocalDataSource _local;

  static const _states = [LookupItem(7, 'Gujarat'), LookupItem(20, 'Bihar')];
  static const _cities = {
    7: [LookupItem(1, 'Ahmedabad'), LookupItem(2, 'Surat')],
    20: [LookupItem(3, 'Patna')],
  };
  static const _educations = [
    LookupItem(1, 'Graduate'),
    LookupItem(2, 'Post Graduate'),
  ];
  static const _professions = [
    LookupItem(1, 'Business'),
    LookupItem(2, 'Service'),
  ];

  static const _wings = [
    LookupItem(1, 'Women'),
    LookupItem(2, 'Youth'),
    LookupItem(3, 'Elder'),
  ];

  @override
  Future<List<LookupItem>> wings() async => _wings;

  @override
  Future<List<LookupItem>> states() async => _states;

  @override
  Future<List<LookupItem>> cities(int stateId) async =>
      _cities[stateId] ?? const [];

  @override
  Future<List<LookupItem>> educations() async => _educations;

  @override
  Future<List<LookupItem>> professions() async => _professions;

  /// The API's profile for [data], with names looked up in the sample lists.
  static ProfileModel profileFrom(ProfileFormData data, {String? image}) {
    String? name(List<LookupItem> list, int? id) =>
        list.where((i) => i.id == id).firstOrNull?.name;
    return ProfileModel(
      firstName: data.firstName,
      lastName: data.lastName,
      dateOfBirth: data.dateOfBirth,
      gender: data.gender,
      stateId: data.stateId,
      state: name(_states, data.stateId),
      cityId: data.cityId,
      city: name(_cities[data.stateId] ?? const [], data.cityId),
      address: data.address,
      educationId: data.educationId,
      education: name(_educations, data.educationId),
      professionId: data.professionId,
      profession: name(_professions, data.professionId),
      group: data.gender == 'female' ? 'women' : 'youth',
      wingId: data.wingId,
      wing: name(_wings, data.wingId),
      hidePhoneNumber: data.hidePhoneNumber,
      image: image,
    );
  }

  @override
  Future<UserModel> saveProfile(ProfileFormData data) async {
    final user = _local.getCachedUser()!;
    return user.copyWith(
      name: '${data.firstName} ${data.lastName}',
      email: data.email,
      profile: profileFrom(data, image: user.profile?.image),
    );
  }

  /// The "path" of a mock photo is the picked file itself.
  @override
  Future<UserModel> uploadPhoto(String path) async {
    final user = _local.getCachedUser()!;
    final json = user.profile!.toJson()..['image'] = path;
    return user.copyWith(
      email: user.email,
      profile: ProfileModel.fromJson(json),
    );
  }

  @override
  Future<Uint8List> photo(String path) => File(path).readAsBytes();
}
