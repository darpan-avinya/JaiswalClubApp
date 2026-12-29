import '../../features/auth/models/user_model.dart';

/// Who may open a screen.
enum Access {
  /// Everyone, without login.
  public,

  /// Matrimony: members and paid non-members.
  matrimony,

  /// Members only.
  member,

  /// Members the office has approved.
  approvedMember,

  /// Members whose role grants `Reports.View`.
  reports;

  bool allows(UserModel? user) => switch (this) {
    Access.public => true,
    Access.matrimony => user != null,
    Access.member => user?.type == UserType.member,
    Access.approvedMember =>
      user?.type == UserType.member && user!.status == 'active',
    Access.reports =>
      user?.type == UserType.member &&
          user!.permissions.contains('Reports.View'),
  };
}
