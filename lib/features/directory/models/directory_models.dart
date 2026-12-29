import 'package:equatable/equatable.dart';

/// A city that has office bearers, or [national] for those of all India.
class DirectoryCity extends Equatable {
  const DirectoryCity({required this.id, required this.name, this.imageUrl});

  final String id;
  final String name;

  /// `null` until a picture is added in the Admin Panel.
  final String? imageUrl;

  /// Not a city: the office bearers of all India, who have none.
  static const national = DirectoryCity(id: '', name: '');

  @override
  List<Object?> get props => [id, name, imageUrl];
}

/// A person who holds a post. Ordinary members are never listed.
class DirectoryOfficer extends Equatable {
  const DirectoryOfficer({
    required this.id,
    required this.name,
    required this.role,
    this.city = '',
    this.team = '',
    this.phone,
    this.photoUrl,
  });

  final String id;
  final String name;
  final String role;
  final String city;

  /// `Leaders` or `EventsAndFinance`. The city screen groups by it.
  final String team;

  /// `null` when the server does not let this user see it.
  final String? phone;
  final String? photoUrl;

  @override
  List<Object?> get props => [id, name, role, city, team, phone, photoUrl];
}
