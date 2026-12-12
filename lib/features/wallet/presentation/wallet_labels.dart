import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

String withdrawalStatusLabel(AppLocalizations l10n, WithdrawalStatus? status) =>
    switch (status) {
      WithdrawalStatus.REQUESTED => l10n.withdrawalStatusRequested,
      WithdrawalStatus.PAID => l10n.withdrawalStatusPaid,
      WithdrawalStatus.REJECTED => l10n.withdrawalStatusRejected,
      WithdrawalStatus.CANCELLED => l10n.withdrawalStatusCancelled,
      _ => l10n.withdrawalStatusUnknown,
    };

StatusTone withdrawalStatusTone(WithdrawalStatus? status) => switch (status) {
  WithdrawalStatus.REQUESTED => StatusTone.attention,
  WithdrawalStatus.PAID => StatusTone.positive,
  WithdrawalStatus.REJECTED => StatusTone.critical,
  _ => StatusTone.neutral,
};

String walletEntryKindLabel(AppLocalizations l10n, WalletEntryKind? kind) =>
    switch (kind) {
      WalletEntryKind.CREDIT_RELEASE => l10n.walletEntryRelease,
      WalletEntryKind.WITHDRAWAL_HOLD => l10n.walletEntryHold,
      WalletEntryKind.WITHDRAWAL_RETURN => l10n.walletEntryReturn,
      _ => l10n.walletEntryUnknown,
    };
