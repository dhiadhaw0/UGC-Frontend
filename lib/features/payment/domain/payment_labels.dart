import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Libellés et tons des statuts d'un paiement : un seul endroit à corriger
/// quand le backend change. « En séquestre » et « Libéré » sont toujours
/// lisibles (jamais portés par la couleur seule).
String paymentStatusLabel(AppLocalizations l10n, PaymentStatus status) =>
    switch (status) {
      PaymentStatus.PENDING => l10n.paymentStatusPending,
      PaymentStatus.ESCROWED => l10n.paymentStatusEscrowed,
      PaymentStatus.PARTIALLY_RELEASED => l10n.paymentStatusPartiallyReleased,
      PaymentStatus.RELEASED => l10n.paymentStatusReleased,
      PaymentStatus.REFUNDED => l10n.paymentStatusRefunded,
      PaymentStatus.FAILED => l10n.paymentStatusFailed,
      PaymentStatus.unknownDefaultOpenApi => l10n.paymentStatusUnknown,
    };

StatusTone paymentStatusTone(PaymentStatus status) => switch (status) {
  PaymentStatus.PENDING => StatusTone.attention,
  PaymentStatus.ESCROWED => StatusTone.info,
  PaymentStatus.PARTIALLY_RELEASED => StatusTone.accent,
  PaymentStatus.RELEASED => StatusTone.positive,
  PaymentStatus.REFUNDED => StatusTone.neutral,
  PaymentStatus.FAILED => StatusTone.critical,
  PaymentStatus.unknownDefaultOpenApi => StatusTone.neutral,
};

/// Part d'un créateur : en séquestre, libérée ou remboursée.
String splitStatusLabel(AppLocalizations l10n, SplitStatus status) =>
    switch (status) {
      SplitStatus.PENDING => l10n.splitStatusPending,
      SplitStatus.RELEASED => l10n.splitStatusReleased,
      SplitStatus.REFUNDED => l10n.splitStatusRefunded,
      SplitStatus.unknownDefaultOpenApi => l10n.paymentStatusUnknown,
    };

StatusTone splitStatusTone(SplitStatus status) => switch (status) {
  SplitStatus.PENDING => StatusTone.info,
  SplitStatus.RELEASED => StatusTone.positive,
  SplitStatus.REFUNDED => StatusTone.neutral,
  SplitStatus.unknownDefaultOpenApi => StatusTone.neutral,
};

String refundStatusLabel(AppLocalizations l10n, RefundStatus status) =>
    switch (status) {
      RefundStatus.PENDING => l10n.refundStatusPending,
      RefundStatus.SUCCEEDED => l10n.refundStatusSucceeded,
      RefundStatus.FAILED => l10n.refundStatusFailed,
      RefundStatus.unknownDefaultOpenApi => l10n.paymentStatusUnknown,
    };

String payoutStatusLabel(
  AppLocalizations l10n,
  PayoutOnboardingStatus status,
) => switch (status) {
  PayoutOnboardingStatus.NOT_STARTED => l10n.payoutStatusNotStarted,
  PayoutOnboardingStatus.PENDING => l10n.payoutStatusPending,
  PayoutOnboardingStatus.COMPLETE => l10n.payoutStatusComplete,
  PayoutOnboardingStatus.RESTRICTED => l10n.payoutStatusRestricted,
  PayoutOnboardingStatus.unknownDefaultOpenApi => l10n.paymentStatusUnknown,
};

StatusTone payoutStatusTone(PayoutOnboardingStatus status) => switch (status) {
  PayoutOnboardingStatus.NOT_STARTED => StatusTone.neutral,
  PayoutOnboardingStatus.PENDING => StatusTone.attention,
  PayoutOnboardingStatus.COMPLETE => StatusTone.positive,
  PayoutOnboardingStatus.RESTRICTED => StatusTone.critical,
  PayoutOnboardingStatus.unknownDefaultOpenApi => StatusTone.neutral,
};
