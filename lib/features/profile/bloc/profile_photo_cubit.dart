import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/error/result.dart';
import '../repository/profile_repository.dart';

/// Loads the private profile photo; `null` shows the placeholder.
class ProfilePhotoCubit extends Cubit<Uint8List?> {
  ProfilePhotoCubit(this._repository) : super(null);

  final ProfileRepository _repository;

  Future<void> load(String? path) async {
    if (path == null) return emit(null);
    final result = await _repository.photo(path);
    if (isClosed) return;
    if (result case Success(data: final bytes)) emit(bytes);
  }
}
