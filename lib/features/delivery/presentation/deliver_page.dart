import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/storage/file_pick_service.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/delivery/application/deliver_controller.dart';
import 'package:yougc/features/delivery/data/delivery_repository.dart';
import 'package:yougc/features/delivery/domain/delivery_labels.dart';
import 'package:yougc/features/delivery/presentation/delivery_file_tile.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Livraison du créateur : choisir les fichiers, leur donner un type
/// (brouillon, final, brut), puis soumettre. Après une demande de révision,
/// on revient ici pour déposer une nouvelle version.
class DeliverPage extends ConsumerWidget {
  const new({required this.bookingId, super.key});

  final String bookingId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final deliveries = ref.watch(bookingDeliveriesProvider(bookingId));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.deliverTitle)),
      body: AsyncValueView<List<DeliveryView>>(
        value: deliveries,
        onRetry: () => ref.invalidate(bookingDeliveriesProvider(bookingId)),
        errorMessage: (e) =>
            e is ApiFailure ? failureMessage(l10n, e) : l10n.errorUnexpected,
        isEmpty: (list) => list.isEmpty,
        empty: EmptyView(
          icon: Icons.inventory_2_outlined,
          message: l10n.deliverNone,
        ),
        data: (list) => ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AppBreakpoints.contentMax,
                ),
                child: _Mine(bookingId: bookingId, delivery: list.first),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Mine extends ConsumerWidget {
  const new({required this.bookingId, required this.delivery});

  final String bookingId;
  final DeliveryView delivery;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final status = delivery.status ?? DeliveryStatus.unknownDefaultOpenApi;
    final comment = (delivery.reviewComment ?? '').trim();
    final files = delivery.files ?? const <DeliveryFileView>[];
    final open = deliveryIsOpen(delivery);
    final used = delivery.revisionCount ?? 0;
    final max = delivery.maxRevisions;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.deliverMyDelivery,
                style: context.text.titleLarge,
              ),
            ),
            StatusBadge(
              label: deliveryStatusLabel(l10n, status),
              tone: deliveryStatusTone(status),
            ),
          ],
        ),
        if (max != null)
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.xs),
            child: Text(l10n.deliveryRevisionCount(used, max)),
          ),
        const SizedBox(height: AppSpacing.md),
        if (status == DeliveryStatus.REVISION_REQUESTED && comment.isNotEmpty)
          Card(
            color: context.colors.tertiaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.deliverRevisionAsked,
                    style: context.text.titleSmall?.copyWith(
                      color: context.colors.onTertiaryContainer,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    comment,
                    style: context.text.bodyLarge?.copyWith(
                      color: context.colors.onTertiaryContainer,
                    ),
                  ),
                ],
              ),
            ),
          ),
        if (status == DeliveryStatus.UNDER_REVIEW ||
            status == DeliveryStatus.UPLOADED)
          _Note(l10n.deliverUnderReview),
        if (status == DeliveryStatus.APPROVED) _Note(l10n.deliverApproved),
        if (open)
          _Form(bookingId: bookingId)
        else
          for (final f in files) DeliveryFileTile(file: f),
      ],
    );
  }
}

class _Note extends StatelessWidget {
  const new(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: AppSpacing.md),
    child: Card(
      color: context.colors.secondaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Text(
          text,
          style: context.text.bodyMedium?.copyWith(
            color: context.colors.onSecondaryContainer,
          ),
        ),
      ),
    ),
  );
}

class _Form extends ConsumerWidget {
  const new({required this.bookingId});

  final String bookingId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(deliverControllerProvider(bookingId));
    final controller = ref.read(deliverControllerProvider(bookingId).notifier);
    final full = state.files.length >= maxDeliveryFiles;

    Future<void> pick() async {
      final sources = await ref
          .read(filePickServiceProvider)
          .pickDeliveryFiles();
      controller.add(sources);
    }

    Future<void> submit() async {
      final ok = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(l10n.deliverSubmitTitle),
          content: Text(l10n.deliverSubmitBody),
          actions: [
            AppButton(
              label: l10n.commonCancel,
              variant: AppButtonVariant.text,
              onPressed: () => Navigator.of(dialogContext).pop(false),
            ),
            AppButton(
              label: l10n.deliverSubmit,
              onPressed: () => Navigator.of(dialogContext).pop(true),
            ),
          ],
        ),
      );
      if (ok == true) await controller.submit();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.deliverTypesHelp, style: context.text.bodyMedium),
        const SizedBox(height: AppSpacing.md),
        for (final f in state.files)
          _FileRow(bookingId: bookingId, file: f, locked: state.submitting),
        if (state.files.isNotEmpty && !state.hasReviewable)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
            child: Text(
              l10n.deliverNeedsReviewable,
              style: context.text.bodyMedium?.copyWith(
                color: context.colors.error,
              ),
            ),
          ),
        if (full)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Text(l10n.deliverTooMany(maxDeliveryFiles)),
          ),
        FailureBanner(failure: state.failure),
        AppButton(
          label: l10n.deliverAddFiles,
          icon: Icons.add,
          variant: AppButtonVariant.secondary,
          expand: true,
          onPressed: full || state.submitting ? null : () => unawaited(pick()),
        ),
        const SizedBox(height: AppSpacing.sm),
        AppButton(
          label: l10n.deliverSubmit,
          icon: Icons.send_outlined,
          expand: true,
          isLoading: state.submitting,
          onPressed: state.canSubmit ? () => unawaited(submit()) : null,
        ),
        if (state.hasUploading)
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.sm),
            child: Text(l10n.deliverWaitUploads),
          ),
      ],
    );
  }
}

class _FileRow extends ConsumerWidget {
  const new({
    required this.bookingId,
    required this.file,
    required this.locked,
  });

  final String bookingId;
  final DeliverFile file;
  final bool locked;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final controller = ref.read(deliverControllerProvider(bookingId).notifier);
    final failed = file.status == DeliverFileStatus.failed;
    final uploading =
        file.status == DeliverFileStatus.uploading ||
        file.status == DeliverFileStatus.queued;

    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    file.source.name,
                    style: context.text.titleSmall,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                IconButton(
                  tooltip: l10n.deliverRemove,
                  icon: const Icon(Icons.close),
                  onPressed: locked ? null : () => controller.remove(file.id),
                ),
              ],
            ),
            Wrap(
              spacing: AppSpacing.sm,
              children: [
                for (final type in const [
                  DeliverableType.DRAFT,
                  DeliverableType.FINAL,
                  DeliverableType.RAW,
                ])
                  ChoiceChip(
                    label: Text(deliverableTypeLabel(l10n, type)),
                    selected: file.type == type,
                    onSelected: locked && file.type != type
                        ? null
                        : (_) {
                            if (!locked) controller.setType(file.id, type);
                          },
                  ),
              ],
            ),
            if (uploading)
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.sm),
                child: LinearProgressIndicator(value: file.progress),
              ),
            if (file.status == DeliverFileStatus.uploaded)
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.sm),
                child: Row(
                  children: [
                    Icon(
                      Icons.check_circle_outline,
                      color: context.colors.primary,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Text(l10n.deliverUploaded),
                  ],
                ),
              ),
            if (failed) ...[
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.sm),
                child: Text(
                  uploadErrorMessage(l10n, file.error ?? ''),
                  style: context.text.bodyMedium?.copyWith(
                    color: context.colors.error,
                  ),
                ),
              ),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: AppButton(
                  label: l10n.commonRetry,
                  variant: AppButtonVariant.text,
                  onPressed: locked ? null : () => controller.retry(file.id),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
