import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/features/payment/domain/payment_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

void main() {
  for (final locale in const [Locale('fr'), Locale('en')]) {
    group('libellés de paiement (${locale.languageCode})', () {
      late AppLocalizations l10n;
      setUp(() => l10n = lookupAppLocalizations(locale));

      test('chaque statut a un libellé non vide, même inconnu', () {
        for (final s in PaymentStatus.values) {
          expect(paymentStatusLabel(l10n, s), isNotEmpty, reason: '$s');
        }
        for (final s in SplitStatus.values) {
          expect(splitStatusLabel(l10n, s), isNotEmpty, reason: '$s');
        }
        for (final s in RefundStatus.values) {
          expect(refundStatusLabel(l10n, s), isNotEmpty, reason: '$s');
        }
        for (final s in PayoutOnboardingStatus.values) {
          expect(payoutStatusLabel(l10n, s), isNotEmpty, reason: '$s');
        }
      });
    });
  }

  test("ESCROWED et PENDING n'ont pas le même libellé", () {
    final l10n = lookupAppLocalizations(const Locale('fr'));
    expect(
      paymentStatusLabel(l10n, PaymentStatus.ESCROWED),
      isNot(paymentStatusLabel(l10n, PaymentStatus.PENDING)),
    );
    expect(paymentStatusLabel(l10n, PaymentStatus.ESCROWED), 'En séquestre');
  });
}
