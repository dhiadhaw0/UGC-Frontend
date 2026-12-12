import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/confirm_dialog.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/booking/data/booking_repository.dart';
import 'package:yougc/features/marketplace/presentation/marketplace_widgets.dart';
import 'package:yougc/features/meetings/application/meetings_providers.dart';
import 'package:yougc/features/meetings/presentation/meeting_dialog.dart';
import 'package:yougc/features/project/presentation/project_board_page.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

String meetingResponseLabel(AppLocalizations l10n, MeetingResponse? r) =>
    switch (r) {
      MeetingResponse.ACCEPTED => l10n.meetingResponseAccepted,
      MeetingResponse.DECLINED => l10n.meetingResponseDeclined,
      _ => l10n.meetingResponseInvited,
    };

/// « 14 déc. 2026 à 09:30 · 45 min » dans le fuseau de l'appareil.
String meetingWhen(BuildContext context, MeetingView m) {
  final l10n = AppLocalizations.of(context);
  final locale = Localizations.localeOf(context).toString();
  final start = (m.startsAt ?? DateTime.now()).toLocal();
  return l10n.meetingWhen(
    DateFormat.yMMMd(locale).format(start),
    DateFormat.Hm(locale).format(start),
    m.durationMinutes ?? 0,
  );
}

/// Rendez-vous d'un projet : planifier, répondre, rejoindre la visio, annuler,
/// ajouter à son agenda.
class MeetingsPage extends ConsumerStatefulWidget {
  const new({required this.bookingId, super.key});

  final String bookingId;

  @override
  ConsumerState<MeetingsPage> createState() => _MeetingsPageState();
}

class _MeetingsPageState extends ConsumerState<MeetingsPage> {
  @override
  void initState() {
    super.initState();
    unawaited(
      Future.microtask(() {
        if (mounted) ref.read(meetingActionsProvider.notifier).reset();
      }),
    );
  }

  Future<void> _add() async {
    // L'équipe vient de la réservation : on attend qu'elle soit lue.
    final booking = await ref.read(
      bookingByIdProvider(widget.bookingId).future,
    );
    if (!mounted) return;
    final request = await showMeetingDialog(
      context,
      team: acceptedAssignees(booking),
    );
    if (request != null) {
      await ref
          .read(meetingActionsProvider.notifier)
          .create(widget.bookingId, request);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final provider = meetingsProvider(widget.bookingId);
    final state = ref.watch(meetingActionsProvider);
    // Garde la réservation (donc l'équipe invitable) chargée.
    ref.watch(bookingByIdProvider(widget.bookingId));
    return Scaffold(
      appBar: AppBar(title: Text(l10n.meetingsTitle)),
      body: AsyncValueView<List<MeetingView>>(
        value: ref.watch(provider),
        onRetry: () => ref.invalidate(provider),
        errorMessage: (e) => errorMessageOf(l10n, e),
        data: (list) {
          final now = DateTime.now().toUtc();
          bool isUpcoming(MeetingView m) =>
              m.status == MeetingStatus.SCHEDULED &&
              !(m.endsAt ?? now).isBefore(now);
          final upcoming = [
            for (final m in list)
              if (isUpcoming(m)) m,
          ];
          final past = [
            for (final m in list.reversed)
              if (!isUpcoming(m)) m,
          ];
          return ListView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            children: [
              FailureBanner(failure: state.failure),
              if (list.isEmpty) Text(l10n.meetingsEmpty),
              if (upcoming.isNotEmpty) MarketSectionTitle(l10n.meetingUpcoming),
              for (final m in upcoming)
                _MeetingCard(bookingId: widget.bookingId, meeting: m),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: AppButton(
                  label: l10n.meetingAdd,
                  icon: Icons.add,
                  variant: AppButtonVariant.text,
                  isLoading: state.isSubmitting,
                  onPressed: () => unawaited(_add()),
                ),
              ),
              if (past.isNotEmpty) MarketSectionTitle(l10n.meetingPast),
              for (final m in past)
                _MeetingCard(bookingId: widget.bookingId, meeting: m),
            ],
          );
        },
      ),
    );
  }
}

