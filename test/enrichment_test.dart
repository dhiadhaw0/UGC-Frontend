import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/preferences/app_preferences.dart';

import 'helpers/enrichment_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/ui_helpers.dart';

void main() {
  final rich = enrichmentJson(
    skills: ['Montage', 'Photoshop'],
    languages: ['ar', 'fr'],
    sectors: ['FASHION', 'FOOD'],
    video: 'https://video.test/intro',
    turnaround: 7,
    certifications: [
      {'id': 'k1', 'name': 'Adobe Certified', 'issuer': 'Adobe', 'year': 2024},
    ],
    caseStudies: [caseStudyJson('s1', 'Lancement Atlas')],
    stats: {
      'completedBookings': 8,
      'finishedBookings': 8,
      'successPercent': 100,
      'respondedInvitations': 6,
      'avgResponseHours': 3,
    },
    badges: ['VERIFIED', 'TOP_CREATOR', 'FAST_RESPONDER'],
  );

  group('profil enrichi — page publique', () {
    testWidgets('affiche badges, chiffres du serveur et références', (
      tester,
    ) async {
      final (server, _) = brandEnrichment(initial: rich);
      await openAt(tester, server, '/creators/c1');

      expect(text('Vérifié'), findsOneWidget);
      expect(text('Top créateur'), findsOneWidget);
      expect(text('Répond vite'), findsOneWidget);
      expect(text('Fiable'), findsNothing);
      expect(text('Taux de réussite : 100 %'), findsOneWidget);
      expect(text('Temps de réponse moyen : 3 heures'), findsOneWidget);
      expect(text('8 missions terminées'), findsOneWidget);
      expect(text('Délai habituel : 7 jours'), findsOneWidget);
      expect(text('Photoshop'), findsOneWidget);
      expect(text('Arabe'), findsOneWidget);
      expect(text('Mode'), findsOneWidget);
      expect(text('Voir la vidéo de présentation'), findsOneWidget);
      expect(text('Adobe Certified'), findsOneWidget);
      expect(text('Adobe · 2024'), findsOneWidget);
      expect(text('Lancement Atlas'), findsOneWidget);
      expect(text('Client : Atlas'), findsOneWidget);
      expect(text('+40 % de ventes'), findsOneWidget);
    });

    testWidgets('sans historique : pas de chiffre inventé', (tester) async {
      final (server, _) = brandEnrichment();
      await openAt(tester, server, '/creators/c1');

      expect(text("Pas encore d'historique de missions."), findsOneWidget);
      expect(text('Taux de réussite : 0 %'), findsNothing);
    });

    testWidgets('erreur : « Réessayer » relit le profil enrichi', (
      tester,
    ) async {
      final (server, backend) = brandEnrichment(initial: rich);
      backend.readFailure = problem(500, 'INTERNAL');
      await openAt(tester, server, '/creators/c1');
      expect(text('Photoshop'), findsNothing);

      backend.readFailure = null;
      await tapLabel(tester, 'Réessayer');

      expect(text('Photoshop'), findsOneWidget);
    });
  });

  group('profil enrichi — édition par le créateur', () {
    testWidgets('enregistre compétences, langues, secteurs et délai', (
      tester,
    ) async {
      final (server, backend) = creatorEnrichment();
      final h = await openAt(tester, server, '/creator/me/enrichment');

      await h.type('Compétences', 'Montage, Photoshop');
      await tester.pump();
      await tapChip(tester, 'Arabe');
      await tapChip(tester, 'Mode');
      await h.type('Délai habituel (jours) (facultatif)', '5');
      await tester.pump();
      await tapLabel(tester, 'Enregistrer');

      final sent = backend.saved.single;
      expect(sent['skills'], ['Montage', 'Photoshop']);
      expect(sent['languages'], ['ar']);
      expect(sent['sectors'], ['FASHION']);
      expect(sent['turnaroundDays'], 5);
    });

    testWidgets('un lien de vidéo invalide est refusé avant l’envoi', (
      tester,
    ) async {
      final (server, backend) = creatorEnrichment();
      final h = await openAt(tester, server, '/creator/me/enrichment');

      await h.type('Vidéo de présentation (lien) (facultatif)', 'pas un lien');
      await tester.pump();
      await tapLabel(tester, 'Enregistrer');

      expect(backend.saved, isEmpty);
    });

    testWidgets('ajoute puis retire une certification', (tester) async {
      final (server, backend) = creatorEnrichment();
      final h = await openAt(tester, server, '/creator/me/enrichment');

      await tapLabel(tester, 'Ajouter une certification');
      await h.type('Nom de la certification', 'Google Ads');
      await tester.pump();
      await tapLabel(tester, 'Ajouter');

      expect(text('Google Ads'), findsOneWidget);
      expect(
        server.requests.where(
          (r) => r.method == 'POST' && r.path.endsWith('/certifications'),
        ),
        hasLength(1),
      );

      await tester.tap(find.byTooltip('Supprimer'));
      await tester.pumpAndSettle();
      await tapLabel(tester, 'Supprimer');

      expect(backend.deleted, ['k2']);
      expect(text('Google Ads'), findsNothing);
    });

    testWidgets('limite atteinte : le message du serveur s’affiche', (
      tester,
    ) async {
      final (server, backend) = creatorEnrichment(
        initial: enrichmentJson(caseStudies: [caseStudyJson('s1', 'Cas 1')]),
      );
      backend.writeFailure = problem(422, 'CASE_STUDY_LIMIT_REACHED');
      final h = await openAt(tester, server, '/creator/me/enrichment');

      await tapLabel(tester, 'Ajouter une étude de cas');
      await h.type('Titre', 'Encore un cas');
      await tester.pump();
      await tapLabel(tester, 'Ajouter');

      expect(
        text('Vous avez atteint le maximum de 10 études de cas.'),
        findsOneWidget,
      );
    });
  });

  group('profil enrichi — accessibilité', () {
    for (final (name, path, creator) in [
      ('page publique', '/creators/c1', false),
      ('édition', '/creator/me/enrichment', true),
    ]) {
      testWidgets('$name : texte à 200 %', (tester) async {
        tester.platformDispatcher.textScaleFactorTestValue = 2;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        final (server, _) = creator
            ? creatorEnrichment(initial: rich)
            : brandEnrichment(initial: rich);
        await openAt(tester, server, path);
        expect(tester.takeException(), isNull);
      });

      testWidgets('$name : arabe à 150 %', (tester) async {
        tester.platformDispatcher.textScaleFactorTestValue = 1.5;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        final prefs = MemoryPreferencesStore()..data['yougc.language'] = 'ar';
        final (server, _) = creator
            ? creatorEnrichment(initial: rich)
            : brandEnrichment(initial: rich);
        await openAt(
          tester,
          server,
          path,
          overrides: [preferencesStoreProvider.overrideWithValue(prefs)],
        );
        expect(tester.takeException(), isNull);
      });

      testWidgets('$name : cibles tactiles et libellés', (tester) async {
        final semantics = tester.ensureSemantics();
        final (server, _) = creator
            ? creatorEnrichment(initial: rich)
            : brandEnrichment(initial: rich);
        await openAt(tester, server, path);
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        semantics.dispose();
      });
    }
  });
}

/// Touche une puce de filtre (le libellé existe parfois ailleurs).
Future<void> tapChip(WidgetTester tester, String label) async {
  final chip = find.widgetWithText(FilterChip, label);
  await tester.ensureVisible(chip);
  await tester.tap(chip);
  await tester.pump();
}
