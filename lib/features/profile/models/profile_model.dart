import 'package:equatable/equatable.dart';

/// The profile form as the API returns it. Names of places, education and so
/// on are server data.
class ProfileModel extends Equatable {
  const ProfileModel({
    required this.firstName,
    required this.lastName,
    this.dateOfBirth,
    this.gender,
    this.stateId,
    this.state,
    this.cityId,
    this.city,
    this.address,
    this.educationId,
    this.education,
    this.professionId,
    this.profession,
    this.group,
    this.wingId,
    this.wing,
    this.hidePhoneNumber = false,
    this.image,
  });

  final String firstName;
  final String lastName;
  final DateTime? dateOfBirth;

  /// `male`, `female` or `other`.
  final String? gender;
  final int? stateId;
  final String? state;
  final int? cityId;
  final String? city;
  final String? address;
  final int? educationId;
  final String? education;
  final int? professionId;
  final String? profession;

  /// `women`, `youth` or `elder`, set by the server.
  final String? group;

  /// The wing the member chose, and its name as the server wrote it.
  final int? wingId;
  final String? wing;
  final bool hidePhoneNumber;

  /// Path of the private photo; needs the token to load.
  final String? image;

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      firstName: (json['firstName'] ?? '') as String,
      lastName: (json['lastName'] ?? '') as String,
      dateOfBirth: DateTime.tryParse((json['dateOfBirth'] ?? '') as String),
      gender: json['gender'] as String?,
      stateId: (json['stateId'] as num?)?.toInt(),
      state: json['state'] as String?,
      cityId: (json['cityId'] as num?)?.toInt(),
      city: json['city'] as String?,
      address: json['address'] as String?,
      educationId: (json['educationId'] as num?)?.toInt(),
      education: json['education'] as String?,
      professionId: (json['professionId'] as num?)?.toInt(),
      profession: json['profession'] as String?,
      group: json['group'] as String?,
      wingId: (json['wingId'] as num?)?.toInt(),
      wing: json['wing'] as String?,
      hidePhoneNumber: json['hidePhoneNumber'] as bool? ?? false,
      image: json['image'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'firstName': firstName,
    'lastName': lastName,
    'dateOfBirth': dateOfBirth == null ? null : apiDate(dateOfBirth!),
    'gender': gender,
    'stateId': stateId,
    'state': state,
    'cityId': cityId,
    'city': city,
    'address': address,
    'educationId': educationId,
    'education': education,
    'professionId': professionId,
    'profession': profession,
    'group': group,
    'wingId': wingId,
    'wing': wing,
    'hidePhoneNumber': hidePhoneNumber,
    'image': image,
  };

  /// `YYYY-MM-DD`, the API's format for plain dates.
  static String apiDate(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';

  @override
  List<Object?> get props => [
    firstName,
    lastName,
    dateOfBirth,
    gender,
    stateId,
    state,
    cityId,
    city,
    address,
    educationId,
    education,
    professionId,
    profession,
    group,
    wingId,
    wing,
    hidePhoneNumber,
    image,
  ];
}
