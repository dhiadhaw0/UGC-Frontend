import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

String deliveryStatusLabel(AppLocalizations l10n, DeliveryStatus status) =>
    switch (status) {
      DeliveryStatus.PENDING => l10n.deliveryStatusPending,
      DeliveryStatus.UPLOADED ||
      DeliveryStatus.UNDER_REVIEW => l10n.deliveryStatusUnderReview,
      DeliveryStatus.APPROVED => l10n.deliveryStatusApproved,
      DeliveryStatus.REVISION_REQUESTED => l10n.deliveryStatusRevision,
      DeliveryStatus.unknownDefaultOpenApi => l10n.deliveryStatusUnknown,
    };

StatusTone deliveryStatusTone(DeliveryStatus status) => switch (status) {
  DeliveryStatus.PENDING => StatusTone.neutral,
  DeliveryStatus.UPLOADED || DeliveryStatus.UNDER_REVIEW => StatusTone.accent,
  DeliveryStatus.APPROVED => StatusTone.positive,
  DeliveryStatus.REVISION_REQUESTED => StatusTone.attention,
  DeliveryStatus.unknownDefaultOpenApi => StatusTone.neutral,
};

String deliverableTypeLabel(AppLocalizations l10n, DeliverableType type) =>
    switch (type) {
      DeliverableType.DRAFT => l10n.deliverableDraft,
      DeliverableType.FINAL => l10n.deliverableFinal,
      DeliverableType.RAW => l10n.deliverableRaw,
      DeliverableType.unknownDefaultOpenApi => l10n.deliverableUnknown,
    };

/// La marque peut agir : la livraison attend sa décision.
bool deliveryAwaitsReview(DeliveryView d) =>
    d.status == DeliveryStatus.UNDER_REVIEW ||
    d.status == DeliveryStatus.UPLOADED;

/// Le créateur peut (re)déposer des fichiers.
bool deliveryIsOpen(DeliveryView d) =>
    d.status == DeliveryStatus.PENDING ||
    d.status == DeliveryStatus.REVISION_REQUESTED;
