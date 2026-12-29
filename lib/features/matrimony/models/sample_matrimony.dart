import '../../../l10n/app_localizations.dart';

/// TEMPORARY: sample counts and biodata for the Matrimony screen, in every
/// build, until the Matrimony API is connected. Delete this file then.
typedef BiodataStatus = ({String name, int age, String city, bool approved});

const sampleChildrenCount = 2;
const sampleShortlistCount = 4;

List<BiodataStatus> sampleBiodataStatus(AppLocalizations l) => [
  (
    name: l.sampleDaughterName,
    age: 26,
    city: l.sampleCitySurat,
    approved: true,
  ),
  (name: l.sampleSonName, age: 28, city: l.sampleCitySurat, approved: false),
];
