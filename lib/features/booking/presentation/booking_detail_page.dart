import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/brand_widgets.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/auth/application/current_user.dart';
import 'package:yougc/features/booking/application/booking_actions_controller.dart';
import 'package:yougc/features/booking/data/booking_repository.dart';
import 'package:yougc/features/booking/domain/booking_labels.dart';
import 'package:yougc/features/booking/domain/booking_permissions.dart';
import 'package:yougc/features/chat/presentation/open_booking_chat.dart';
import 'package:yougc/features/delivery/presentation/delivery_summary_card.dart';
import 'package:yougc/features/gratuity/presentation/gratuity_section.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/features/payment/application/pay_controller.dart';
import 'package:yougc/features/payment/presentation/pay_card.dart';
import 'package:yougc/features/payment/presentation/payment_panel.dart';
import 'package:yougc/features/profile/application/profile_providers.dart';
import 'package:yougc/features/profile/domain/creative_role_label.dart';
import 'package:yougc/features/review/application/review_controllers.dart';
import 'package:yougc/features/review/application/review_providers.dart';
import 'package:yougc/features/review/presentation/dispute_section.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Détail d'une réservation, pour la marque et pour le créateur membre.
///
/// Les actions viennent de [BookingPermissions] (l'écran ne décide jamais seul
/// d'un bouton). Après chaque action on relit : le serveur reste juge.
class BookingDetailPage extends ConsumerWidget {
  const new({required this.bookingId, super.key});

  final String bookingId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final booking = ref.watch(bookingByIdProvider(bookingId));
    final role = ref.watch(currentRoleProvider) ?? AppRole.brand;
    // Le créateur se reconnaît dans l'équipe par l'id de son profil.
    final myCreatorId = role == AppRole.creator
        ? ref.watch(ownCreatorProfileProvider).value?.id
        : null;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.bookingTitle)),
      body: AsyncValueView<BookingView>(
        value: booking,
        onRetry: () => ref.invalidate(bookingByIdProvider(bookingId)),
        errorMessage: (e) =>
            e is ApiFailure ? failureMessage(l10n, e) : l10n.errorUnexpected,
        data: (view) =>
            _Detail(booking: view, role: role, myCreatorId: myCreatorId),
      ),
    );
  }
}

/// Étapes normales d'une réservation, dans l'ordre. Une réservation annulée ou
/// en litige est hors parcours : pas de barre.
const List<BookingStatus> _progressSteps = [
  BookingStatus.PENDING,
  BookingStatus.CONFIRMED,
  BookingStatus.IN_PROGRESS,
  BookingStatus.DELIVERED,
  BookingStatus.COMPLETED,
];

int? _progressStep(BookingStatus status) {
  final index = _progressSteps.indexOf(status);
  return index < 0 ? null : index;
}

class _Detail extends ConsumerWidget {
  const new({
    required this.booking,
    required this.role,
    required this.myCreatorId,
  });

  final BookingView booking;
  final AppRole role;
  final String? myCreatorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final id = booking.id ?? '';
    final status = booking.status ?? BookingStatus.unknownDefaultOpenApi;
    final members = booking.members ?? const <BookingMemberView>[];
    final permissions = BookingPermissions.of(
      role: role,
      booking: booking,
      myCreatorId: myCreatorId,
    );
    final action = ref.watch(bookingActionsProvider);
    final place = (booking.shootLocation ?? '').trim();

    String money(num value) =>
        formatMoney(value, currency: booking.currency, locale: locale);

