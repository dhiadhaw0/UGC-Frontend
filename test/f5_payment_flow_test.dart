import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/payments/payment_sheet_service.dart';

import 'helpers/f4_fixtures.dart';
import 'helpers/f5_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/pump_yougc.dart';

String norm(String s) => s.replaceAll(RegExp('[  ]'), ' ');

/// Touche le bouton dont le libellé (espaces insécables normalisés) est [t].
Future<void> tapLabel(WidgetTester tester, String t) async {
  final finder = find
      .byWidgetPredicate((w) => w is Text && norm(w.data ?? '') == t)
      .last;
  await tester.ensureVisible(finder);
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Finder text(String t) => find.byWidgetPredicate(
  (w) => w is Text && norm(w.data ?? '').contains(t),
  description: 'text "$t"',
);

/// Marque avec une réservation `bk1` dont tous les créateurs ont accepté.
(FakeF4Backend, FakePaymentBackend, FakePaymentSheet) setup({
  String status = 'PENDING',
  String invite = 'ACCEPTED',
}) {
  final f4 = FakeF4Backend()
    ..addBooking(
      bookingJson(
        'bk1',
        status: status,
        members: [memberJson('m1', invite: invite)],
      ),
    );
  return (f4, FakePaymentBackend(f4), FakePaymentSheet());
}

Future<YouGcHarness> open(
  WidgetTester tester,
  FakeF4Backend f4,
  FakePaymentSheet sheet, {
  FakeLauncher? launcher,
  String path = '/brand/bookings/bk1',
}) async {
  final h = await pumpYouGc(
    tester,
    server: f4.server,
    tokens: storedTokens,
    chatSocket: FakeChatSocket(),
    pushSource: FakePushSource(),
    overrides: f5Overrides(sheet, launcher),
  );
  h.go(path);
  await h.settle();
  return h;
}

void main() {
  group('paiement (marque)', () {
    testWidgets('le bouton affiche le total du serveur', (tester) async {
      final (f4, pay, sheet) = setup();
      await open(tester, f4, sheet);

      expect(text('Payer 2 400,00 €'), findsOneWidget);
      expect(pay.payKeys, isEmpty, reason: "rien n'est envoyé sans clic");
    });

    testWidgets("pas de bouton tant qu'un créateur n'a pas accepté", (
      tester,
    ) async {
      final (f4, _, sheet) = setup(invite: 'INVITED');
      await open(tester, f4, sheet);

      expect(text('Payer'), findsNothing);
    });

    testWidgets('succès seulement quand le serveur dit ESCROWED', (
      tester,
    ) async {
      final (f4, pay, sheet) = setup();
      pay.paymentSeq
        ..clear()
        ..addAll([
          null, // chargement initial : aucun paiement
          paymentJson('PENDING'),
          paymentJson('PENDING'),
          paymentJson('ESCROWED'),
        ]);
      await open(tester, f4, sheet);

      await tapLabel(tester, 'Payer 2 400,00 €');
      expect(text('Total : 2 400,00 €'), findsOneWidget);
      expect(text('Dont frais de service : 240,00 €'), findsOneWidget);
      await tapLabel(tester, 'Payer');

      expect(pay.payKeys, hasLength(1));
      expect(pay.payKeys.single, isNotEmpty);
      expect(sheet.secrets, ['pi_1_secret_x']);
      // La feuille est fermée mais le serveur n'a répondu PENDING que 2 fois :
      // le résultat final vient de la relecture.
      expect(pay.paymentReads, greaterThanOrEqualTo(4));
      expect(text('En séquestre'), findsWidgets);
      expect(text('Payer 2 400,00 €'), findsNothing);
      expect(text('Paiement annulé'), findsNothing);
    });

    testWidgets('feuille fermée mais jamais ESCROWED : pas de succès', (
      tester,
    ) async {
      final (f4, pay, sheet) = setup();
      pay.paymentSeq
        ..clear()
        ..addAll([null, paymentJson('PENDING')]);
      await open(tester, f4, sheet);

      await tapLabel(tester, 'Payer 2 400,00 €');
      await tapLabel(tester, 'Payer');

      expect(text('prend plus de temps'), findsOneWidget);
      expect(text('Vérifier le paiement'), findsOneWidget);
      expect(text('Payer 2 400,00 €'), findsNothing);
      // « Vérifier » relit mais ne repaie jamais.
      final before = pay.payKeys.length;
      await tapLabel(tester, 'Vérifier le paiement');
      expect(pay.payKeys.length, before);
    });

    testWidgets('annulation : même clé au nouvel essai', (tester) async {
      final (f4, pay, sheet) = setup();
      sheet.outcomes
        ..clear()
        ..addAll([PaymentSheetOutcome.canceled, PaymentSheetOutcome.canceled]);
      await open(tester, f4, sheet);

      await tapLabel(tester, 'Payer 2 400,00 €');
      await tapLabel(tester, 'Payer');
      expect(text('Paiement annulé'), findsOneWidget);

      await tapLabel(tester, 'Réessayer');
      await tapLabel(tester, 'Payer');

      expect(pay.payKeys, hasLength(2));
      expect(pay.payKeys[0], pay.payKeys[1]);
    });

    testWidgets('paiement échoué côté serveur : nouvelle clé ensuite', (
      tester,
    ) async {
      final (f4, pay, sheet) = setup();
      pay.paymentSeq
        ..clear()
        ..addAll([null, paymentJson('FAILED')]);
      await open(tester, f4, sheet);

      await tapLabel(tester, 'Payer 2 400,00 €');
      await tapLabel(tester, 'Payer');
      expect(text('Le paiement a échoué'), findsOneWidget);

      pay.paymentSeq
        ..clear()
        ..add(null);
      await tapLabel(tester, 'Réessayer');
      await tapLabel(tester, 'Payer');

      expect(pay.payKeys, hasLength(2));
      expect(pay.payKeys[0], isNot(pay.payKeys[1]));
    });

    testWidgets('paiement PENDING existant : « Reprendre le paiement »', (
      tester,
    ) async {
      final (f4, pay, sheet) = setup();
      pay.paymentSeq
        ..clear()
        ..add(paymentJson('PENDING'));
      await open(tester, f4, sheet);

      expect(text('Reprendre le paiement'), findsOneWidget);
    });

    testWidgets('déjà payé ailleurs : le serveur tranche', (tester) async {
      final (f4, pay, sheet) = setup();
      pay.payBehavior.add((_) => problem(409, 'PAYMENT_ALREADY_PROCESSED'));
      pay.paymentSeq
        ..clear()
        ..addAll([null, paymentJson('ESCROWED')]);
      await open(tester, f4, sheet);

      await tapLabel(tester, 'Payer 2 400,00 €');
      await tapLabel(tester, 'Payer');

      expect(sheet.secrets, isEmpty, reason: 'pas de feuille inutile');
      expect(text('Payer 2 400,00 €'), findsNothing);
      expect(text('En séquestre'), findsWidgets);
    });

    testWidgets('erreur serveur : message localisé, jamais le detail', (
      tester,
    ) async {
      final (f4, pay, sheet) = setup();
      pay.payBehavior.add((_) => problem(409, 'BOOKING_NOT_READY_FOR_PAYMENT'));
      await open(tester, f4, sheet);

      await tapLabel(tester, 'Payer 2 400,00 €');
      await tapLabel(tester, 'Payer');

      expect(
        text('Tous les créateurs doivent avoir accepté avant de payer.'),
        findsOneWidget,
      );
      expect(find.textContaining('English detail'), findsNothing);
      expect(sheet.secrets, isEmpty);
    });

    testWidgets('plateforme sans feuille de paiement (web)', (tester) async {
      final (f4, pay, sheet) = setup();
      sheet.isSupported = false;
      await open(tester, f4, sheet);

      expect(text("Payez depuis l'application mobile"), findsOneWidget);
      expect(text('Payer 2 400,00 €'), findsNothing);
      expect(pay.payKeys, isEmpty);
    });

    testWidgets('réservation payée : séquestre, parts et remboursements', (
      tester,
    ) async {
      final (f4, pay, sheet) = setup(status: 'CONFIRMED');
      pay.paymentSeq
        ..clear()
        ..add(
          paymentJson(
            'PARTIALLY_RELEASED',
            escrow: 1200,
            splits: [
              splitJson('s1'),
              splitJson(
                's2',
                creatorId: 'c2',
                amount: 480,
                status: 'RELEASED',
                releasedAt: '2026-12-05T10:00:00Z',
              ),
            ],
            refunds: [
              {
                'id': 'r1',
                'amount': 100,
                'currency': 'EUR',
                'reason': 'Geste commercial',
                'status': 'SUCCEEDED',
                'createdAt': '2026-12-06T10:00:00Z',
              },
            ],
          ),
        );
      await open(tester, f4, sheet);

      expect(text('Partiellement libéré'), findsOneWidget);
      expect(text('Solde en séquestre'), findsOneWidget);
      expect(text('1 200,00 €'), findsOneWidget);
      expect(text('Parts des créateurs'), findsOneWidget);
      expect(text('720,00 €'), findsOneWidget);
      expect(text('Libérée'), findsWidgets);
      expect(text('Remboursements'), findsOneWidget);
      expect(text('Geste commercial'), findsOneWidget);
      expect(text('Payer'), findsNothing, reason: 'déjà payé');
    });

    testWidgets('aucun paiement : le panneau reste masqué', (tester) async {
      final (f4, _, sheet) = setup(status: 'CANCELLED');
      await open(tester, f4, sheet);

      expect(text('Parts des créateurs'), findsNothing);
      expect(text('Montant payé'), findsNothing);
    });
  });

  group('paiement (créateur)', () {
    testWidgets('ne voit que sa propre part, jamais le total', (tester) async {
      final f4 = FakeF4Backend(role: 'CREATOR')
        ..addBooking(
          bookingJson(
            'bk1',
            status: 'CONFIRMED',
            total: null,
            fee: null,
            members: [
              memberJson(
                'm1',
                creatorId: '3f2b6c1e-0000-4000-8000-0000000000aa',
                invite: 'ACCEPTED',
              ),
            ],
          ),
        );
      final pay = FakePaymentBackend(f4);
      pay.paymentSeq
        ..clear()
        ..add(
          paymentJson(
            'ESCROWED',
            amount: null,
            fee: null,
            escrow: null,
            splits: [
              splitJson(
                's1',
                creatorId: '3f2b6c1e-0000-4000-8000-0000000000aa',
              ),
            ],
          ),
        );
      await open(tester, f4, FakePaymentSheet(), path: '/creator/bookings/bk1');

      expect(text('Votre part'), findsOneWidget);
      expect(text('720,00 €'), findsOneWidget);
      expect(text('Montant payé'), findsNothing);
      expect(text('Solde en séquestre'), findsNothing);
      expect(text('Payer'), findsNothing);
    });
  });

  group('compte de paiement (créateur)', () {
    testWidgets("non configuré : lancer l'onboarding ouvre le lien", (
      tester,
    ) async {
      final f4 = FakeF4Backend(role: 'CREATOR');
      final pay = FakePaymentBackend(f4);
      final launcher = FakeLauncher();
      await open(
        tester,
        f4,
        FakePaymentSheet(),
        launcher: launcher,
        path: '/creator/me/payout',
      );

      expect(text('Non configuré'), findsOneWidget);
      await tester.tap(find.text('Configurer mon compte'));
      await tester.pumpAndSettle();

      expect(pay.onboardings, 1);
      expect(
        launcher.opened.single.toString(),
        'https://connect.test/onboarding',
      );
    });

    testWidgets("en cours : « Continuer », actualiser relit l'état", (
      tester,
    ) async {
      final f4 = FakeF4Backend(role: 'CREATOR');
      final pay = FakePaymentBackend(f4)
        ..payout = {
          'onboardingStatus': 'PENDING',
          'chargesEnabled': true,
          'payoutsEnabled': false,
          'detailsSubmitted': true,
        };
      await open(tester, f4, FakePaymentSheet(), path: '/creator/me/payout');
      expect(text('Continuer la configuration'), findsOneWidget);

      pay.payout = {
        'onboardingStatus': 'COMPLETE',
        'chargesEnabled': true,
        'payoutsEnabled': true,
        'detailsSubmitted': true,
      };
      await tapLabel(tester, 'Actualiser');

      expect(text('Actif'), findsOneWidget);
      expect(text('Continuer la configuration'), findsNothing);
      expect(text('Votre compte est prêt'), findsOneWidget);
    });

    testWidgets("l'accueil rappelle de configurer le compte", (tester) async {
      final f4 = FakeF4Backend(role: 'CREATOR');
      FakePaymentBackend(f4);
      await open(tester, f4, FakePaymentSheet(), path: '/creator');

      expect(text('Compte de paiement à configurer'), findsOneWidget);
    });

    testWidgets('compte actif : pas de rappel', (tester) async {
      final f4 = FakeF4Backend(role: 'CREATOR');
      FakePaymentBackend(f4).payout = {
        'onboardingStatus': 'COMPLETE',
        'chargesEnabled': true,
        'payoutsEnabled': true,
        'detailsSubmitted': true,
      };
      await open(tester, f4, FakePaymentSheet(), path: '/creator');

      expect(text('Compte de paiement à configurer'), findsNothing);
    });
  });
}
