import 'package:equatable/equatable.dart';

/// One entry of a server list: state, city, education or profession.
class LookupItem extends Equatable {
  const LookupItem(this.id, this.name);

  final int id;
  final String name;

  factory LookupItem.fromJson(Map<String, dynamic> json) =>
      LookupItem((json['id'] as num).toInt(), json['name'] as String);

  @override
  List<Object?> get props => [id, name];
}
