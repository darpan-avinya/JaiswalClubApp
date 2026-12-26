import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/error/failures.dart';
import '../../../core/error/result.dart';
import '../../auth/models/user_model.dart';
import '../../auth/repository/auth_repository.dart';
import '../models/lookup_item.dart';
import '../models/profile_form_data.dart';
import '../repository/profile_repository.dart';

enum ProfileFormStatus { loading, loadFailed, ready, saving, saved }

class ProfileFormState extends Equatable {
  const ProfileFormState({
    this.status = ProfileFormStatus.loading,
    this.lookups,
    this.cities = const [],
    this.citiesLoading = false,
    this.failure,
    this.user,
    this.photoFailed = false,
  });

  final ProfileFormStatus status;
  final ProfileLookups? lookups;
  final List<LookupItem> cities;
  final bool citiesLoading;

  /// Set for one state only, right after something went wrong.
  final Failure? failure;

  /// The saved user, once [status] is [ProfileFormStatus.saved].
  final UserModel? user;

  /// The details were saved but the photo was not.
  final bool photoFailed;

  ProfileFormState copyWith({
    ProfileFormStatus? status,
    ProfileLookups? lookups,
    List<LookupItem>? cities,
    bool? citiesLoading,
    Failure? failure,
    UserModel? user,
    bool? photoFailed,
  }) {
    return ProfileFormState(
      status: status ?? this.status,
      lookups: lookups ?? this.lookups,
      cities: cities ?? this.cities,
      citiesLoading: citiesLoading ?? this.citiesLoading,
      failure: failure,
      user: user ?? this.user,
      photoFailed: photoFailed ?? this.photoFailed,
    );
  }

  @override
  List<Object?> get props => [
    status,
    lookups,
    cities,
    citiesLoading,
    failure,
    user,
    photoFailed,
  ];
}

/// Drives the registration and edit profile form.
class ProfileFormCubit extends Cubit<ProfileFormState> {
  ProfileFormCubit(this._auth, this._profile) : super(const ProfileFormState());

  final AuthRepository _auth;
  final ProfileRepository _profile;
  int? _stateId;

  /// Reads the lists of the form; [stateId] is the one already chosen.
  Future<void> load({int? stateId}) async {
    emit(const ProfileFormState());
    switch (await _profile.lookups()) {
      case Success(data: final lookups):
        emit(state.copyWith(status: ProfileFormStatus.ready, lookups: lookups));
        if (stateId != null) await loadCities(stateId);
      case ErrorResult(failure: final failure):
        emit(
          state.copyWith(
            status: ProfileFormStatus.loadFailed,
            failure: failure,
          ),
        );
    }
  }

  Future<void> loadCities(int stateId) async {
    _stateId = stateId;
    emit(state.copyWith(cities: const [], citiesLoading: true));
    final result = await _profile.cities(stateId);
    // A newer choice of state wins over a slow answer.
    if (isClosed || _stateId != stateId) return;
    switch (result) {
      case Success(data: final cities):
        emit(state.copyWith(cities: cities, citiesLoading: false));
      case ErrorResult(failure: final failure):
        emit(state.copyWith(citiesLoading: false, failure: failure));
    }
  }

  /// Registers [newMobile], or saves the profile when it is `null`.
  Future<void> submit(
    ProfileFormData data, {
    String? newMobile,
    String? photoPath,
  }) async {
    if (state.status != ProfileFormStatus.ready) return;
    emit(state.copyWith(status: ProfileFormStatus.saving));
    final result = newMobile == null
        ? await _profile.save(data)
        : await _auth.register(mobile: newMobile, data: data);
    switch (result) {
      case ErrorResult(failure: final failure):
        emit(state.copyWith(status: ProfileFormStatus.ready, failure: failure));
      case Success(data: var user):
        var photoFailed = false;
        if (photoPath != null) {
          switch (await _profile.uploadPhoto(photoPath)) {
            case Success(data: final updated):
              user = updated;
            case ErrorResult():
              photoFailed = true;
          }
        }
        emit(
          state.copyWith(
            status: ProfileFormStatus.saved,
            user: user,
            photoFailed: photoFailed,
          ),
        );
    }
  }
}
