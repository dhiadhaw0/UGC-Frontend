import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/booking/application/booking_actions_controller.dart';
import 'package:yougc/features/booking/application/invitations_provider.dart';
import 'package:yougc/features/booking/presentation/booking_detail_page.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/features/profile/domain/creative_role_label.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Invitations en attente de réponse du créateur.
class InvitationsPage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final invitations = ref.watch(pendingInvitationsProvider);
    final action = ref.watch(bookingActionsProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.invitationsTitle)),
      body: AsyncValueView<List<InvitationEntry>>(
        value: invitations,
        onRetry: () => ref.invalidate(pendingInvitationsProvider),
        errorMessage: (e) =>
            e is ApiFailure ? failureMessage(l10n, e) : l10n.errorUnexpected,
        isEmpty: (list) => list.isEmpty,
        empty: EmptyView(
          title: l10n.invitationsEmpty,
          message: l10n.invitationsEmptyHint,
          icon: Icons.mail_outline,
        ),
        data: (list) => ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AppBreakpoints.contentMax,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    FailureBanner(failure: action.failure),
                    for (final entry in list)
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                        child: _InvitationCard(
                          entry: entry,
                          busy: action.isSubmitting,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InvitationCard extends ConsumerWidget {
  const new({required this.entry, required this.busy});

  final InvitationEntry entry;
  final bool busy;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final booking = entry.booking;
    final member = entry.member;
    final role = creativeRoleLabel(
      l10n,
      member.role ?? CreativeRole.unknownDefaultOpenApi,
    );
    final place = (booking.shootLocation ?? '').trim();
    final lines = <String>[
      role,
      if (member.rate != null)
        formatMoney(member.rate!, currency: booking.currency, locale: locale),
      if (booking.shootDate != null)
        l10n.bookingShootOn(shortDate(context, booking.shootDate!)),
    ];
    final bookingId = booking.id;
    final memberId = member.id;

    Future<void> respond({required bool accept}) async {
      if (bookingId == null || memberId == null) return;
      final ok = await confirmInvitationAnswer(
        context,
        accept: accept,
        role: role,
      );
      if (!ok) return;
      final actions = ref.read(bookingActionsProvider.notifier);
      final done = accept
          ? await actions.accept(bookingId, memberId)
          : await actions.decline(bookingId, memberId);
      // Accepté, refusé ou refusé par le serveur (expirée…) : on relit.
      if (done || context.mounted) ref.invalidate(pendingInvitationsProvider);
    }

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadii.md),
        onTap: bookingId == null
            ? null
            : () => context.push(AppRoutes.creatorBooking(bookingId)),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                place.isEmpty ? l10n.bookingTitle : place,
                style: context.text.titleMedium,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(lines.join(' · '), style: context.text.bodyMedium),
              if (member.expiresAt != null)
                Text(
                  l10n.bookingAnswerBefore(
                    shortDate(context, member.expiresAt!.toLocal()),
                  ),
                  style: context.text.bodyMedium?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  Expanded(
                    child: AppButton(
                      label: l10n.invitationDecline,
                      variant: AppButtonVariant.secondary,
                      onPressed: busy
                          ? null
                          : () => unawaited(respond(accept: false)),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: AppButton(
                      label: l10n.invitationAccept,
                      onPressed: busy
                          ? null
                          : () => unawaited(respond(accept: true)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
