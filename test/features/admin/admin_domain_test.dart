import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/features/admin/application/admin_providers.dart';
import 'package:yougc/features/admin/domain/admin_labels.dart';
import 'package:yougc/features/ugc/domain/ugc_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

void main() {
  for (final locale in const [Locale('fr'), Locale('en')]) {
    group('back-office et envoi (${locale.languageCode})', () {
      late AppLocalizations l10n;
      setUp(() => l10n = lookupAppLocalizations(locale));

      test("chaque valeur d'énumération a un libellé, même inconnue", () {
        for (final s in DisputeStatus.values) {
          expect(disputeStatusLabel(l10n, s), isNotEmpty, reason: '$s');
        }
        for (final s in ReportStatus.values) {
          expect(reportStatusLabel(l10n, s), isNotEmpty, reason: '$s');
        }
        for (final s in ReportTargetType.values) {
          expect(reportTargetLabel(l10n, s), isNotEmpty, reason: '$s');
        }
        for (final s in FileScanStatus.values) {
          expect(fileScanLabel(l10n, s), isNotEmpty, reason: '$s');
        }
        for (final s in FilePurpose.values) {
          expect(filePurposeLabel(l10n, s), isNotEmpty, reason: '$s');
        }
        for (final s in ShippingStatus.values) {
          expect(shippingStatusLabel(l10n, s), isNotEmpty, reason: '$s');
        }
        for (final k in knownSettingKeys) {
          expect(settingLabel(l10n, k), isNot(k), reason: k);
        }
      });

      test("les codes d'erreur du back-office ont un message dédié", () {
        const codes = [
          'NOTHING_IN_ESCROW',
          'REFUND_EXCEEDS_BALANCE',
          'REFUND_FAILED',
          'PAYMENT_NOT_REFUNDABLE',
          'PAYMENT_REFUNDED',
          'DISPUTE_RESOLVED',
          'DISPUTE_UNDER_REVIEW',
          'REPORT_ALREADY_RESOLVED',
          'CONTENT_REMOVED',
          'UGC_CREATOR_REFUNDED',
          'ALREADY_REMOVED',
          'ADDRESS_MISSING',
          'SHIPPING_CLOSED',
          'SHIPPING_NOT_AVAILABLE',
          'NO_SHIPPING_REQUIRED',
        ];
        final generic = failureMessage(
          l10n,
          const ApiFailure(kind: FailureKind.server, status: 422),
        );
        final seen = <String>{};
        for (final code in codes) {
          final message = failureMessage(
            l10n,
            ApiFailure(kind: FailureKind.server, status: 422, code: code),
          );
          expect(message, isNot(generic), reason: code);
          expect(
            seen.add(message),
            isTrue,
            reason: '$code : message en double',
          );
        }
      });
    });
  }

  test('litiges : « en cours » et « tranchés » ne se recoupent pas', () {
    final open = DisputeFilter.open.statuses!;
    final resolved = DisputeFilter.resolved.statuses!;
    expect(open.toSet().intersection(resolved.toSet()), isEmpty);
    expect(
      {...open, ...resolved},
      containsAll(<DisputeStatus>[
        DisputeStatus.OPEN,
        DisputeStatus.UNDER_REVIEW,
        DisputeStatus.RESOLVED_BRAND,
        DisputeStatus.RESOLVED_CREATOR,
        DisputeStatus.SPLIT,
      ]),
    );
    expect(DisputeFilter.all.statuses, isNull);
    for (final s in resolved) {
      expect(isDisputeResolved(s), isTrue, reason: '$s');
    }
    for (final s in open) {
      expect(isDisputeResolved(s), isFalse, reason: '$s');
    }
  });
}