    return ListView(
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
                Row(
                  children: [
                    Expanded(
                      child: Semantics(
                        header: true,
                        child: Text(
                          bookingDisplayTitle(l10n, booking.title, place),
                          style: context.text.headlineSmall,
                        ),
                      ),
                    ),
                    StatusBadge(
                      label: bookingStatusLabel(l10n, status),
                      tone: bookingStatusTone(status),
                    ),
                  ],
                ),
                if (booking.shootDate != null) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    l10n.bookingShootOn(shortDate(context, booking.shootDate!)),
                    style: context.text.bodyLarge,
                  ),
                ],
                if (_progressStep(status) case final step?) ...[
                  const SizedBox(height: AppSpacing.md),
                  StepProgress(
                    total: _progressSteps.length,
                    current: step,
                    semanticLabel: bookingStatusLabel(l10n, status),
                  ),
                ],
                const SizedBox(height: AppSpacing.lg),
                _StatusNote(
                  status: status,
                  permissions: permissions,
                  role: role,
                ),
                FailureBanner(failure: action.failure),
                if (permissions.pendingInvitation != null)
                  _InvitationCard(
                    bookingId: id,
                    member: permissions.pendingInvitation!,
                    currency: booking.currency,
                  ),
                if (booking.totalCost != null) ...[
                  const SizedBox(height: AppSpacing.lg),
                  Text(l10n.bookingTotal, style: context.text.labelLarge),
                  Text(
                    money(booking.totalCost!),
                    style: context.text.headlineMedium,
                  ),
                  if (booking.platformFee != null)
                    Text(
                      l10n.bookingPlatformFee(money(booking.platformFee!)),
                      style: context.text.bodyMedium?.copyWith(
                        color: context.colors.onSurfaceVariant,
                      ),
                    ),
                ],
                const SizedBox(height: AppSpacing.xl),
                Text(l10n.bookingTeam, style: context.text.titleMedium),
                const SizedBox(height: AppSpacing.sm),
                for (final m in members)
                  _MemberTile(
                    member: m,
                    currency: booking.currency,
                    isMe: myCreatorId != null && m.creatorId == myCreatorId,
                  ),
                if (permissions.canPay) ...[
                  const SizedBox(height: AppSpacing.lg),
                  PayCard(
                    target: (kind: PayKind.booking, id: id),
                    total: booking.totalCost,
                    fee: booking.platformFee,
                    currency: booking.currency,
                  ),
                ],
                // Le créateur n'appelle pas `/payment` tant que rien n'est payé.
                if (role != AppRole.creator || status != BookingStatus.PENDING)
                  PaymentPanel(
                    bookingId: id,
                    role: role,
                    members: members,
                    currency: booking.currency,
                  ),
                DeliverySummaryCard(
                  bookingId: id,
                  role: role,
                  permissions: permissions,
                ),
                if (permissions.canOpenProject) ...[
                  const SizedBox(height: AppSpacing.lg),
                  AppButton(
                    label: l10n.projectOpenAction,
                    icon: Icons.checklist_rtl,
                    variant: AppButtonVariant.secondary,
                    expand: true,
                    onPressed: () => context.push(
                      role == AppRole.brand
                          ? AppRoutes.brandBookingProject(id)
                          : AppRoutes.creatorBookingProject(id),
                    ),
                  ),
                ],
                if (permissions.canOpenProject) ...[
                  const SizedBox(height: AppSpacing.sm),
                  AppButton(
                    label: l10n.contractsOpen,
                    icon: Icons.gavel_outlined,
                    variant: AppButtonVariant.secondary,
                    expand: true,
                    onPressed: () => context.push(
                      role == AppRole.brand
                          ? AppRoutes.brandContracts(id)
                          : AppRoutes.creatorContracts(id),
                    ),
                  ),
                ],
                if (permissions.canReview) ...[
                  const SizedBox(height: AppSpacing.lg),
                  AppButton(
                    label: l10n.reviewOpenAction,
                    icon: Icons.star_outline,
                    expand: true,
                    onPressed: () => context.push(
                      role == AppRole.brand
                          ? AppRoutes.brandBookingReview(id)
                          : AppRoutes.creatorBookingReview(id),
                    ),
                  ),
                ],
                if (permissions.showGratuities) ...[
                  const SizedBox(height: AppSpacing.lg),
                  GratuitySection(
                    bookingId: id,
                    canTip: permissions.canTip,
                    brand: role == AppRole.brand,
                  ),
                ],
                if (permissions.canOpenChat) ...[
                  const SizedBox(height: AppSpacing.lg),
                  AppButton(
                    label: l10n.bookingOpenChat,
                    icon: Icons.chat_bubble_outline,
                    expand: true,
                    onPressed: () =>
                        unawaited(openBookingChat(context, ref, id)),
                  ),
                ],
                if (permissions.canDispute) ...[
                  const SizedBox(height: AppSpacing.sm),
                  AppButton(
                    label: l10n.supportMediationTitle,
                    icon: Icons.handshake_outlined,
                    variant: AppButtonVariant.secondary,
                    expand: true,
                    onPressed: () => unawaited(
                      context.push(
                        AppRoutes.supportNewFor(
                          category: 'MEDIATION',
                          bookingId: id,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      top: AppSpacing.xs,
                    ),
                    child: Text(
                      l10n.supportMediationHint,
                      style: context.text.bodySmall,
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.sm),
                DisputeSection(
                  provider: openDisputeProvider(id),
                  history: bookingDisputesProvider(id),
                  canOpen: permissions.canDispute,
                ),
                if (permissions.canCancel) ...[
                  const SizedBox(height: AppSpacing.sm),
                  AppButton(
                    label: l10n.bookingCancel,
                    variant: AppButtonVariant.destructive,
                    expand: true,
                    isLoading: action.isSubmitting,
                    onPressed: () =>
                        unawaited(_confirmCancel(context, ref, id)),
                  ),
                ],
                const SizedBox(height: AppSpacing.xl),
                _History(bookingId: id),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _confirmCancel(
    BuildContext context,
    WidgetRef ref,
    String bookingId,
  ) async {
    final reason = await showDialog<String>(
      context: context,
      builder: (_) => const _CancelDialog(),
    );
    if (reason == null) return;
    await ref
        .read(bookingActionsProvider.notifier)
        .cancel(bookingId, reason: reason.isEmpty ? null : reason);
  }
}

/// Phrase d'état propre au statut et au rôle.
class _StatusNote extends StatelessWidget {
  const new({
    required this.status,
    required this.permissions,
    required this.role,
  });

  final BookingStatus status;
  final BookingPermissions permissions;
  final AppRole role;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = switch (status) {
      BookingStatus.PENDING when role == AppRole.creator =>
        permissions.pendingInvitation == null
            ? l10n.bookingNotePendingCreator
            : null,
      BookingStatus.PENDING when permissions.allAccepted =>
        l10n.bookingNoteAllAccepted,
      BookingStatus.PENDING when permissions.waitingForCreators =>
        l10n.bookingNoteWaiting,
      BookingStatus.PENDING => l10n.bookingNotePendingBrand,
      BookingStatus.CONFIRMED => l10n.bookingNoteConfirmed,
      BookingStatus.CANCELLED => l10n.bookingNoteCancelled,
      BookingStatus.DISPUTED => l10n.bookingNoteDisputed,
      _ => null,
    };
    if (text == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Card(
        color: context.colors.secondaryContainer,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Row(
            children: [
              Icon(
                Icons.info_outline,
                color: context.colors.onSecondaryContainer,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  text,
                  style: context.text.bodyMedium?.copyWith(
                    color: context.colors.onSecondaryContainer,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MemberTile extends StatelessWidget {
  const new({required this.member, required this.currency, required this.isMe});

  final BookingMemberView member;
  final String? currency;
  final bool isMe;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final status =
        member.inviteStatus ?? MemberInviteStatus.unknownDefaultOpenApi;
    final replaced = member.replacedByMemberId != null;
    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: ListTile(
        title: Text(
          isMe
              ? l10n.bookingMemberYou(member.displayName ?? '')
              : (member.displayName ?? ''),
        ),
        subtitle: Text(
          [
            creativeRoleLabel(
              l10n,
              member.role ?? CreativeRole.unknownDefaultOpenApi,
            ),
            // Un créateur ne voit que son propre tarif (`rate` vaut `null` sinon).
            if (member.rate != null)
              formatMoney(member.rate!, currency: currency, locale: locale),
            if (replaced) l10n.bookingMemberReplaced,
            if (member.expiresAt != null &&
                status == MemberInviteStatus.INVITED)
              l10n.bookingAnswerBefore(
                shortDate(context, member.expiresAt!.toLocal()),
              ),
          ].join(' · '),
        ),
        trailing: StatusBadge(
          label: inviteStatusLabel(l10n, status),
          tone: inviteStatusTone(status),
        ),
      ),
    );
  }
}

/// Invitation reçue par le créateur : accepter ou refuser, avec confirmation
/// (c'est un engagement).
class _InvitationCard extends ConsumerWidget {
  const new({
    required this.bookingId,
    required this.member,
    required this.currency,
  });

  final String bookingId;
  final BookingMemberView member;
  final String? currency;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final action = ref.watch(bookingActionsProvider);
    final memberId = member.id;
    final role = creativeRoleLabel(
      l10n,
      member.role ?? CreativeRole.unknownDefaultOpenApi,
    );
    final rate = member.rate == null
        ? null
        : formatMoney(member.rate!, currency: currency, locale: locale);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.invitationReceived, style: context.text.titleMedium),
            const SizedBox(height: AppSpacing.xs),
            Text([role, ?rate].join(' · '), style: context.text.bodyLarge),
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
                    onPressed: action.isSubmitting || memberId == null
                        ? null
                        : () => unawaited(
                            _respond(context, ref, memberId, accept: false),
                          ),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: AppButton(
                    label: l10n.invitationAccept,
                    isLoading: action.isSubmitting,
                    onPressed: memberId == null
                        ? null
                        : () => unawaited(
                            _respond(context, ref, memberId, accept: true),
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

  Future<void> _respond(
    BuildContext context,
    WidgetRef ref,
    String memberId, {
    required bool accept,
  }) async {
    final confirmed = await confirmInvitationAnswer(
      context,
      accept: accept,
      role: creativeRoleLabel(
        AppLocalizations.of(context),
        member.role ?? CreativeRole.unknownDefaultOpenApi,
      ),
    );
    if (!confirmed) return;
    final actions = ref.read(bookingActionsProvider.notifier);
    if (accept) {
      await actions.accept(bookingId, memberId);
    } else {
      await actions.decline(bookingId, memberId);
    }
  }
}

/// Confirmation avant d'accepter ou de refuser une invitation.
Future<bool> confirmInvitationAnswer(
  BuildContext context, {
  required bool accept,
  required String role,
}) async {
  final l10n = AppLocalizations.of(context);
  final ok = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(
        accept ? l10n.invitationAcceptTitle : l10n.invitationDeclineTitle,
      ),
      content: Text(
        accept
            ? l10n.invitationAcceptBody(role)
            : l10n.invitationDeclineBody(role),
      ),
      actions: [
        AppButton(
          label: l10n.commonCancel,
          variant: AppButtonVariant.text,
          onPressed: () => Navigator.of(dialogContext).pop(false),
        ),
        AppButton(
          label: accept ? l10n.invitationAccept : l10n.invitationDecline,
          variant: accept
              ? AppButtonVariant.primary
              : AppButtonVariant.destructive,
          onPressed: () => Navigator.of(dialogContext).pop(true),
        ),
      ],
    ),
  );
  return ok ?? false;
}

class _CancelDialog extends StatefulWidget {
  const new();

  @override
  State<_CancelDialog> createState() => _CancelDialogState();
}

class _CancelDialogState extends State<_CancelDialog> {
  final _reason = TextEditingController();

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.bookingCancelTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.bookingCancelBody),
            const SizedBox(height: AppSpacing.lg),
            AppTextField(
              label: l10n.bookingCancelReason,
              controller: _reason,
              maxLines: 3,
              maxLength: 1000,
            ),
          ],
        ),
      ),
      actions: [
        AppButton(
          label: l10n.bookingCancelKeep,
          variant: AppButtonVariant.text,
          onPressed: () => Navigator.of(context).pop(),
        ),
        AppButton(
          label: l10n.bookingCancelConfirm,
          variant: AppButtonVariant.destructive,
          onPressed: () => Navigator.of(context).pop(_reason.text.trim()),
        ),
      ],
    );
  }
}

/// Historique des changements de statut (replié par défaut).
class _History extends ConsumerWidget {
  const new({required this.bookingId});

  final String bookingId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final history = ref.watch(bookingHistoryProvider(bookingId));

    return ExpansionTile(
      title: Text(l10n.bookingHistory),
      children: [
        history.when(
          loading: () => const Padding(
            padding: EdgeInsets.all(AppSpacing.lg),
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (error, _) => ErrorView(
            message: error is ApiFailure
                ? failureMessage(l10n, error)
                : l10n.errorUnexpected,
            onRetry: () => ref.invalidate(bookingHistoryProvider(bookingId)),
          ),
          data: (entries) => entries.isEmpty
              ? Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Text(l10n.bookingHistoryEmpty),
                )
              : Column(
                  children: [
                    for (final e in entries)
                      ListTile(
                        dense: true,
                        title: Text(
                          e.fromStatus == null
                              ? bookingStatusLabel(
                                  l10n,
                                  e.toStatus ??
                                      BookingStatus.unknownDefaultOpenApi,
                                )
                              : l10n.bookingHistoryChange(
                                  bookingStatusLabel(l10n, e.fromStatus!),
                                  bookingStatusLabel(
                                    l10n,
                                    e.toStatus ??
                                        BookingStatus.unknownDefaultOpenApi,
                                  ),
                                ),
                        ),
                        subtitle: Text(
                          [
                            if (e.changedAt != null)
                              shortDate(context, e.changedAt!.toLocal()),
                            if ((e.reason ?? '').trim().isNotEmpty) e.reason!,
                          ].join(' · '),
                        ),
                      ),
                  ],
                ),
        ),
      ],
    );
  }
}
