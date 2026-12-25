import '../../features/auth/models/user_model.dart';

/// Who may open a screen.
enum Access {
  /// Everyone, without login.
  public,

  /// Matrimony: members and paid non-members.
  matrimony,

  /// Members only.
  member,

  /// Members whose role grants `reports.view`.
  reports;

  bool allows(UserModel? user) => switch (this) {
    Access.public => true,
    Access.matrimony => user != null,
    Access.member => user?.type == UserType.member,
    Access.reports =>
      user?.type == UserType.member &&
          user!.permissions.contains('reports.view'),
  };
}
