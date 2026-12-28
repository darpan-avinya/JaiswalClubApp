import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';

/// The days of the current week, today marked, with a link to the schedule.
class WeekCard extends StatelessWidget {
  const WeekCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final today = DateUtils.dateOnly(DateTime.now());
    // Weeks start on Monday. DateTime() keeps whole days across clock changes.
    final days = [
      for (var i = 0; i < 7; i++)
        DateTime(today.year, today.month, today.day - today.weekday + 1 + i),
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
        child: Column(
          children: [
            Row(
              children: [
                const SizedBox(width: 4),
                Expanded(
                  child: Text(l.thisWeek, style: theme.textTheme.titleMedium),
                ),
                TextButton(
                  onPressed: () => context.push('/my-events/week'),
                  child: Text(l.seeSchedule),
                ),
              ],
            ),
            Row(
              children: [
                for (final day in days)
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 2),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: day == today ? colors.primary : null,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      // Long day names shrink to fit rather than wrap.
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Column(
                          children: [
                            for (final text in [
                              DateFormat.E(locale).format(day),
                              DateFormat.d(locale).format(day),
                            ])
                              Text(
                                text,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: day == today ? colors.onPrimary : null,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