class _MeetingCard extends ConsumerWidget {
  const new({required this.bookingId, required this.meeting});

  final String bookingId;
  final MeetingView meeting;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final actions = ref.read(meetingActionsProvider.notifier);
    final id = meeting.id ?? '';
    final cancelled = meeting.status == MeetingStatus.CANCELLED;
    final mine = meeting.myResponse;
    final url = meeting.meetingUrl;

    Future<void> edit() async {
      final booking = ref.read(bookingByIdProvider(bookingId)).value;
      final request = await showMeetingDialog(
        context,
        team: acceptedAssignees(booking),
        existing: meeting,
      );
      if (request != null) await actions.update(bookingId, id, request);
    }

    Future<void> cancel() async {
      final ok = await showConfirmDialog(
        context,
        title: l10n.meetingCancelTitle,
        body: l10n.meetingCancelBody,
        confirmLabel: l10n.meetingCancel,
        destructive: true,
      );
      if (ok) await actions.cancel(bookingId, id);
    }

    Future<void> saveIcs() async {
      final saved = await actions.saveIcs(bookingId, id);
      if (saved && context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.meetingIcsSaved)));
      }
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    meeting.title ?? '',
                    style: context.text.titleMedium,
                  ),
                ),
                if (cancelled)
                  StatusBadge(
                    label: l10n.meetingCancelled,
                    tone: StatusTone.critical,
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(meetingWhen(context, meeting)),
            Text(
              l10n.meetingOrganizedBy(meeting.organizerName ?? ''),
              style: context.text.bodySmall,
            ),
            if ((meeting.description ?? '').isNotEmpty) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(meeting.description!),
            ],
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.xs,
              children: [
                for (final a
                    in meeting.attendees ?? const <MeetingAttendeeView>[])
                  Chip(
                    label: Text(
                      '${a.name ?? ''} · '
                      '${meetingResponseLabel(l10n, a.response)}',
                    ),
                  ),
              ],
            ),
            if (!cancelled &&
                (meeting.conflicts ?? const <String>[]).isNotEmpty) ...[
              const SizedBox(height: AppSpacing.sm),
              FailureBannerMessage(
                message: l10n.meetingConflicts(meeting.conflicts!.join(', ')),
              ),
            ],
            if (!cancelled && mine != null) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(
                l10n.meetingMyResponse(meetingResponseLabel(l10n, mine)),
                style: context.text.labelLarge,
              ),
            ],
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                if (!cancelled && url != null && url.startsWith('https://'))
                  AppButton(
                    label: l10n.meetingJoin,
                    icon: Icons.videocam_outlined,
                    onPressed: () => unawaited(
                      launchUrl(
                        Uri.parse(url),
                        mode: LaunchMode.externalApplication,
                      ),
                    ),
                  ),
                if (!cancelled && mine != null) ...[
                  if (mine != MeetingResponse.ACCEPTED)
                    AppButton(
                      label: l10n.meetingAccept,
                      icon: Icons.check,
                      variant: AppButtonVariant.secondary,
                      onPressed: () => unawaited(
                        actions.respond(bookingId, id, accept: true),
                      ),
                    ),
                  if (mine != MeetingResponse.DECLINED)
                    AppButton(
                      label: l10n.meetingDecline,
                      icon: Icons.close,
                      variant: AppButtonVariant.secondary,
                      onPressed: () => unawaited(
                        actions.respond(bookingId, id, accept: false),
                      ),
                    ),
                ],
                if (!cancelled)
                  AppButton(
                    label: l10n.meetingAddToCalendar,
                    icon: Icons.event_available_outlined,
                    variant: AppButtonVariant.text,
                    onPressed: () => unawaited(saveIcs()),
                  ),
                if (meeting.canManage ?? false) ...[
                  AppButton(
                    label: l10n.commonEdit,
                    icon: Icons.edit_outlined,
                    variant: AppButtonVariant.text,
                    onPressed: () => unawaited(edit()),
                  ),
                  AppButton(
                    label: l10n.meetingCancel,
                    icon: Icons.event_busy_outlined,
                    variant: AppButtonVariant.text,
                    onPressed: () => unawaited(cancel()),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
