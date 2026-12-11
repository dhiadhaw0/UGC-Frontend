import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/booking/data/booking_repository.dart';
import 'package:yougc/features/delivery/application/delivery_review_controller.dart';
import 'package:yougc/features/delivery/data/delivery_repository.dart';
import 'package:yougc/features/delivery/domain/delivery_labels.dart';
import 'package:yougc/features/delivery/presentation/delivery_file_tile.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Livraisons d'un booking, vues par la marque : une carte par créateur avec
/// ses fichiers et les actions « approuver » / « demander une révision ».
///
/// L'approbation libère la part du créateur **côté serveur** ; l'écran
/// l'annonce avant, mais n'affiche rien d'autre que ce que le serveur renvoie.
class DeliveriesPage extends ConsumerWidget {
  const new({required this.bookingId, super.key});

  final String bookingId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final deliveries = ref.watch(bookingDeliveriesProvider(bookingId));
    final booking = ref.watch(bookingByIdProvider(bookingId)).value;
    final names = <String?, String>{
      for (final m in booking?.members ?? const <BookingMemberView>[])
        m.creatorId: m.displayName ?? '',
    };

    return Scaffold(
      appBar: AppBar(title: Text(l10n.deliveryTitle)),
      body: AsyncValueView<List<DeliveryView>>(
        value: deliveries,
        onRetry: () => ref.invalidate(bookingDeliveriesProvider(bookingId)),
        errorMessage: (e) =>
            e is ApiFailure ? failureMessage(l10n, e) : l10n.errorUnexpected,
        isEmpty: (list) => list.isEmpty,
        empty: EmptyView(
          icon: Icons.inventory_2_outlined,
          message: l10n.deliveryNone,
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
                    for (final d in list)
                      _DeliveryCard(
                        bookingId: bookingId,
                        delivery: d,
                        creatorName: names[d.creatorId] ?? '',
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

class _DeliveryCard extends ConsumerWidget {
  const new({
    required this.bookingId,
    required this.delivery,
    required this.creatorName,
  });

  final String bookingId;
  final DeliveryView delivery;
  final String creatorName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final action = ref.watch(deliveryReviewProvider(bookingId));
    final status = delivery.status ?? DeliveryStatus.unknownDefaultOpenApi;
    final files = delivery.files ?? const <DeliveryFileView>[];
    final used = delivery.revisionCount ?? 0;
    final max = delivery.maxRevisions;
    final limitReached = max != null && used >= max;
    final comment = (delivery.reviewComment ?? '').trim();
    final id = delivery.id;
    // Jamais d'approbation sur un fichier non analysé : le serveur le refuse
    // (`FILE_NOT_SCANNED`), on évite le bouton inutile.
    final allClean = files.every((f) => f.scanStatus == FileScanStatus.CLEAN);
    final canReview = deliveryAwaitsReview(delivery) && id != null;

    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    creatorName.isEmpty ? l10n.deliveryTitle : creatorName,
                    style: context.text.titleMedium,
                  ),
                ),
                StatusBadge(
                  label: deliveryStatusLabel(l10n, status),
                  tone: deliveryStatusTone(status),
                ),
              ],
            ),
            if (delivery.submittedAt != null)
              Text(
                l10n.deliverySubmittedOn(
                  shortDate(context, delivery.submittedAt!.toLocal()),
                ),
                style: context.text.bodyMedium?.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
            if (max != null)
              Text(
                l10n.deliveryRevisionCount(used, max),
                style: context.text.bodyMedium,
              ),
            if (comment.isNotEmpty &&
                status == DeliveryStatus.REVISION_REQUESTED)
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.sm),
                child: Text(l10n.deliveryYourComment(comment)),
              ),
            if (files.isEmpty && status != DeliveryStatus.PENDING)
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.sm),
                child: Text(l10n.deliveryNoVisibleFile),
              ),
            if (status == DeliveryStatus.PENDING)
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.sm),
                child: Text(l10n.deliveryWaitingCreator),
              ),
            for (final f in files) DeliveryFileTile(file: f),
            if (canReview) ...[
              const SizedBox(height: AppSpacing.md),
              FailureBanner(failure: action.failure),
              if (!allClean)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: Text(l10n.deliveryScanPending),
                ),
              if (limitReached)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: Text(l10n.deliveryRevisionLimit),
                ),
              AppButton(
                label: l10n.deliveryApprove,
                icon: Icons.check_circle_outline,
                expand: true,
                isLoading: action.isSubmitting,
                onPressed: allClean
                    ? () => unawaited(_approve(context, ref, id))
                    : null,
              ),
              const SizedBox(height: AppSpacing.sm),
              AppButton(
                label: l10n.deliveryRequestRevision,
                variant: AppButtonVariant.secondary,
                expand: true,
                onPressed: action.isSubmitting || limitReached
                    ? null
                    : () => unawaited(_revise(context, ref, id)),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _approve(BuildContext context, WidgetRef ref, String id) async {
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.deliveryApproveTitle),
        content: Text(l10n.deliveryApproveBody(creatorName)),
        actions: [
          AppButton(
            label: l10n.commonCancel,
            variant: AppButtonVariant.text,
            onPressed: () => Navigator.of(dialogContext).pop(false),
          ),
          AppButton(
            label: l10n.deliveryApprove,
            onPressed: () => Navigator.of(dialogContext).pop(true),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(deliveryReviewProvider(bookingId).notifier).approve(id);
  }

  Future<void> _revise(BuildContext context, WidgetRef ref, String id) async {
    final comment = await showDialog<String>(
      context: context,
      builder: (_) => const RevisionCommentDialog(),
    );
    if (comment == null) return;
    await ref
        .read(deliveryReviewProvider(bookingId).notifier)
        .requestRevision(id, comment);
  }
}

class RevisionCommentDialog extends StatefulWidget {
  const new({super.key});

  @override
  State<RevisionCommentDialog> createState() => RevisionCommentDialogState();
}

class RevisionCommentDialogState extends State<RevisionCommentDialog> {
  final _comment = TextEditingController();
  bool _missing = false;

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  void _send() {
    final text = _comment.text.trim();
    if (text.isEmpty) {
      setState(() => _missing = true);
      return;
    }
    Navigator.of(context).pop(text);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.deliveryRevisionTitle),
      content: SingleChildScrollView(
        child: AppTextField(
          label: l10n.deliveryRevisionHint,
          controller: _comment,
          maxLines: 4,
          maxLength: 2000,
          errorText: _missing ? l10n.deliveryRevisionRequired : null,
        ),
      ),
      actions: [
        AppButton(
          label: l10n.commonCancel,
          variant: AppButtonVariant.text,
          onPressed: () => Navigator.of(context).pop(),
        ),
        AppButton(label: l10n.deliveryRevisionSend, onPressed: _send),
      ],
    );
  }
}
