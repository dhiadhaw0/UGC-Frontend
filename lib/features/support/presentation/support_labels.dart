import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

String supportCategoryLabel(AppLocalizations l10n, SupportCategory? c) =>
    switch (c) {
      SupportCategory.PAYMENT => l10n.supportCategoryPayment,
      SupportCategory.ACCOUNT => l10n.supportCategoryAccount,
      SupportCategory.TECHNICAL => l10n.supportCategoryTechnical,
      SupportCategory.MEDIATION => l10n.supportCategoryMediation,
      _ => l10n.supportCategoryGeneral,
    };

String supportStatusLabel(AppLocalizations l10n, SupportStatus? s) =>
    switch (s) {
      SupportStatus.ANSWERED => l10n.supportStatusAnswered,
      SupportStatus.CLOSED => l10n.supportStatusClosed,
      _ => l10n.supportStatusOpen,
    };

StatusTone supportStatusTone(SupportStatus? s) => switch (s) {
  SupportStatus.ANSWERED => StatusTone.positive,
  SupportStatus.CLOSED => StatusTone.neutral,
  _ => StatusTone.attention,
};
