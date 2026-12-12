import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/payments/payment_sheet_service.dart';

import 'f6_delivery_flow_test.dart' show brandSetup, open;
import 'helpers/f4_fixtures.dart';
import 'helpers/f5_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/pump_yougc.dart';
import 'helpers/ui_helpers.dart';
import 'helpers/wallet_fixtures.dart';

void main() {
  group('pourboires et bonus — réservation terminée', () {
    testWidgets('la marque voit la section et le bouton', (tester) async {
      final (f4, _) = brandSetup(status: 'COMPLETED');
      FakeGratuityBackend(f4.server);
      await open(tester, f4, path: '/brand/bookings/bk1');

      await tester.scrollUntilVisible(
        text('Offrir un pourboire'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      expect(text('Pourboire ou bonus'), findsWidgets);
      expect(text('Offrir un pourboire ou un bonus'), findsOneWidget);
      expect(text('Rien pour l’instant.'), findsOneWidget);
    });

    testWidgets('pas de section tant que la réservation n’est pas terminée', (
      tester,
    ) async {
      final (f4, _) = brandSetup();
      FakeGratuityBackend(f4.server);
      await open(tester, f4, path: '/brand/bookings/bk1');

      expect(text('Offrir un pourboire'), findsNothing);
      expect(f4.server.to('GET /api/v1/bookings/bk1/gratuities'), isEmpty);
    });

    testWidgets('payer : feuille ouverte, relecture jusqu’à « Payé »', (
      tester,
    ) async {
      final (f4, _) = brandSetup(status: 'COMPLETED');
      final gratuity = FakeGratuityBackend(f4.server)..paidAfterReads = 2;
      final sheet = FakePaymentSheet();
      final h = await pumpYouGc(
        tester,
        server: f4.server,
        tokens: storedTokens,
        chatSocket: FakeChatSocket(),
        pushSource: FakePushSource(),
        overrides: f5Overrides(sheet),
      );
      h.go('/brand/bookings/bk1');
      await h.settle();

      await tapLabel(tester, 'Offrir un pourboire ou un bonus');
      await tapLabel(tester, 'Karim Benali');
      await tester.enterText(find.byType(TextField).first, '25');
      await tapLabel(tester, 'Payer');
      // Confirmation avant tout paiement : rien n'est parti.
      expect(text('Confirmer le paiement ?'), findsOneWidget);
      expect(gratuity.bodies, isEmpty);
      await tapLabel(tester, 'Payer maintenant');

      expect(gratuity.bodies.single, {
        'creatorId': 'c2',
        'kind': 'TIP',
        'amount': 25,
      });
      expect(gratuity.keys.single, isNotEmpty);
      expect(sheet.secrets, ['secret_9']);
      // Revenu sur la réservation, la section montre le versement du serveur.
      expect(text('Pourboire · Karim Benali'), findsOneWidget);
      expect(text('Payé'), findsOneWidget);
    });

    testWidgets('feuille fermée : rien n’est « payé » sans le serveur', (
      tester,
    ) async {
      final (f4, _) = brandSetup(status: 'COMPLETED');
      final gratuity = FakeGratuityBackend(f4.server)..paidAfterReads = 1000;
      final sheet = FakePaymentSheet()
        ..outcomes.clear()
        ..outcomes.add(PaymentSheetOutcome.canceled);
      final h = await pumpYouGc(
        tester,
        server: f4.server,
        tokens: storedTokens,
        chatSocket: FakeChatSocket(),
        pushSource: FakePushSource(),
        overrides: f5Overrides(sheet),
      );
      h.go('/brand/bookings/bk1');
      await h.settle();

      await tapLabel(tester, 'Offrir un pourboire ou un bonus');
      await tapLabel(tester, 'Léa Martin');
      await tester.enterText(find.byType(TextField).first, '10');
      await tapLabel(tester, 'Payer');
      await tapLabel(tester, 'Payer maintenant');

      expect(text('Paiement annulé'), findsOneWidget);
      expect(gratuity.reads, 0, reason: 'aucune relecture après annulation');

      // Un nouvel essai réutilise la même clé d'idempotence.
      await tapLabel(tester, 'Réessayer');
      await tapLabel(tester, 'Payer maintenant');
      expect(gratuity.keys, hasLength(2));
      expect(gratuity.keys.first, gratuity.keys.last);
    });

    testWidgets('refus du serveur : message localisé', (tester) async {
      final (f4, _) = brandSetup(status: 'COMPLETED');
      FakeGratuityBackend(f4.server).startFailure = problem(
        409,
        'BOOKING_NOT_COMPLETED',
      );
      final h = await pumpYouGc(
        tester,
        server: f4.server,
        tokens: storedTokens,
        chatSocket: FakeChatSocket(),
        pushSource: FakePushSource(),
        overrides: f5Overrides(FakePaymentSheet()),
      );
      h.go('/brand/bookings/bk1/tip');
      await h.settle();

      await tapLabel(tester, 'Léa Martin');
      await tester.enterText(find.byType(TextField).first, '10');
      await tapLabel(tester, 'Payer');
      await tapLabel(tester, 'Payer maintenant');

      expect(text('English detail'), findsNothing);
      expect(text('une fois la réservation terminée'), findsOneWidget);
    });
  });
}
