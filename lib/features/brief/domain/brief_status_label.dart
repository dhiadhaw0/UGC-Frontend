import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

String briefStatusLabel(AppLocalizations l10n, BriefStatus status) =>
    switch (status) {
      BriefStatus.DRAFT => l10n.briefStatusDraft,
      BriefStatus.SUBMITTED => l10n.briefStatusSubmitted,
      BriefStatus.MATCHED => l10n.briefStatusMatched,
      BriefStatus.BOOKED => l10n.briefStatusBooked,
      BriefStatus.CANCELLED => l10n.briefStatusCancelled,
      BriefStatus.unknownDefaultOpenApi => l10n.briefStatusUnknown,
    };

StatusTone briefStatusTone(BriefStatus status) => switch (status) {
  BriefStatus.DRAFT => StatusTone.neutral,
  BriefStatus.SUBMITTED => StatusTone.info,
  BriefStatus.MATCHED => StatusTone.accent,
  BriefStatus.BOOKED => StatusTone.positive,
  BriefStatus.CANCELLED => StatusTone.neutral,
  BriefStatus.unknownDefaultOpenApi => StatusTone.neutral,
};
