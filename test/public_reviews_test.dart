import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/core/preferences/app_preferences.dart';

import 'helpers/fakes.dart';
import 'helpers/review_fixtures.dart';
import 'helpers/ui_helpers.dart';

void main() {
  group('avis publics — lecture', () {
    testWidgets('liste les avis avec la réponse déjà publiée', (tester) async {
      final (server, _) = brandReviews([
        publicReview(id: 'r1', reply: 'Merci !'),
      ]);
      await openAt(tester, server, '/creators/c1');

      expect(text('Avis'), findsOneWidget);
      expect(text('Très pro'), findsOneWidget);
      expect(text('Marque Atlas'), findsOneWidget);
      expect(text('Merci !'), findsOneWidget);
      expect(text('Répondre'), findsNothing);
    });

    testWidgets('sans avis : message vide', (tester) async {
      final (server, _) = brandReviews([]);
      await openAt(tester, server, '/creators/c1');

      expect(text("Aucun avis pour l'instant"), findsOneWidget);
    });

    testWidgets('« Voir plus » charge la page suivante', (tester) async {
      final (server, _) = brandReviews([
        for (var i = 1; i <= 3; i++)
          publicReview(id: 'r$i', comment: 'Avis numéro $i'),
      ]);
      await openAt(tester, server, '/creators/c1');
      expect(text('Avis numéro 3'), findsNothing);

      await tapLabel(tester, "Voir plus d'avis");

      expect(text('Avis numéro 3'), findsOneWidget);
      expect(text("Voir plus d'avis"), findsNothing);
    });

    testWidgets('erreur : réessayer relit la liste', (tester) async {
      final (server, backend) = brandReviews([publicReview(id: 'r1')]);
      backend.reviewsFailure = problem(500, 'INTERNAL');
      await openAt(tester, server, '/creators/c1');
      expect(text('Très pro'), findsNothing);

      backend.reviewsFailure = null;
      await tapLabel(tester, 'Réessayer');

      expect(text('Très pro'), findsOneWidget);
    });
  });

  group('avis publics — réponse', () {
    testWidgets('le bouton n’apparaît que si le serveur l’autorise', (
      tester,
    ) async {
      final (server, _) = brandReviews([
        publicReview(id: 'r1', canReply: true),
        publicReview(id: 'r2', comment: 'Autre'),
      ]);
      await openAt(tester, server, '/creators/c1');

      expect(text('Répondre'), findsOneWidget);
    });

    testWidgets('répondre publie, puis relit l’avis', (tester) async {
      final (server, backend) = brandReviews([
        publicReview(id: 'r1', canReply: true),
      ]);
      final h = await openAt(tester, server, '/creators/c1');

      await tapLabel(tester, 'Répondre');
      await h.type('Votre réponse', 'Merci pour votre confiance');
      await tester.pump();
      await tapLabel(tester, 'Publier la réponse');

      expect(backend.replies, [('r1', 'Merci pour votre confiance')]);
      expect(text('Merci pour votre confiance'), findsOneWidget);
      expect(text('Répondre'), findsNothing);
    });

    testWidgets('déjà répondu côté serveur : message localisé', (tester) async {
      final (server, backend) = brandReviews([
        publicReview(id: 'r1', canReply: true),
      ]);
      backend.replyFailure = problem(409, 'REVIEW_ALREADY_REPLIED');
      final h = await openAt(tester, server, '/creators/c1');

      await tapLabel(tester, 'Répondre');
      await h.type('Votre réponse', 'Merci');
      await tester.pump();
      await tapLabel(tester, 'Publier la réponse');

      expect(text('Vous avez déjà répondu à cet avis.'), findsWidgets);
    });
  });

  group('avis publics — accessibilité', () {
    final list = [
      publicReview(id: 'r1', canReply: true, comment: 'Très pro ' * 12),
      publicReview(id: 'r2', reply: 'Merci ' * 12),
      publicReview(id: 'r3'),
    ];

    testWidgets('texte à 200 % : aucun débordement', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final (server, _) = brandReviews(list);
      await openAt(tester, server, '/creators/c1');
      expect(tester.takeException(), isNull);
    });

    testWidgets('arabe à 150 % : aucun débordement', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final prefs = MemoryPreferencesStore()..data['yougc.language'] = 'ar';
      final (server, _) = brandReviews(list);
      await openAt(
        tester,
        server,
        '/creators/c1',
        overrides: [preferencesStoreProvider.overrideWithValue(prefs)],
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('cibles tactiles et libellés', (tester) async {
      final semantics = tester.ensureSemantics();
      final (server, _) = brandReviews(list);
      await openAt(tester, server, '/creators/c1');
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      semantics.dispose();
    });
  });
}
