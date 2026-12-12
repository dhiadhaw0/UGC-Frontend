import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/payments/payment_sheet_service.dart';

import 'helpers/f4_fixtures.dart';
import 'helpers/f5_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/pump_yougc.dart';
import 'helpers/subscription_fixtures.dart';
import 'helpers/ui_helpers.dart';

Future<(YouGcHarness, FakePaymentSheet)> openWithSheet(
  WidgetTester tester,
  FakeServer server,
  String path, {
  FakePaymentSheet? sheet,
}) async {
  final fake = sheet ?? FakePaymentSheet();
  final h = await pumpYouGc(
    tester,
    server: server,
    tokens: storedTokens,
    chatSocket: FakeChatSocket(),
    pushSource: FakePushSource(),
    overrides: f5Overrides(fake),
  );
  h.go(path);
  await h.settle();
  return (h, fake);
}

void main() {
  group('abonnement de la marque', () {
    testWidgets('l’accueil propose « Mon abonnement »', (tester) async {
      final (server, _) = brandSubscription();
      await openAt(tester, server, '/brand');

      expect(text('Mon abonnement'), findsOneWidget);
    });

    testWidgets('sans formule : commission standard et formules du serveur', (
      tester,
    ) async {
      final (server, _) = brandSubscription();
      await openAt(tester, server, '/brand/subscription');

      expect(
        text('Aucune formule en cours : la commission standard s’applique.'),
        findsOneWidget,
      );
      expect(
        text('Commission appliquée à vos paiements : 15 %'),
        findsOneWidget,
      );
      expect(text('Pro'), findsOneWidget);
      expect(text('Studio'), findsOneWidget);
      expect(text('29,00 € par mois'), findsOneWidget);
      expect(text('Commission : 3 %'), findsOneWidget);
    });

    testWidgets('payer : confirmation, feuille, relecture jusqu’à « Active »', (
      tester,
    ) async {
      final (server, backend) = brandSubscription();
      backend.activeAfterReads = 2;
      final (_, sheet) = await openWithSheet(
        tester,
        server,
        '/brand/subscription',
      );

      await tapLabel(tester, 'Souscrire pour un mois', first: true);
      // Confirmation avant tout paiement : rien n'est parti.
      expect(text('Confirmer le paiement ?'), findsOneWidget);
      expect(backend.bodies, isEmpty);
      await tapLabel(tester, 'Payer maintenant');

      expect(backend.bodies.single, {'planId': 'p1'});
      expect(backend.keys.single, isNotEmpty);
      expect(sheet.secrets, ['secret_9']);
      // Le serveur a dit « active » : la commission de la formule s’applique.
      expect(text('Active'), findsOneWidget);
      expect(
        text('Commission appliquée à vos paiements : 5 %'),
        findsOneWidget,
      );
      expect(text('Commission standard : 15 %'), findsOneWidget);
      expect(text('Renouveler pour un mois'), findsOneWidget);
    });

    testWidgets('feuille fermée : rien n’est « actif » sans le serveur', (
      tester,
    ) async {
      final (server, backend) = brandSubscription();
      backend.activeAfterReads = 1000;
      final sheet = FakePaymentSheet()
        ..outcomes.clear()
        ..outcomes.add(PaymentSheetOutcome.canceled);
      await openWithSheet(tester, server, '/brand/subscription', sheet: sheet);

      await tapLabel(tester, 'Souscrire pour un mois', first: true);
      await tapLabel(tester, 'Payer maintenant');

      expect(text('Paiement annulé'), findsOneWidget);
      expect(backend.reads, 0, reason: 'aucune relecture après annulation');
      expect(
        text('Commission appliquée à vos paiements : 15 %'),
        findsOneWidget,
      );

      // Un nouvel essai réutilise la même clé d'idempotence.
      await tapLabel(tester, 'Souscrire pour un mois', first: true);
      await tapLabel(tester, 'Payer maintenant');
      expect(backend.keys, hasLength(2));
      expect(backend.keys.first, backend.keys.last);
    });

    testWidgets('refus du serveur : message localisé', (tester) async {
      final (server, backend) = brandSubscription();
      backend.startFailure = problem(409, 'SUBSCRIPTION_ACTIVE');
      await openWithSheet(tester, server, '/brand/subscription');

      await tapLabel(tester, 'Souscrire pour un mois', first: true);
      await tapLabel(tester, 'Payer maintenant');

      expect(text('English detail'), findsNothing);
      expect(text('Une formule est déjà en cours'), findsOneWidget);
    });

    testWidgets('formule en cours : renouveler la même, pas une autre', (
      tester,
    ) async {
      final (server, backend) = brandSubscription();
      subscribed(backend);
      await openAt(tester, server, '/brand/subscription');

      expect(text('Du '), findsOneWidget);
      expect(text('2027'), findsWidgets);
      expect(
        text('Vous pourrez changer de formule à la fin de la période payée.'),
        findsOneWidget,
      );
      expect(isEnabled(tester, 'Renouveler pour un mois'), isTrue);
      expect(isEnabled(tester, 'Souscrire pour un mois'), isFalse);
    });

    testWidgets('sans paiement possible (web) : explication, boutons grisés', (
      tester,
    ) async {
      final (server, _) = brandSubscription();
      final sheet = FakePaymentSheet()..isSupported = false;
      await openWithSheet(tester, server, '/brand/subscription', sheet: sheet);

      expect(isEnabled(tester, 'Souscrire pour un mois'), isFalse);
      expect(text("Le paiement n'est pas disponible"), findsOneWidget);
    });
  });

  group('administration — formules d’abonnement', () {
    testWidgets('accessible depuis « Plus »', (tester) async {
      final (server, _) = adminSubscription();
      await openAt(tester, server, '/admin/more');

      expect(text('Formules d’abonnement'), findsOneWidget);
      expect(text('Abonnements des marques'), findsOneWidget);
    });

    testWidgets('liste : prix, commission, désactivée', (tester) async {
      final (server, backend) = adminSubscription();
      backend.plans.last['active'] = false;
      await openAt(tester, server, '/admin/subscription-plans');

      expect(text('Pro'), findsOneWidget);
      expect(text('Studio'), findsOneWidget);
      expect(text('29,00 € par mois'), findsOneWidget);
      expect(text('Désactivée'), findsOneWidget);
    });

    testWidgets('créer : validation puis envoi sans devise', (tester) async {
      final (server, backend) = adminSubscription();
      final h = await openAt(tester, server, '/admin/subscription-plans');

      await tapLabel(tester, 'Nouvelle formule');
      await tapLabel(tester, 'Enregistrer');
      expect(text('Ce champ est obligatoire.'), findsWidgets);
      expect(backend.created, isEmpty);

      await h.type('Code', 'Pro Max');
      await h.type('Nom', 'Pro Max');
      await h.type('Prix mensuel', '49');
      await h.type('Commission (%)', '150');
      await tester.pump();
      await tapLabel(tester, 'Enregistrer');
      expect(backend.created, isEmpty, reason: 'code et taux invalides');

      await h.type('Code', 'pro-max');
      await h.type('Commission (%)', '4,5');
      await tester.pump();
      await tapLabel(tester, 'Enregistrer');

      expect(backend.created.single, {
        'code': 'pro-max',
        'name': 'Pro Max',
        'monthlyPrice': 49,
        'commissionPercent': 4.5,
      });
      expect(text('Formule enregistrée.'), findsOneWidget);
      expect(text('Pro Max'), findsOneWidget);
    });

    testWidgets('code déjà pris : message sous le formulaire', (tester) async {
      final (server, backend) = adminSubscription();
      backend.adminFailure = problem(409, 'PLAN_CODE_TAKEN');
      final h = await openAt(tester, server, '/admin/subscription-plans/new');

      await h.type('Code', 'pro');
      await h.type('Nom', 'Pro');
      await h.type('Prix mensuel', '29');
      await h.type('Commission (%)', '5');
      await tester.pump();
      await tapLabel(tester, 'Enregistrer');

      expect(text('Ce code est déjà utilisé'), findsOneWidget);
    });

    testWidgets('modifier : désactiver une formule', (tester) async {
      final (server, backend) = adminSubscription();
      await openAt(tester, server, '/admin/subscription-plans/p1');

      expect(text('Proposée aux marques'), findsOneWidget);
      await tester.tap(find.byType(SwitchListTile));
      await tester.pumpAndSettle();
      await tapLabel(tester, 'Enregistrer');

      expect(backend.updated.single['active'], false);
      expect(backend.updated.single['commissionPercent'], 5);
    });

    testWidgets('abonnements : filtre par statut', (tester) async {
      final (server, backend) = adminSubscription();
      await openAt(tester, server, '/admin/brand-subscriptions');

      expect(text('Atelier Soleil'), findsOneWidget);
      expect(text('Maison Lune'), findsNothing);
      expect(backend.queries, ['ACTIVE']);

      await tapLabel(tester, 'Terminée', first: true);
      expect(text('Maison Lune'), findsOneWidget);
      expect(backend.queries.last, 'EXPIRED');
    });
  });
}
