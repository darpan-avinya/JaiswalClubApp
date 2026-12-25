import '../../l10n/app_localizations.dart';
import '../error/failures.dart';

/// Text to show the user for [failure], in the chosen language.
///
/// The API answers in English only, so its message is never shown; its error
/// code is translated here.
String failureMessage(AppLocalizations l, Failure failure) {
  final known = switch (failure.code) {
    'NOT_REGISTERED' => l.errorNotRegistered,
    'INVALID_MOBILE' => l.invalidMobile,
    'OTP_INVALID' => l.errorOtpInvalid,
    'OTP_UNAVAILABLE' => l.errorOtpUnavailable,
    'TOO_MANY_REQUESTS' => l.errorTooMany,
    'FORBIDDEN' => l.errorForbidden,
    'NOT_FOUND' => l.errorNotFound,
    'CONFLICT' => l.errorConflict,
    'FILE_INVALID' => l.errorFileInvalid,
    'FILE_TOO_LARGE' => l.errorFileTooLarge,
    'REFER_CODE_INVALID' => l.errorReferCode,
    'PHONE_NOT_VERIFIED' => l.errorPhoneNotVerified,
    'UNAUTHORIZED' => l.errorSession,
    _ => null,
  };
  return known ??
      switch (failure) {
        NetworkFailure() => l.errorNetwork,
        CacheFailure() => l.errorStorage,
        UnauthorizedFailure() => l.errorSession,
        ValidationFailure() => l.errorInvalid,
        ServerFailure() => l.errorServer,
      };
}
