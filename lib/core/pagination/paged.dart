import 'package:equatable/equatable.dart';

/// How many items a list asks for at a time.
const pageSize = 20;

/// One page from an API that answers `items`, `page`, `pageSize`, `totalCount`.
class Paged<T> extends Equatable {
  const Paged(this.items, {this.hasMore = false});

  final List<T> items;
  final bool hasMore;

  @override
  List<Object?> get props => [items, hasMore];
}
