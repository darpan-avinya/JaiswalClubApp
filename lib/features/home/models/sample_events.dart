import '../../../l10n/app_localizations.dart';

/// TEMPORARY: the events of this week shown on both Home screens, in every
/// build, until the Events API is connected (asked for by Darpan, 29-12-2026).
/// Delete this file then.
typedef HomeEvent = ({DateTime start, String title, String city, String group});

List<HomeEvent> sampleWeekEvents(AppLocalizations l) {
  final today = DateTime.now();
  // Days are counted from this week's Monday, so they are always "this week".
  DateTime at(int weekday, int hour) => DateTime(
    today.year,
    today.month,
    today.day - today.weekday + weekday,
    hour,
  );
  return [
    (
      start: at(DateTime.thursday, 17),
      title: l.sampleEventCareer,
      city: l.sampleCitySurat,
      group: l.sampleGroupYouth,
    ),
    (
      start: at(DateTime.saturday, 11),
      title: l.sampleEventWedding,
      city: l.sampleCityAhmedabad,
      group: l.sampleGroupCommittee,
    ),
    (
      start: at(DateTime.sunday, 16),
      title: l.sampleEventWomen,
      city: l.sampleCityVadodara,
      group: l.sampleGroupWomen,
    ),
  ];
}

/// TEMPORARY, as above: this week's events and two that are over, for the
/// Events screen.
List<HomeEvent> sampleAllEvents(AppLocalizations l) {
  final week = sampleWeekEvents(l);
  return [
    for (final (index, event) in week.take(2).indexed)
      (
        start: event.start.subtract(Duration(days: 14 + index * 7)),
        title: event.title,
        city: event.city,
        group: event.group,
      ),
    ...week,
  ];
}
