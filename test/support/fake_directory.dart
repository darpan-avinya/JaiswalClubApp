import 'package:jaiswal_club/core/pagination/paged.dart';
import 'package:jaiswal_club/features/directory/models/directory_models.dart';
import 'package:jaiswal_club/features/directory/repository/directory_data_source.dart';

/// Sample office bearers, as in the proposal.
class DirectoryMockDataSource implements DirectoryDataSource {
  const DirectoryMockDataSource();

  static const _officers = [
    DirectoryOfficer(
      id: '1',
      name: 'Ramesh Jaiswal',
      role: 'President',
      city: 'Surat',
      team: 'Leaders',
      phone: '+91 90000 00001',
    ),
    DirectoryOfficer(
      id: '2',
      name: 'Asha Jaiswal',
      role: 'Event Head',
      city: 'Surat',
      team: 'EventsAndFinance',
    ),
  ];

  static const _cities = [
    DirectoryCity(id: '1', name: 'Ahmedabad'),
    DirectoryCity(id: '2', name: 'Surat'),
    DirectoryCity(id: '3', name: 'Vadodara'),
  ];

  @override
  Future<Paged<DirectoryCity>> getCities(String query, int page) async =>
      Paged([
        for (final city in _cities)
          if (city.name.toLowerCase().contains(query.toLowerCase())) city,
      ]);

  @override
  Future<Paged<DirectoryOfficer>> getCityOfficers(
    String cityId,
    int page,
  ) async => Paged(switch (cityId) {
    '2' => _officers,
    '' => const [DirectoryOfficer(id: '3', name: 'Mohan', role: 'Chairman')],
    _ => const [],
  });

  @override
  Future<Paged<DirectoryOfficer>> search(String query, int page) async {
    final wanted = query.toLowerCase();
    return Paged([
      for (final o in _officers)
        if ('${o.name} ${o.city} ${o.role}'.toLowerCase().contains(wanted)) o,
    ]);
  }
}
