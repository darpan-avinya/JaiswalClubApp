import 'package:equatable/equatable.dart';

import 'profile_model.dart';

/// What the user typed into the registration or edit profile form.
class ProfileFormData extends Equatable {
  const ProfileFormData({
    required this.firstName,
    required this.lastName,
    required this.dateOfBirth,
    required this.gender,
    required this.stateId,
    required this.cityId,
    required this.wingId,
    this.email,
    this.address,
    this.educationId,
    this.professionId,
    this.hidePhoneNumber = false,
  });

  final String firstName;
  final String lastName;
  final DateTime dateOfBirth;
  final String gender;
  final int stateId;
  final int cityId;

  /// Women, Youth or Elder, from the server's list.
  final int wingId;
  final String? email;
  final String? address;
  final int? educationId;
  final int? professionId;
  final bool hidePhoneNumber;

  /// The API expects the whole form: an optional field left out is cleared.
  Map<String, dynamic> toJson() => {
    'firstName': firstName,
    'lastName': lastName,
    'email': email,
    'dateOfBirth': ProfileModel.apiDate(dateOfBirth),
    'gender': gender,
    'stateId': stateId,
    'cityId': cityId,
    'wingId': wingId,
    'address': address,
    'educationId': educationId,
    'professionId': professionId,
    'hidePhoneNumber': hidePhoneNumber,
  };

  @override
  List<Object?> get props => [toJson()];
}
