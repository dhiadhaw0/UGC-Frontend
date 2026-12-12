import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

String retainerStatusLabel(AppLocalizations l10n, RetainerStatus? status) =>
    switch (status) {
      RetainerStatus.PROPOSED => l10n.retainerStatusProposed,
      RetainerStatus.ACTIVE => l10n.retainerStatusActive,
      RetainerStatus.DECLINED => l10n.retainerStatusDeclined,
      RetainerStatus.ENDED => l10n.retainerStatusEnded,
      _ => l10n.retainerStatusUnknown,
    };

StatusTone retainerStatusTone(RetainerStatus? status) => switch (status) {
  RetainerStatus.PROPOSED => StatusTone.attention,
  RetainerStatus.ACTIVE => StatusTone.positive,
  RetainerStatus.DECLINED => StatusTone.critical,
  _ => StatusTone.neutral,
};
