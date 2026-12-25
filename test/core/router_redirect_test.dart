import 'package:flutter_test/flutter_test.dart';

import 'package:jaiswal_club/core/router/app_router.dart';
import 'package:jaiswal_club/features/auth/bloc/auth_state.dart';
import 'package:jaiswal_club/features/auth/models/user_model.dart';

UserModel user({
  UserType type = UserType.member,
  List<String> permissions = const [],
}) => UserModel(
  id: '1',
  name: 'n',
  mobile: '9000000000',
  type: type,
  permissions: permissions,
);

String? go(AuthState auth, String location, {bool hasLanguage = true}) =>
    AppRouter.redirectFor(auth, hasLanguage: hasLanguage, location: location);

void main() {
  const guest = AuthUnauthenticated();
  final member = AuthAuthenticated(user());
  final nonMember = AuthAuthenticated(user(type: UserType.nonMember));
  final officer = AuthAuthenticated(user(permissions: ['reports.view']));

  test('splash goes to language first, then to the right home', () {
    expect(go(guest, '/', hasLanguage: false), '/language');
    expect(go(guest, '/'), '/guest');
    expect(go(member, '/'), '/home');
    expect(go(nonMember, '/'), '/matrimony');
  });

  test('guest sees events but not member screens', () {
    expect(go(guest, '/events'), isNull);
    expect(go(guest, '/events/detail'), isNull);
    expect(go(guest, '/my-events/rsvp'), '/login');
    expect(go(guest, '/directory'), '/login');
  });

  test('non-member gets matrimony but not the directory', () {
    expect(go(nonMember, '/matrimony/mine'), isNull);
    expect(go(nonMember, '/directory'), '/matrimony');
  });

  test('reports need the permission', () {
    expect(go(member, '/reports'), '/home');
    expect(go(officer, '/reports'), isNull);
  });

  test('unknown user type from the API gets the lower access', () {
    final parsed = UserModel.fromJson({'id': 1, 'type': 'something'});
    expect(parsed.type, UserType.nonMember);
  });
}
