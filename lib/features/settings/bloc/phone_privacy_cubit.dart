import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/error/failures.dart';
import '../../../core/error/result.dart';
import '../../auth/models/user_model.dart';
import '../../profile/models/profile_form_data.dart';
import '../../profile/models/profile_model.dart';
import '../../profile/repository/profile_repository.dart';

final class PhonePrivacyState extends Equatable {
  const PhonePrivacyState({this.saving = false, this.saved, this.failure});

  final bool saving;

  /// The user as the server returned it after the last save.
  final UserModel? saved;
  final Failure? failure;

  @override
  List<Object?> get props => [saving, saved, failure];
}

/// Saves "Hide my phone number". The API has no call for this one value, so the
/// whole profile form is sent again with it changed.
class PhonePrivacyCubit extends Cubit<PhonePrivacyState> {
  PhonePrivacyCubit(this._repository) : super(const PhonePrivacyState());

  final ProfileRepository _repository;

  /// `null` when the profile lacks a field the API requires.
  static ProfileFormData? formFor(UserModel user, {required bool hide}) {
    final p = user.profile;
    if (p == null) return null;
    final ProfileModel(:dateOfBirth, :gender, :stateId, :cityId, :wingId) = p;
    if (dateOfBirth == null ||
        gender == null ||
        stateId == null ||
        cityId == null ||
        wingId == null) {
      return null;
    }
    return ProfileFormData(
      firstName: p.firstName,
      lastName: p.lastName,
      dateOfBirth: dateOfBirth,
      gender: gender,
      stateId: stateId,
      cityId: cityId,
      wingId: wingId,
      email: user.email,
      address: p.address,
      educationId: p.educationId,
      professionId: p.professionId,
      hidePhoneNumber: hide,
    );
  }

  Future<void> save(UserModel user, {required bool hide}) async {
    final form = formFor(user, hide: hide);
    if (form == null || state.saving) return;
    emit(const PhonePrivacyState(saving: true));
    final result = await _repository.save(form);
    if (isClosed) return;
    emit(switch (result) {
      Success(data: final saved) => PhonePrivacyState(saved: saved),
      ErrorResult(failure: final failure) => PhonePrivacyState(
        failure: failure,
      ),
    });
  }
}
