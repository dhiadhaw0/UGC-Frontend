import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/preferences/app_preferences.dart';
import 'package:yougc/features/home/application/brand_home_providers.dart';
import 'package:yougc/features/home/domain/delivery_countdown.dart';
import 'package:yougc/features/home/presentation/creator_home_extras.dart';
import 'package:yougc_api/yougc_api.dart';

import 'helpers/creator_home_fixtures.dart';
import 'helpers/enrichment_fixtures.dart';
import 'helpers/f2_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/pump_yougc.dart';
import 'helpers/ui_helpers.dart';

/// Accueil du créateur : gains, à traiter, agenda, missions, réputation, dernier
/// avis, portfolio, conseil et frise de validation. Tout vient du serveur ; une
/// section en erreur disparaît sans bloquer l'accueil.
void main() {
  // 13 décembre 2026, 10 h (UTC).
  final now = DateTime.utc(2026, 12, 13, 10);

  Future<void> open(WidgetTester tester, FakeServer server) => openAt(
    tester,
    server,
    '/creator',
    overrides: [homeClockProvider.overrideWithValue(() => now)],
  );

  Finder label(String t) => find.byWidgetPredicate(
    (w) => w is Text && norm(w.data ?? '') == t,
    description: 'label "$t"',
  );

  group('jours calendaires', () {
    final today = DateTime(2026, 12, 13, 23, 30);

    test('aujourd’hui, demain, en retard', () {
      expect(calendarDaysUntil(now: today, date: DateTime(2026, 12, 13)), 0);
      expect(calendarDaysUntil(now: today, date: DateTime(2026, 12, 14, 8)), 1);
      expect(
        calendarDaysUntil(now: today, date: DateTime(2026, 12, 11, 22)),
        -2,
      );
    });

    test('passe un changement d’heure sans se tromper d’un jour', () {
      expect(
        calendarDaysUntil(
          now: DateTime(2026, 3, 28, 12),
          date: DateTime(2026, 3, 29, 12),
        ),
        1,
      );
      expect(
        calendarDaysUntil(
          now: DateTime(2026, 10, 24, 12),
          date: DateTime(2026, 10, 25, 12),
        ),
        1,
      );
    });

    test('un jour de l’année est stable toute la journée', () {
      expect(dayOfYear(DateTime(2026)), 0);
      expect(dayOfYear(DateTime(2026, 1, 2, 23, 59)), 1);
      expect(dayOfYear(DateTime(2026, 12, 31)), 364);
    });
  });

  group('étape de la frise de validation', () {
    OnboardingChecklist checklist(Map<OnboardingStep, bool> done) =>
        OnboardingChecklist(
          steps: [
            for (final e in done.entries)
              OnboardingStepView(step: e.key, done: e.value),
          ],
        );

    test('profil, portfolio et tarifs à finir : étape « profil »', () {
      expect(
        validationStage(
          checklist({
            OnboardingStep.PROFILE: true,
            OnboardingStep.PORTFOLIO: false,
            OnboardingStep.RATES: false,
          }),
        ),
        1,
      );
    });

    test('profil complet : en attente de la validation', () {
      expect(
        validationStage(
          checklist({
            OnboardingStep.PROFILE: true,
            OnboardingStep.PORTFOLIO: true,
            OnboardingStep.RATES: true,
            OnboardingStep.PAYOUT: false,
          }),
        ),
        2,
      );
    });

    test('sans checklist : on suppose le profil à compléter', () {
      expect(validationStage(null), 1);
    });
  });

  group('Mes gains', () {
    testWidgets('mois en cours, graphique, portefeuille et séquestre', (
      tester,
    ) async {
      final (server, _) = creatorHome();
      await open(tester, server);

      // le titre de la carte et la tuile de raccourci portent le même libellé
      expect(text('Mes gains'), findsNWidgets(2));
      expect(text('Gain net du mois'), findsOneWidget);
      // décembre : 300 ; octobre : 125 ; les mois sans montant valent 0
      expect(text('300,00'), findsWidgets);
      expect(text('déc.'), findsWidgets);
      expect(text('oct.'), findsWidgets);
      expect(text('Solde du portefeuille'), findsOneWidget);
      expect(text('20,00'), findsOneWidget);
      expect(text('En séquestre, à libérer'), findsOneWidget);
      expect(text('Libéré après la validation de la marque.'), findsOneWidget);
    });

    testWidgets('sans gain : un message, pas de chiffres inventés', (
      tester,
    ) async {
      final (server, backend) = creatorHome(walletMode: 'STRIPE');
      backend
        ..performance = {
          ...backend.performance,
          'net': <Object?>[],
          'monthly': <Object?>[],
        }
        ..earnings = {'totals': <Object?>[], 'items': backend.earnings['items']}
        ..wallet.available = 0;
      await open(tester, server);

      expect(
        text('Pas encore de gains. Vos premiers apparaîtront ici.'),
        findsOneWidget,
      );
      expect(text('Solde du portefeuille'), findsNothing);
      expect(text('En séquestre, à libérer'), findsNothing);
    });
  });

  group('À traiter', () {
    testWidgets('livraisons (en retard, demain) et offre qui expire', (
      tester,
    ) async {
      final (server, _) = creatorHome();
      await open(tester, server);

      expect(text('À traiter'), findsOneWidget);
      expect(text('Lancement été'), findsOneWidget);
      expect(text('En retard de 2 jours'), findsOneWidget);
      expect(text('Campagne hiver'), findsOneWidget);
      expect(text('Livraison demain'), findsOneWidget);
      expect(text('Campagne rentrée'), findsOneWidget);
      expect(text('Répondez avant'), findsOneWidget);
    });

    testWidgets('rien d’urgent : message plutôt qu’une carte vide', (
      tester,
    ) async {
      final (server, backend) = creatorHome();
      backend.offers = [];
      await open(tester, server);

      expect(text('Rien d’urgent pour le moment.'), findsOneWidget);
    });

    testWidgets('une offre déjà expirée n’est pas proposée', (tester) async {
      final (server, backend) = creatorHome();
      backend.offers = [
        {
          'campaignCreatorId': 'cc9',
          'campaignName': 'Trop tard',
          'status': 'PENDING',
          'offerExpiresAt': '2026-12-12T18:00:00Z',
        },
      ];
      await open(tester, server);

      expect(text('Trop tard'), findsNothing);
      expect(text('Rien d’urgent pour le moment.'), findsOneWidget);
    });
  });

  group('Semaine et missions', () {
    testWidgets('prochain rendez-vous et nombre d’événements', (tester) async {
      final (server, backend) = creatorHome();
      await open(tester, server);

      expect(text('Votre semaine'), findsOneWidget);
      expect(text('2 événements cette semaine'), findsOneWidget);
      expect(text('Prochain rendez-vous : Point de cadrage'), findsOneWidget);
      // une fenêtre de sept jours à partir d'aujourd'hui, au plus
      expect(backend.calendarRequests, isNotEmpty);
    });

    testWidgets('semaine vide', (tester) async {
      final (server, backend) = creatorHome();
      backend.calendarItems = [];
      await open(tester, server);

      expect(text('Rien de prévu cette semaine.'), findsOneWidget);
    });

    testWidgets('missions filtrées sur le métier principal', (tester) async {
      final (server, backend) = creatorHome();
      await open(tester, server);

      expect(text('Missions pour votre métier'), findsOneWidget);
      expect(text('Photographe produit'), findsOneWidget);
      expect(text('Atelier Acme'), findsOneWidget);
      expect(backend.jobSearches.last['role'], 'PHOTOGRAPHER');
    });

    testWidgets('aucune mission : la rubrique disparaît', (tester) async {
      final (server, backend) = creatorHome();
      backend.jobs = [];
      await open(tester, server);

      expect(text('Missions pour votre métier'), findsNothing);
    });
  });

  group('Réputation', () {
    testWidgets('note, badges, statistiques, vues et avancement du profil', (
      tester,
    ) async {
      final (server, _) = creatorHome();
      await open(tester, server);

      expect(text('Votre réputation'), findsOneWidget);
      expect(text('4,5 (12)'), findsOneWidget);
      expect(find.text('Vérifié'), findsOneWidget);
      expect(find.text('Répond vite'), findsOneWidget);
      expect(text('Taux de réussite : 89 %'), findsOneWidget);
      expect(text('Répond en 3 h en moyenne'), findsOneWidget);
      expect(
        text('12 marques ont consulté votre profil cette semaine'),
        findsOneWidget,
      );
      // 4 étapes sur 5 : le serveur compte, l'écran affiche
      expect(text('Profil complété à 80 %'), findsOneWidget);
    });

    testWidgets('sous le seuil de confidentialité : aucune vue affichée', (
      tester,
    ) async {
      final (server, _) = creatorHome(home: {'estimatedValidationDays': 3});
      await open(tester, server);

      expect(text('Votre réputation'), findsOneWidget);
      expect(text('ont consulté votre profil'), findsNothing);
      expect(text('a consulté votre profil'), findsNothing);
    });

    testWidgets('sans historique : message plutôt que des zéros', (
      tester,
    ) async {
      final (server, backend) = creatorHome();
      backend.enrichment.data = enrichmentJson();
      await open(tester, server);

      expect(
        text('Vos statistiques apparaîtront après vos premières missions.'),
        findsOneWidget,
      );
    });

    testWidgets('profil complet : pas de rappel d’avancement', (tester) async {
      final (server, _) = creatorHome(onboardingSteps: {'RATES': true});
      await open(tester, server);

      expect(text('Profil complété à'), findsNothing);
    });

    testWidgets('dernier avis avec « Répondre » si le serveur l’autorise', (
      tester,
    ) async {
      final (server, _) = creatorHome();
      await open(tester, server);

      expect(text('Dernier avis reçu'), findsOneWidget);
      expect(text('Livraison rapide et soignée'), findsOneWidget);
      expect(find.text('Répondre'), findsOneWidget);
    });

    testWidgets('pas d’avis : la rubrique disparaît', (tester) async {
      final (server, backend) = creatorHome();
      backend.reviews.reviews.clear();
      await open(tester, server);

      expect(text('Dernier avis reçu'), findsNothing);
    });

    testWidgets('portfolio : vignettes et « Ajouter un projet »', (
      tester,
    ) async {
      final (server, _) = creatorHome();
      await open(tester, server);

      expect(text('Votre portfolio'), findsOneWidget);
      expect(text('Ajouter un projet'), findsOneWidget);
    });

    testWidgets('portfolio vide : invitation à montrer son travail', (
      tester,
    ) async {
      final (server, _) = creatorHome();
      server.on(
        'GET /api/v1/creators/me',
        (_) => jsonResponse(200, creatorJson(portfolio: [])),
      );
      await open(tester, server);

      expect(
        text(
          'Montrez votre travail aux marques : ajoutez votre premier projet.',
        ),
        findsOneWidget,
      );
    });
  });

  group('Conseil du jour', () {
    testWidgets('un article de la rubrique Ressources', (tester) async {
      final (server, _) = creatorHome();
      await open(tester, server);

      expect(text('Conseil du jour'), findsOneWidget);
      expect(text('Écrire un bon brief'), findsOneWidget);
      expect(text('Les cinq éléments d’un brief clair.'), findsOneWidget);
    });
  });

  group('Créateur en attente de validation', () {
    testWidgets('frise et délai habituel', (tester) async {
      final (server, _) = creatorHome(
        verification: 'PENDING',
        onboardingSteps: {'RATES': false},
      );
      await open(tester, server);

      expect(text('Votre parcours'), findsOneWidget);
      expect(label('Inscrit'), findsOneWidget);
      expect(label('Profil'), findsWidgets);
      expect(label('Validation par l’équipe'), findsOneWidget);
      expect(label('Premières missions'), findsOneWidget);
      expect(
        text('Délai habituel de validation : environ 3 jours'),
        findsOneWidget,
      );
      // la page garde sa carte d'explication et son bouton d'actualisation
      expect(text('Profil en cours de validation'), findsWidgets);
      // pas d'accueil complet
      expect(text('Mes gains'), findsNothing);
    });

    testWidgets('sans estimation du serveur : aucun délai inventé', (
      tester,
    ) async {
      final (server, _) = creatorHome(
        verification: 'PENDING',
        home: {'profileViewsLast7Days': 5},
      );
      await open(tester, server);

      expect(text('Votre parcours'), findsOneWidget);
      expect(text('Délai habituel'), findsNothing);
    });
  });

  group('Résilience', () {
    testWidgets('compléments en erreur : l’accueil reste utilisable', (
      tester,
    ) async {
      final (server, backend) = creatorHome();
      backend.failure = problem(500, 'INTERNAL');
      await open(tester, server);

      // les lectures existantes restent affichées, les vues disparaissent
      expect(text('Votre réputation'), findsOneWidget);
      expect(text('ont consulté votre profil'), findsNothing);
      expect(text('Gain net du mois'), findsOneWidget);
    });

    testWidgets('serveur sans rien d’autre que le profil', (tester) async {
      final server = creatorServer();
      await open(tester, server);

      expect(text('Gain net du mois'), findsNothing);
      expect(text('À traiter'), findsNothing);
      expect(text('Votre semaine'), findsNothing);
      expect(tester.takeException(), isNull);
    });
  });

  group('Accessibilité', () {
    testWidgets('texte à 200 % : aucun débordement', (tester) async {
      final (server, _) = creatorHome();
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

      await open(tester, server);

      expect(tester.takeException(), isNull);
    });

    testWidgets('frise à 200 % : aucun débordement', (tester) async {
      final (server, _) = creatorHome(verification: 'PENDING');
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

      await open(tester, server);

      expect(tester.takeException(), isNull);
    });

    testWidgets('arabe (droite à gauche) à 150 % : aucun débordement', (
      tester,
    ) async {
      final (server, _) = creatorHome();
      final prefs = MemoryPreferencesStore()..data['yougc.language'] = 'ar';
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

      await openAt(
        tester,
        server,
        '/creator',
        overrides: [
          preferencesStoreProvider.overrideWithValue(prefs),
          homeClockProvider.overrideWithValue(() => now),
        ],
      );

      expect(tester.takeException(), isNull);
      expect(text('صافي أرباح الشهر'), findsOneWidget);
    });

    testWidgets('petit écran (320 dp) : aucun débordement', (tester) async {
      final (server, _) = creatorHome();
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await open(tester, server);

      expect(tester.takeException(), isNull);
    });

    testWidgets('cibles de 48 dp et contrôles nommés', (tester) async {
      final (server, _) = creatorHome();
      final semantics = tester.ensureSemantics();

      await open(tester, server);

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      semantics.dispose();
    });
  });
}
