import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';

/// Message d'une erreur de champ du brief, d'après son **code** de règle
/// métier (les textes du serveur sont en anglais : jamais affichés).
String briefViolationMessage(AppLocalizations l10n, FieldViolation violation) {
  return switch (violation.code) {
    'FIELD_REQUIRED' => l10n.fieldRequired,
    'DATES_INCONSISTENT' => l10n.briefViolationDatesInconsistent,
    'DATE_IN_PAST' => l10n.briefViolationDateInPast,
    'BUDGET_TOO_LOW' => l10n.briefViolationBudgetTooLow,
    'BUDGET_TOO_HIGH' => l10n.briefViolationBudgetTooHigh,
    'BOOKING_MODE_NOT_ALLOWED' => l10n.briefViolationModeNotAllowed,
    'CAMPAIGN_SIZE_NOT_APPLICABLE' => l10n.briefViolationSizeNotApplicable,
    'UNKNOWN_PRODUCTION_TYPE' ||
    'PRODUCTION_TYPE_INACTIVE' => l10n.briefViolationTypeUnavailable,
    _ => fieldViolationMessage(l10n, violation),
  };
}
