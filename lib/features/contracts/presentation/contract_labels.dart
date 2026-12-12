import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

String contractStatusLabel(AppLocalizations l10n, ContractStatus s) =>
    switch (s) {
      ContractStatus.DRAFT => l10n.contractStatusDraft,
      ContractStatus.PROPOSED => l10n.contractStatusProposed,
      ContractStatus.SIGNED => l10n.contractStatusSigned,
      ContractStatus.DECLINED => l10n.contractStatusDeclined,
      ContractStatus.WITHDRAWN => l10n.contractStatusWithdrawn,
      ContractStatus.unknownDefaultOpenApi => l10n.contractStatusDraft,
    };

StatusTone contractStatusTone(ContractStatus s) => switch (s) {
  ContractStatus.DRAFT => StatusTone.neutral,
  ContractStatus.PROPOSED => StatusTone.attention,
  ContractStatus.SIGNED => StatusTone.positive,
  ContractStatus.DECLINED => StatusTone.critical,
  ContractStatus.WITHDRAWN => StatusTone.neutral,
  ContractStatus.unknownDefaultOpenApi => StatusTone.neutral,
};

/// Les supports proposés (le contrat, sans la valeur de repli).
final List<UsageScope> selectableUsageScopes = [
  for (final s in UsageScope.values)
    if (s != UsageScope.unknownDefaultOpenApi) s,
];

String usageScopeLabel(AppLocalizations l10n, UsageScope s) => switch (s) {
  UsageScope.SOCIAL => l10n.contractScopeSocial,
  UsageScope.WEBSITE => l10n.contractScopeWebsite,
  UsageScope.PAID_ADS => l10n.contractScopePaidAds,
  UsageScope.PRINT => l10n.contractScopePrint,
  UsageScope.TV => l10n.contractScopeTv,
  UsageScope.EMAIL => l10n.contractScopeEmail,
  UsageScope.IN_STORE => l10n.contractScopeInStore,
  UsageScope.unknownDefaultOpenApi => l10n.contractScopeWebsite,
};
