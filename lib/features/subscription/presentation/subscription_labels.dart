import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

String subscriptionStatusLabel(
  AppLocalizations l10n,
  SubscriptionStatus? status,
) => switch (status) {
  SubscriptionStatus.PENDING => l10n.subscriptionStatusPending,
  SubscriptionStatus.ACTIVE => l10n.subscriptionStatusActive,
  SubscriptionStatus.FAILED => l10n.subscriptionStatusFailed,
  SubscriptionStatus.EXPIRED => l10n.subscriptionStatusExpired,
  _ => l10n.subscriptionStatusUnknown,
};

StatusTone subscriptionStatusTone(SubscriptionStatus? status) =>
    switch (status) {
      SubscriptionStatus.PENDING => StatusTone.attention,
      SubscriptionStatus.ACTIVE => StatusTone.positive,
      SubscriptionStatus.FAILED => StatusTone.critical,
      _ => StatusTone.neutral,
    };
