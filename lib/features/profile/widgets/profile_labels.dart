import '../../../l10n/app_localizations.dart';

/// Translations of the fixed codes the API uses in a profile.
const genders = ['male', 'female', 'other'];

String genderLabel(AppLocalizations l, String code) => switch (code) {
  'male' => l.genderMale,
  'female' => l.genderFemale,
  _ => l.genderOther,
};

String? groupLabel(AppLocalizations l, String? code) => switch (code) {
  'women' => l.groupWomen,
  'youth' => l.groupYouth,
  'elder' => l.groupElder,
  _ => null,
};
