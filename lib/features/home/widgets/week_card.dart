import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_raised_card.dart';
import '../models/sample_events.dart';

/// The days of the current week, today and event days marked, and the week's
/// events under them.
class WeekCard extends StatelessWidget {
  const WeekCard({super.key, required this.onSeeAll, required this.onEvent});

  final VoidCallback onSeeAll;
  final VoidCallback onEvent;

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
    final events = sampleWeekEvents(l);
    final eventDays = {for (final e in events) DateUtils.dateOnly(e.start)};

    Widget heading(String text) => Row(
      children: [
        Expanded(
          child: Text(
            text,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        TextButton(onPressed: onSeeAll, child: Text(l.viewAll)),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        heading(l.thisWeek),
        Row(
          children: [
            for (final day in days)
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    color: day == today ? colors.primary : null,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      // Long day names shrink to fit rather than wrap.
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Column(
                          children: [
                            Text(
                              DateFormat.E(locale).format(day),
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: day == today
                                    ? colors.onPrimary
                                    : colors.onSurfaceVariant,
                              ),
                            ),
                            Text(
                              DateFormat.d(locale).format(day),
                              style: theme.textTheme.titleSmall?.copyWith(
                                color: day == today ? colors.onPrimary : null,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      CircleAvatar(
                        radius: 2.5,
                        backgroundColor: eventDays.contains(day)
                            ? colors.tertiary
                            : colors.tertiary.withValues(alpha: 0),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 4),
        heading(l.eventsThisWeek),
        AppRaisedCard(
          child: Column(
            children: [
              for (final (index, event) in events.indexed) ...[
                if (index > 0)
                  const Divider(height: 1, indent: 16, endIndent: 16),
                _EventRow(event: event, warm: index.isOdd, onTap: onEvent),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _EventRow extends StatelessWidget {
  const _EventRow({
    required this.event,
    required this.warm,
    required this.onTap,
  });

  final HomeEvent event;

  /// Every other date is tinted differently.
  final bool warm;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final accent = warm ? colors.tertiary : colors.primary;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              width: 52,
              padding: const EdgeInsets.symmetric(vertical: 6),
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Text(
                    DateFormat.d(locale).format(event.start),
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: accent,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      DateFormat.E(locale).format(event.start),
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: accent,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    '${DateFormat.jm(locale).format(event.start)} · ${event.city}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: colors.primary.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                event.group,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: colors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
