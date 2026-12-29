import 'package:equatable/equatable.dart';

/// An offer for members. Everything here is server data.
class Benefit extends Equatable {
  const Benefit({
    required this.id,
    required this.title,
    this.summary = '',
    this.description = '',
    this.imageUrl,
    this.discount = '',
    this.validTill,
    this.city = '',
    this.state = '',
    this.allIndia = false,
    this.phone = '',
  });

  final String id;
  final String title;

  /// One line for the list.
  final String summary;
  final String description;
  final String? imageUrl;
  final String discount;
  final DateTime? validTill;

  /// Where it can be used: a [city], a whole [state] or [allIndia].
  final String city;
  final String state;
  final bool allIndia;
  final String phone;

  @override
  List<Object?> get props => [
    id,
    title,
    summary,
    description,
    imageUrl,
    discount,
    validTill,
    city,
    state,
    allIndia,
    phone,
  ];
}
