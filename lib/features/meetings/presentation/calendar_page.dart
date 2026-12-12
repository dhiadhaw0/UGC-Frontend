import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/auth/application/current_user.dart';
import 'package:yougc/features/meetings/application/meetings_providers.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

IconData calendarIcon(CalendarItemKind? kind) => switch (kind) {
  CalendarItemKind.MEETING => Icons.videocam_outlined,
  CalendarItemKind.MILESTONE => Icons.flag_outlined,
  CalendarItemKind.TASK => Icons.check_circle_outline,
  CalendarItemKind.SHOOT => Icons.photo_camera_outlined,
  _ => Icons.event_outlined,
};

String calendarKindLabel(AppLocalizations l10n, CalendarItemKind? kind) =>
    switch (kind) {
      CalendarItemKind.MEETING => l10n.calendarKindMeeting,
      CalendarItemKind.MILESTONE => l10n.calendarKindMilestone,
      CalendarItemKind.TASK => l10n.calendarKindTask,
      CalendarItemKind.SHOOT => l10n.calendarKindShoot,
      _ => '',
    };

/// Calendrier : un projet ([bookingId] renseigné, partagé par tous ses
/// participants) ou « Mon agenda » (tous les projets), mois par mois.
class CalendarPage extends ConsumerStatefulWidget {
  const new({this.bookingId, super.key});

  final String? bookingId;

  @override
  ConsumerState<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends ConsumerState<CalendarPage> {
  // Jour de référence (local) ; la fenêtre est son mois ou sa semaine (du lundi).
  DateTime _anchor = DateTime(
    DateTime.now().year,
    DateTime.now().month,
    DateTime.now().day,
  );
  bool _week = false;

  DateTime get _from => _week
      ? DateTime(
          _anchor.year,
          _anchor.month,
          _anchor.day - (_anchor.weekday - 1),
        )
      : DateTime(_anchor.year, _anchor.month);

  DateTime get _to => _week
      ? DateTime(_from.year, _from.month, _from.day + 7)
      : DateTime(_anchor.year, _anchor.month + 1);

  void _shift(int steps) => setState(
    () => _anchor = _week
        ? DateTime(_anchor.year, _anchor.month, _anchor.day + 7 * steps)
        : DateTime(_anchor.year, _anchor.month + steps),
  );

  void _open(CalendarItemView item) {
    final isBrand = ref.read(currentRoleProvider) == AppRole.brand;
    final booking = item.bookingId;
    final id = item.id;
    if (booking == null) return;
    final target = switch (item.kind) {
      CalendarItemKind.MEETING =>
        isBrand
            ? AppRoutes.brandMeetings(booking)
            : AppRoutes.creatorMeetings(booking),
      CalendarItemKind.MILESTONE when id != null =>
        isBrand
            ? AppRoutes.brandMilestone(booking, id)
            : AppRoutes.creatorMilestone(booking, id),
      CalendarItemKind.SHOOT =>
        isBrand
            ? AppRoutes.brandBooking(booking)
            : AppRoutes.creatorBooking(booking),
      _ =>
        isBrand
            ? AppRoutes.brandBookingProject(booking)
            : AppRoutes.creatorBookingProject(booking),
    };
    unawaited(context.push(target));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final window = (bookingId: widget.bookingId, from: _from, to: _to);
    final title = _week
        ? l10n.calendarWeekRange(
            DateFormat.MMMd(locale).format(_from),
            DateFormat.MMMd(locale)
                .format(DateTime(_to.year, _to.month, _to.day - 1)),
          )
        : DateFormat.yMMMM(locale).format(_anchor);
    final provider = calendarProvider(window);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.bookingId == null ? l10n.agendaTitle : l10n.calendarTitle,
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.sm),
            child: SegmentedButton<bool>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment(
                  value: false,
                  label: Text(l10n.calendarViewMonth),
                ),
                ButtonSegment(value: true, label: Text(l10n.calendarViewWeek)),
              ],
              selected: {_week},
              onSelectionChanged: (s) => setState(() => _week = s.first),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
            child: Row(
              children: [
                IconButton(
                  tooltip: _week
                      ? l10n.calendarPreviousWeek
                      : l10n.calendarPrevious,
                  icon: const Icon(Icons.chevron_left),
                  onPressed: () => _shift(-1),
                ),
                Expanded(
                  child: Semantics(
                    liveRegion: true,
                    child: Text(
                      title,
                      textAlign: TextAlign.center,
                      style: context.text.titleMedium,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: _week ? l10n.calendarNextWeek : l10n.calendarNext,
                  icon: const Icon(Icons.chevron_right),
                  onPressed: () => _shift(1),
                ),
              ],
            ),
          ),
          Expanded(
            child: AsyncValueView<List<CalendarItemView>>(
              value: ref.watch(provider),
              onRetry: () => ref.invalidate(provider),
              errorMessage: (e) => errorMessageOf(l10n, e),
              isEmpty: (items) => items.isEmpty,
              empty: EmptyView(
                message: _week ? l10n.calendarEmptyWeek : l10n.calendarEmpty,
                icon: Icons.event_outlined,
              ),
              data: (items) => _Agenda(
                items: items,
                // En semaine, les sept jours sont listés, même vides.
                allDays: _week
                    ? [
                        for (var i = 0; i < 7; i++)
                          DateTime(_from.year, _from.month, _from.day + i),
                      ]
                    : null,
                showBooking: widget.bookingId == null,
                onOpen: _open,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Agenda extends StatelessWidget {
  const new({
    required this.items,
    required this.showBooking,
    required this.onOpen,
    this.allDays,
  });

  final List<CalendarItemView> items;
  final List<DateTime>? allDays;
  final bool showBooking;
  final void Function(CalendarItemView item) onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    // Regroupement par jour (dans le fuseau de l'appareil pour un rendez-vous).
    final days = <DateTime, List<CalendarItemView>>{};
    for (final i in items) {
      final start = i.startsAt?.toLocal();
      final d = start ?? i.date;
      if (d == null) continue;
      days.putIfAbsent(DateTime(d.year, d.month, d.day), () => []).add(i);
    }
    final ordered = allDays ?? (days.keys.toList()..sort());
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        for (final day in ordered) ...[
          Semantics(
            header: true,
            child: Padding(
              padding: const EdgeInsets.only(top: AppSpacing.md),
              child: Text(
                l10n.calendarDayHeader(DateFormat.yMMMEd(locale).format(day)),
                style: context.text.titleSmall,
              ),
            ),
          ),
          if (days[day] == null)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
              child: Text(l10n.calendarDayFree, style: context.text.bodySmall),
            ),
          for (final i in days[day] ?? const <CalendarItemView>[])
            Card(
              child: ListTile(
                leading: Icon(calendarIcon(i.kind)),
                title: Text(i.title ?? calendarKindLabel(l10n, i.kind)),
                subtitle: Text(
                  [
                    calendarKindLabel(l10n, i.kind),
                    if (i.startsAt != null)
                      l10n.calendarItemTime(
                        DateFormat.Hm(locale).format(i.startsAt!.toLocal()),
                        i.durationMinutes ?? 0,
                      )
                    else
                      l10n.calendarAllDay,
                    if (showBooking && (i.bookingTitle ?? '').isNotEmpty)
                      i.bookingTitle!,
                  ].join(' · '),
                ),
                onTap: () => onOpen(i),
              ),
            ),
        ],
      ],
    );
  }
}
