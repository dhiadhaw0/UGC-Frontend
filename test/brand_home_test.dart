import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/preferences/app_preferences.dart';
import 'package:yougc/features/home/application/brand_home_providers.dart';
import 'package:yougc/features/home/domain/deadline_countdown.dart';

import 'helpers/brand_home_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/pump_yougc.dart';
import 'helpers/ui_helpers.dart';

/// Accueil de la marque : « À faire aujourd'hui », échéance, chiffres, séquestre,
/// campagne en cours, meilleur contenu, créateurs recommandés, offre. Tout vient
/// du serveur ; une section en erreur disparaît sans bloquer l'accueil.
void main() {
  // 13 décembre 2026, 10 h (UTC) : le rendez-vous de 14 h est dans 4 h.
  final now = DateTime.utc(2026, 12, 13, 10);

  Future<void> open(
    WidgetTester tester,
    FakeServer server, {
    String path = '/brand',
  }) => openAt(
    tester,
    server,
    path,
    overrides: [homeClockProvider.overrideWithValue(() => now)],
  );

  // La page est longue : faire défiler, laisser la mise en page se refaire, puis toucher.
  Future<void> tapFar(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pump();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Finder label(String t) => find.byWidgetPredicate(
    (w) => w is Text && norm(w.data ?? '') == t,
    description: 'label "$t"',
  );

  group('compte à rebours', () {
    final today = DateTime(2026, 12, 13, 10);

    test('une heure précise se compte en heures sous 24 h', () {
      final r = deadlineCountdown(
        now: now,
        startsAt: DateTime.utc(2026, 12, 13, 12, 30),
      );
      expect(r, isA<CountdownHours>().having((c) => c.hours, 'hours', 3));
    });

    test('une heure passée vaut « maintenant »', () {
      final r = deadlineCountdown(
        now: now,
        startsAt: DateTime.utc(2026, 12, 13, 9),
      );
      expect(r, isA<CountdownNow>());
    });

    test('une date seule se compte en jours de calendrier', () {
      expect(
        deadlineCountdown(now: today, date: DateTime(2026, 12, 13)),
        isA<CountdownToday>(),
      );
      expect(
        deadlineCountdown(now: today, date: DateTime(2026, 12, 14)),
        isA<CountdownTomorrow>(),
      );
      expect(
        deadlineCountdown(now: today, date: DateTime(2026, 12, 18)),
        isA<CountdownDays>().having((c) => c.days, 'days', 5),
      );
    });
  });

  group('À faire aujourd’hui', () {
    testWidgets('liste ce qui attend la marque, ligne par ligne', (
      tester,
    ) async {
      final (server, _, _) = brandHome();
      await open(tester, server);

      expect(text('À faire aujourd’hui'), findsOneWidget);
      expect(text('2 livraisons à valider'), findsOneWidget);
      expect(text('1 contenu de campagne à relire'), findsOneWidget);
      expect(text('3 candidatures à examiner'), findsOneWidget);
      expect(text('1 devis reçu à décider'), findsOneWidget);
      expect(text('1 réservation à payer'), findsOneWidget);
      expect(text('1 contrat à signer'), findsOneWidget);
      expect(text('2 rendez-vous dans les 24 h'), findsOneWidget);
    });

    testWidgets('n’affiche que les lignes qui ont quelque chose à faire', (
      tester,
    ) async {
      final home = FakeBrandHomeBackend.defaultHome();
      (home['todo']! as Map<String, Object?>)
        ..['deliveriesToReview'] = 0
        ..['applicationsToReview'] = 0;
      final (server, _, _) = brandHome(home: home);
      await open(tester, server);

      expect(text('livraison'), findsNothing);
      expect(text('candidature'), findsNothing);
      expect(text('1 devis reçu à décider'), findsOneWidget);
    });

    testWidgets('une ligne ouvre l’écran concerné', (tester) async {
      final (server, _, _) = brandHome();
      await open(tester, server);

      await tapLabel(tester, '3 candidatures à examiner');

      // l'accueil n'est plus au premier plan
      expect(text('3 candidatures à examiner'), findsNothing);
    });

    testWidgets('rien en attente : message rassurant', (tester) async {
      final (server, _, _) = brandHome(home: FakeBrandHomeBackend.emptyHome());
      await open(tester, server);

      expect(text('À faire aujourd’hui'), findsOneWidget);
      expect(
        text('Rien n’attend votre décision. Beau travail !'),
        findsOneWidget,
      );
    });
  });

  group('Prochaine échéance', () {
    testWidgets('affiche le compte à rebours et le titre du serveur', (
      tester,
    ) async {
      final (server, _, _) = brandHome();
      await open(tester, server);

      expect(text('Dans 4 h'), findsOneWidget);
      expect(text('Point de cadrage — Shooting printemps'), findsOneWidget);
    });

    testWidgets('une échéance à la date seule se compte en jours', (
      tester,
    ) async {
      final home = FakeBrandHomeBackend.defaultHome();
      home['nextDeadline'] = {
        'kind': 'SHOOT',
        'itemId': 'bk1',
        'bookingId': 'bk1',
        'bookingTitle': 'Shooting printemps',
        'title': 'Studio Paris',
        'date': '2026-12-15',
      };
      final (server, _, _) = brandHome(home: home);
      await open(tester, server);

      expect(text('Dans 2 jours'), findsOneWidget);
    });
  });

  group('Chiffres, séquestre et offre', () {
    testWidgets('bandeau de chiffres du tableau de performance', (
      tester,
    ) async {
      final (server, _, _) = brandHome();
      await open(tester, server);

      expect(text('Votre activité'), findsOneWidget);
      expect(text('Productions en cours'), findsOneWidget);
      expect(text('Argent engagé'), findsOneWidget);
      expect(text('1 200,00 €'), findsOneWidget);
      expect(text('4,5'), findsOneWidget);
    });

    testWidgets('fonds en séquestre : montant protégé du serveur', (
      tester,
    ) async {
      final (server, _, _) = brandHome();
      await open(tester, server);

      expect(text('Vos fonds sont en séquestre'), findsOneWidget);
      expect(text('540,00 €'), findsOneWidget);
      expect(
        text(
          'Protégés dans 3 paiements : les créateurs ne sont payés qu’après votre validation.',
        ),
        findsOneWidget,
      );
    });

    testWidgets('pas de fonds en séquestre : pas de bandeau', (tester) async {
      final (server, _, _) = brandHome(home: FakeBrandHomeBackend.emptyHome());
      await open(tester, server);

      expect(text('Vos fonds sont en séquestre'), findsNothing);
    });

    testWidgets('offre du moment : commission appliquée et standard', (
      tester,
    ) async {
      final (server, _, _) = brandHome();
      await open(tester, server);

      expect(text('Offre du moment'), findsOneWidget);
      expect(text('Commission appliquée'), findsWidgets);
      expect(text('Commission standard'), findsOneWidget);
    });
  });

  group('Campagne en cours', () {
    testWidgets('progression, vues, ROI et alerte de budget du serveur', (
      tester,
    ) async {
      final (server, _, _) = brandHome();
      await open(tester, server);

      expect(text('Campagne en cours'), findsOneWidget);
      expect(text('Lancement été'), findsWidgets);
      expect(text('2 contenus livrés sur 3'), findsWidgets);
      expect(text('30 000'), findsOneWidget);
      expect(text('50 %'), findsOneWidget);
      expect(
        text('Attention : 83 % du budget est déjà engagé.'),
        findsOneWidget,
      );
    });

    testWidgets('sans alerte ni mesure : ni alerte ni faux ROI', (
      tester,
    ) async {
      final home = FakeBrandHomeBackend.defaultHome();
      (home['liveCampaign']! as Map<String, Object?>)
        ..['budgetAlert'] = false
        ..['committedPercent'] = 40
        ..['creatorsReporting'] = 0
        ..['views'] = 0
        ..remove('roi')
        ..remove('engagementRate');
      home.remove('bestContent');
      final (server, _, _) = brandHome(home: home);
      await open(tester, server);

      expect(text('Attention'), findsNothing);
      expect(text('Pas encore de mesure'), findsOneWidget);
      expect(text('Meilleur contenu du moment'), findsNothing);
    });

    testWidgets('meilleur contenu : créateur et vues du serveur', (
      tester,
    ) async {
      final (server, _, _) = brandHome();
      await open(tester, server);

      expect(text('Meilleur contenu du moment'), findsOneWidget);
      expect(text('20 000 vues'), findsOneWidget);
      expect(text('Par Léa Martin'), findsOneWidget);
    });

    testWidgets('aucune campagne en cours : la section n’apparaît pas', (
      tester,
    ) async {
      final (server, _, _) = brandHome(home: FakeBrandHomeBackend.emptyHome());
      await open(tester, server);

      expect(text('Campagne en cours'), findsNothing);
    });
  });

  group('Inspiration', () {
    testWidgets('créateurs recommandés avec le cœur favori', (tester) async {
      final (server, _, collections) = brandHome();
      await open(tester, server);

      expect(text('Créateurs pour vous'), findsOneWidget);
      expect(text('Créateur 2'), findsWidgets);
      expect(find.byTooltip('Ajouter aux favoris'), findsWidgets);
      expect(collections.favorites, isEmpty);

      await tapFar(tester, find.byTooltip('Ajouter aux favoris').first);

      expect(collections.favorites, isNotEmpty);
    });

    testWidgets('« Reprendre » : derniers profils consultés', (tester) async {
      final (server, _, collections) = brandHome();
      collections.viewed.addAll(['c1']);
      await open(tester, server);

      expect(text('Reprendre où vous étiez'), findsOneWidget);
      expect(text('Derniers profils consultés'), findsOneWidget);
    });

    testWidgets('rien à reprendre : pas de section', (tester) async {
      final (server, _, collections) = brandHome();
      collections.viewed.clear();
      await open(tester, server);

      expect(text('Reprendre où vous étiez'), findsNothing);
    });

    testWidgets('départ rapide : ouvre un brief avec le type déjà choisi', (
      tester,
    ) async {
      final (server, _, _) = brandHome();
      await open(tester, server);

      await tapFar(tester, label('Photo').last);

      // le type « Shooting mode » (t1) est préchoisi : on est dans l'assistant
      expect(text('Catalogue'), findsNothing);
      expect(text('Nouvelle production'), findsWidgets);
    });

    testWidgets('départ rapide sans type connu : ouvre le catalogue', (
      tester,
    ) async {
      final (server, _, _) = brandHome();
      await open(tester, server);

      await tapFar(tester, label('Vidéo').last);

      expect(text('Catalogue'), findsWidgets);
    });
  });

  group('Résilience', () {
    testWidgets('synthèse en erreur : l’accueil reste utilisable', (
      tester,
    ) async {
      final (server, backend, _) = brandHome();
      backend.failure = problem(500, 'INTERNAL');
      await open(tester, server);

      expect(text('À faire aujourd’hui'), findsNothing);
      expect(text('Campagne en cours'), findsNothing);
      expect(text('Que voulez-vous produire ?'), findsOneWidget);
      expect(text('Nouvelle production'), findsWidgets);
    });
  });

  group('Accessibilité', () {
    testWidgets('texte à 200 % : aucun débordement', (tester) async {
      final (server, _, _) = brandHome();
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

      await open(tester, server);

      expect(tester.takeException(), isNull);
    });

    testWidgets('arabe (droite à gauche) à 150 % : aucun débordement', (
      tester,
    ) async {
      final (server, _, _) = brandHome();
      final prefs = MemoryPreferencesStore()..data['yougc.language'] = 'ar';
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

      await openAt(
        tester,
        server,
        '/brand',
        overrides: [
          preferencesStoreProvider.overrideWithValue(prefs),
          homeClockProvider.overrideWithValue(() => now),
        ],
      );

      expect(tester.takeException(), isNull);
      expect(text('المطلوب اليوم'), findsOneWidget);
    });

    testWidgets('petit écran (320 dp) : aucun débordement', (tester) async {
      final (server, _, _) = brandHome();
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await open(tester, server);

      expect(tester.takeException(), isNull);
    });

    testWidgets('cibles de 48 dp et contrôles nommés', (tester) async {
      final (server, _, _) = brandHome();
      final semantics = tester.ensureSemantics();

      await open(tester, server);

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      semantics.dispose();
    });
  });
}
