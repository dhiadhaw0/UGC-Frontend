import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/preferences/app_preferences.dart';

import 'helpers/admin_home_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/pump_yougc.dart';
import 'helpers/ui_helpers.dart';

/// Accueil de l'administrateur par rôle : chaque rôle voit ses blocs, le super
/// administrateur garde le tableau général et ses alertes ; tous voient les
/// courbes. Tout vient du serveur ; une réponse en erreur ramène au tableau
/// général sans bloquer l'écran.
void main() {
  Future<void> open(WidgetTester tester, FakeServer server) =>
      openAt(tester, server, '/admin');

  group('super administrateur', () {
    testWidgets('alertes, tableau général et courbes', (tester) async {
      final (server, _, _) = adminHome(FakeAdminHomeBackend.superView());
      await open(tester, server);

      expect(text('À surveiller'), findsOneWidget);
      expect(text('Retraits en attente'), findsOneWidget);
      expect(text('Litiges ouverts depuis plus de 48 h'), findsOneWidget);
      expect(text('Fichiers en erreur d’analyse'), findsOneWidget);
      // le tableau général est toujours là
      expect(text('Fonds en séquestre'), findsOneWidget);
      expect(text('2 400,00 €'), findsOneWidget);
      // courbes
      expect(text('Croissance (30 jours)'), findsOneWidget);
      expect(text('2 marques · 32 créateurs'), findsOneWidget);
      expect(text('Volume de paiements (EUR)'), findsOneWidget);
      expect(text('Pic : 1 500,00 € · Aujourd’hui : 200,00 €'), findsOneWidget);
    });

    testWidgets('aucune alerte : un message plutôt que des zéros', (
      tester,
    ) async {
      final view = FakeAdminHomeBackend.superView()
        ..['alerts'] = {
          'withdrawalsPending': 0,
          'disputesOver48h': 0,
          'filesScanStuck': 0,
          'filesScanError': 0,
          'ledgerUnbalanced': 0,
        };
      final (server, _, _) = adminHome(view);
      await open(tester, server);

      expect(text('Aucune alerte pour le moment.'), findsOneWidget);
      expect(text('Retraits en attente'), findsNothing);
    });

    testWidgets('classements : noms et activité du serveur', (tester) async {
      final (server, _, _) = adminHome(FakeAdminHomeBackend.superView());
      await open(tester, server);

      expect(text('Top marques'), findsOneWidget);
      expect(text('Atelier Acme'), findsOneWidget);
      expect(text('4 paiements'), findsOneWidget);
      expect(text('1 paiement'), findsOneWidget);
      expect(text('Top créateurs'), findsOneWidget);
      expect(text('Lina Photo'), findsOneWidget);
      expect(text('3 parts libérées'), findsOneWidget);
    });

    testWidgets('aucun paiement sur 30 jours : message, pas de courbe', (
      tester,
    ) async {
      final view = FakeAdminHomeBackend.superView()
        ..['growth'] = FakeAdminHomeBackend.growth(withVolume: false);
      final (server, _, _) = adminHome(view);
      await open(tester, server);

      expect(text('Aucun paiement encaissé sur 30 jours.'), findsOneWidget);
      expect(text('Volume de paiements'), findsNothing);
    });
  });

  group('finance', () {
    testWidgets('séquestre par devise, retraits, documents, remboursements', (
      tester,
    ) async {
      final (server, _, _) = adminHome(FakeAdminHomeBackend.financeView());
      await open(tester, server);

      expect(text('Finance'), findsWidgets);
      // une carte par devise : jamais de somme entre devises
      expect(text('En séquestre'), findsNWidgets(2));
      expect(text('1 960,00 €'), findsOneWidget);
      expect(text('450,500'), findsOneWidget);
      expect(text('Retraits à payer'), findsOneWidget);
      expect(text('Total à virer'), findsOneWidget);
      expect(text('80,00 €'), findsOneWidget);
      expect(text('120,250'), findsOneWidget);
      expect(text('Factures de commission'), findsOneWidget);
      expect(text('Certificats de retenue'), findsOneWidget);
      expect(text('Remboursements (30 jours)'), findsOneWidget);
      expect(text('1 remboursement'), findsOneWidget);
      expect(text('40,00 €'), findsOneWidget);
    });

    testWidgets('rapprochement concordant : « Tout concorde »', (tester) async {
      final (server, _, _) = adminHome(FakeAdminHomeBackend.financeView());
      await open(tester, server);

      expect(text('Rapprochement'), findsOneWidget);
      expect(text('Tout concorde'), findsOneWidget);
      expect(
        text('Grand livre équilibré pour chaque paiement'),
        findsOneWidget,
      );
      // l'écran dit qu'il ne compare pas au prestataire de paiement
      expect(text('Ils ne comparent pas la plateforme'), findsOneWidget);
    });

    testWidgets('rapprochement en écart : le contrôle et l’écart par devise', (
      tester,
    ) async {
      final (server, _, _) = adminHome(
        FakeAdminHomeBackend.financeView(consistent: false),
      );
      await open(tester, server);

      expect(text('À vérifier'), findsOneWidget);
      expect(text('Tout concorde'), findsNothing);
      expect(
        text('Séquestre du grand livre = parts en attente'),
        findsOneWidget,
      );
      expect(text('1 en écart'), findsOneWidget);
      expect(text('30,00 €'), findsOneWidget);
    });

    testWidgets('pas de blocs des autres rôles ni du tableau général', (
      tester,
    ) async {
      final (server, _, _) = adminHome(FakeAdminHomeBackend.financeView());
      await open(tester, server);

      expect(text('À surveiller'), findsNothing);
      expect(text('Modération'), findsNothing);
      expect(text('Fonds en séquestre'), findsNothing);
      expect(text('Croissance (30 jours)'), findsOneWidget);
    });
  });

  group('modération', () {
    testWidgets('créateurs en attente, signalements, suspensions, litiges', (
      tester,
    ) async {
      final (server, _, _) = adminHome(FakeAdminHomeBackend.moderationView());
      await open(tester, server);

      expect(text('Modération'), findsWidgets);
      expect(text('Créateurs en attente'), findsOneWidget);
      expect(text('Signalements ouverts'), findsOneWidget);
      expect(text('Comptes suspendus (7 jours)'), findsOneWidget);
      expect(text('Litiges ouverts'), findsOneWidget);
      expect(text('Vérifier par lot'), findsOneWidget);
    });

    testWidgets('« Vérifier par lot » ouvre la file des créateurs', (
      tester,
    ) async {
      final (server, _, _) = adminHome(FakeAdminHomeBackend.moderationView());
      await open(tester, server);

      await tapLabel(tester, 'Vérifier par lot');

      expect(text('Inès Martin'), findsOneWidget);
    });

    testWidgets('rien à valider : pas de bouton de lot', (tester) async {
      final (server, _, _) = adminHome(
        FakeAdminHomeBackend.moderationView(pending: 0),
      );
      await open(tester, server);

      expect(text('Vérifier par lot'), findsNothing);
    });
  });

  group('support', () {
    testWidgets('tickets, médiations et délai moyen de première réponse', (
      tester,
    ) async {
      final (server, _, _) = adminHome(FakeAdminHomeBackend.supportView());
      await open(tester, server);

      expect(text('Tickets sans réponse'), findsOneWidget);
      expect(text('Médiations ouvertes'), findsOneWidget);
      expect(text('Première réponse en moyenne'), findsOneWidget);
      expect(text('4,5 h'), findsOneWidget);
      expect(text('sur 12 tickets des 30 derniers jours'), findsOneWidget);
    });

    testWidgets('aucun ticket répondu : pas de moyenne inventée', (
      tester,
    ) async {
      final (server, _, _) = adminHome(
        FakeAdminHomeBackend.supportView(measured: false),
      );
      await open(tester, server);

      expect(text('Pas encore de réponse à mesurer.'), findsOneWidget);
      expect(text(' h'), findsNothing);
    });
  });

  group('résilience', () {
    testWidgets('accueil de rôle en erreur : le tableau général reste', (
      tester,
    ) async {
      final (server, backend, _) = adminHome(FakeAdminHomeBackend.superView());
      backend.failure = problem(500, 'INTERNAL');
      await open(tester, server);

      expect(text('Fonds en séquestre'), findsOneWidget);
      expect(text('À surveiller'), findsNothing);
      expect(text('Croissance (30 jours)'), findsNothing);
    });
  });

  group('accessibilité', () {
    for (final entry in {
      'super': FakeAdminHomeBackend.superView,
      'finance': FakeAdminHomeBackend.financeView,
      'support': FakeAdminHomeBackend.supportView,
    }.entries) {
      testWidgets('${entry.key} : texte à 200 %, aucun débordement', (
        tester,
      ) async {
        final (server, _, _) = adminHome(entry.value());
        tester.platformDispatcher.textScaleFactorTestValue = 2;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

        await open(tester, server);

        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('arabe (droite à gauche) à 150 % : aucun débordement', (
      tester,
    ) async {
      final (server, _, _) = adminHome(FakeAdminHomeBackend.financeView());
      final prefs = MemoryPreferencesStore()..data['yougc.language'] = 'ar';
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

      await openAt(
        tester,
        server,
        '/admin',
        overrides: [preferencesStoreProvider.overrideWithValue(prefs)],
      );

      expect(tester.takeException(), isNull);
      expect(text('المطابقة'), findsOneWidget);
    });

    testWidgets('petit écran (320 dp) : aucun débordement', (tester) async {
      final (server, _, _) = adminHome(FakeAdminHomeBackend.financeView());
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await open(tester, server);

      expect(tester.takeException(), isNull);
    });

    testWidgets('cibles de 48 dp et contrôles nommés', (tester) async {
      final (server, _, _) = adminHome(FakeAdminHomeBackend.moderationView());
      final semantics = tester.ensureSemantics();

      await open(tester, server);

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      semantics.dispose();
    });
  });
}
