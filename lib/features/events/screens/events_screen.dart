import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_empty_view.dart';
import '../../../shared/widgets/app_green_app_bar.dart';
import '../../../shared/widgets/app_raised_card.dart';
import '../../home/models/sample_events.dart';

/// The Events tab, with and without login: a month, then the events to come or
/// those that are over.
class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  DateTime _month = DateUtils.dateOnly(DateTime.now()).copyWith(day: 1);
  bool _previous = false;

  void _move(int months) =>
      setState(() => _month = DateTime(_month.year, _month.month + months));

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final today = DateUtils.dateOnly(DateTime.now());
    final events = sampleAllEvents(l);
    final listed =
        [
          for (final event in events)
            if (event.start.isBefore(today) == _previous) event,
        ]..sort(
          // The nearest first, in either direction.
          (a, b) => _previous
              ? b.start.compareTo(a.start)
              : a.start.compareTo(b.start),
        );

    return Scaffold(
      appBar: AppGreenAppBar(
        title: l.navEvents,
        actions: [
          IconButton(
            tooltip: l.screenEventsFilter,
            icon: const Icon(Icons.filter_alt_outlined),
            onPressed: () => context.push('/events/filter'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _Calendar(
            month: _month,
            eventDays: {for (final e in events) DateUtils.dateOnly(e.start)},
            onMove: _move,
          ),
          const SizedBox(height: 12),
          _Toggle(
            previous: _previous,
            onChanged: (previous) => setState(() => _previous = previous),
          ),
          const SizedBox(height: 8),
          if (listed.isEmpty)
            SizedBox(
              height: 200,
              child: AppEmptyView(
                message: l.noEvents,
                icon: Icons.event_busy_outlined,
              ),
            ),
          for (final event in listed) _EventCard(event: event),
        ],
      ),
    );
  }
}

/// One month, weeks starting on Monday.
class _Calendar extends StatelessWidget {
  const _Calendar({
    required this.month,
    required this.eventDays,
    required this.onMove,
  });

  final DateTime month;
  final Set<DateTime> eventDays;
  final ValueChanged<int> onMove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final material = MaterialLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final today = DateUtils.dateOnly(DateTime.now());
    final blank = month.weekday - DateTime.monday;
    final count = DateUtils.getDaysInMonth(month.year, month.month);

    Widget arrow(IconData icon, String tooltip, int months) => IconButton(
      tooltip: tooltip,
      icon: Icon(icon),
      onPressed: () => onMove(months),
    );

    Widget cell(int index) {
      final number = index - blank + 1;
      if (number < 1 || number > count) return const SizedBox(height: 36);
      final day = DateTime(month.year, month.month, number);
      final isToday = day == today;
      return Container(
        height: 36,
        margin: const EdgeInsets.symmetric(horizontal: 3, vertical: 1),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isToday ? colors.primary : null,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                material.formatDecimal(number),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: isToday ? colors.onPrimary : null,
                ),
              ),
            ),
            if (eventDays.contains(day))
              Container(
                width: 14,
                height: 3,
                decoration: BoxDecoration(
                  color: colors.tertiary,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
          ],
        ),
      );
    }

    return AppRaisedCard(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 4, 8, 8),
        child: Column(
          children: [
            Row(
              children: [
                arrow(Icons.chevron_left, material.previousMonthTooltip, -1),
                Expanded(
                  child: Text(
                    DateFormat.yMMMM(locale).format(month),
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                arrow(Icons.chevron_right, material.nextMonthTooltip, 1),
              ],
            ),
            Row(
              children: [
                // 1 January 2024 was a Monday.
                for (var i = 0; i < 7; i++)
                  Expanded(
                    child: Text(
                      DateFormat.E(locale).format(DateTime(2024, 1, 1 + i)),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            for (var start = 0; start < blank + count; start += 7)
              Row(
                children: [
                  for (var i = start; i < start + 7; i++)
                    Expanded(child: cell(i)),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _Toggle extends StatelessWidget {
  const _Toggle({required this.previous, required this.onChanged});

  final bool previous;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    Widget side(String label, bool value) => Expanded(
      child: Material(
        color: previous == value ? colors.primary : colors.surface,
        borderRadius: BorderRadius.circular(30),
        child: InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: () => onChanged(value),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: theme.textTheme.labelLarge?.copyWith(
                color: previous == value
                    ? colors.onPrimary
                    : colors.onSurfaceVariant,
              ),
            ),
          ),
        ),
      ),
    );

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(34),
      ),
      child: Row(
        children: [side(l.upcomingEvents, false), side(l.previousEvents, true)],
      ),
    );
  }
}

class _EventCard extends StatelessWidget {
  const _EventCard({required this.event});

  final HomeEvent event;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final time = DateFormat.jm(locale).format(event.start);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: AppRaisedCard(
        child: InkWell(
          onTap: () => context.push('/events/detail'),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Container(
                  width: 52,
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  decoration: BoxDecoration(
                    color: colors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      for (final text in [
                        DateFormat('dd', locale).format(event.start),
                        DateFormat.MMM(locale).format(event.start),
                      ])
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            text,
                            style: theme.textTheme.titleSmall?.copyWith(
                              color: colors.primary,
                              fontWeight: FontWeight.w700,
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
                      Text(event.title, style: theme.textTheme.titleSmall),
                      Text(
                        '${event.group} · $time · ${event.city}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
