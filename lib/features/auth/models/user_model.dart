import 'package:equatable/equatable.dart';

import '../../profile/models/profile_model.dart';

/// A signed-in user is either a member or a paid non-member (matrimony only).
enum UserType { member, nonMember }

/// Authenticated user profile model.
class UserModel extends Equatable {
  const UserModel({
    required this.id,
    required this.name,
    required this.mobile,
    this.role,
    this.type = UserType.member,
    this.permissions = const [],
    this.status,
    this.email,
    this.profile,
  });

  final String id;
  final String name;
  final String mobile;
  final String? role;
  final UserType type;

  /// `pending` until an admin approves the account, then `active`.
  final String? status;
  final String? email;

  /// `null` until the profile form has been filled in.
  final ProfileModel? profile;

  /// Permission codes granted by the user's role, sent by the API.
  final List<String> permissions;

  /// Reads both the API's user and the copy cached on the phone.
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: (json['_id'] ?? json['id'] ?? '').toString(),
      name: (json['name'] ?? '') as String,
      mobile: (json['phone'] ?? json['mobile'] ?? '').toString(),
      role: json['role'] as String?,
      // Unknown or missing values get the lower access level.
      type: (json['userType'] ?? json['type']) == UserType.member.name
          ? UserType.member
          : UserType.nonMember,
      permissions: [...?(json['permissions'] as List?)?.whereType<String>()],
      status: json['status'] as String?,
      email: json['email'] as String?,
      profile: switch (json['profile']) {
        final Map<String, dynamic> map => ProfileModel.fromJson(map),
        _ => null,
      },
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'mobile': mobile,
      if (role != null) 'role': role,
      'type': type.name,
      'permissions': permissions,
      if (status != null) 'status': status,
      if (email != null) 'email': email,
      if (profile != null) 'profile': profile!.toJson(),
    };
  }

  /// [email] is replaced even when `null`, as saving the form can clear it.
  UserModel copyWith({
    String? name,
    required String? email,
    ProfileModel? profile,
  }) {
    return UserModel(
      id: id,
      name: name ?? this.name,
      mobile: mobile,
      role: role,
      type: type,
      permissions: permissions,
      status: status,
      email: email,
      profile: profile ?? this.profile,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    mobile,
    role,
    type,
    permissions,
    status,
    email,
    profile,
  ];
}
