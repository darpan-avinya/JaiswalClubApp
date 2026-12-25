import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../constants/app_constants.dart';
import '../storage/local_storage_service.dart';

/// Holds the chosen app language. `null` means the user has not chosen yet.
class LocaleCubit extends Cubit<Locale?> {
  LocaleCubit(this._storage) : super(_read(_storage));

  final LocalStorageService _storage;

  static Locale? _read(LocalStorageService storage) {
    final code = storage.getString(AppConstants.localeKey);
    return code == null ? null : Locale(code);
  }

  Future<void> select(String languageCode) async {
    await _storage.setString(AppConstants.localeKey, languageCode);
    emit(Locale(languageCode));
  }
}
