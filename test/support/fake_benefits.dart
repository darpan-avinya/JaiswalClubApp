import 'package:jaiswal_club/core/pagination/paged.dart';
import 'package:jaiswal_club/features/benefits/models/benefit.dart';
import 'package:jaiswal_club/features/benefits/repository/benefits_data_source.dart';

/// Sample offers, as in the proposal.
class BenefitsMockDataSource implements BenefitsDataSource {
  const BenefitsMockDataSource();

  @override
  Future<Paged<Benefit>> getBenefits(int page) async => Paged([
    Benefit(
      id: '1',
      title: 'Health check-up offer',
      summary: 'Sample benefit',
      description: 'Show your membership at the counter to use this offer.',
      discount: '20%',
      validTill: DateTime(2027, 3, 31),
      city: 'Surat',
      state: 'Gujarat',
      phone: '+91 90000 00000',
    ),
    const Benefit(id: '2', title: 'Coaching fee discount'),
  ]);
}

/// A server with no offers.
class NoBenefitsDataSource implements BenefitsDataSource {
  const NoBenefitsDataSource();

  @override
  Future<Paged<Benefit>> getBenefits(int page) async => const Paged([]);
}
