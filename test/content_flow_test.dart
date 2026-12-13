import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/app/router.dart';
import 'package:yougc/core/preferences/app_preferences.dart';

import 'helpers/content_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/pump_yougc.dart';
import 'helpers/ui_helpers.dart';

void main() {
  Future<YouGcHarness> visitor(
    WidgetTester tester,
    FakeServer server, {
    String language = 'fr',
    bool landing = true,
  }) => pumpYouGc(
    tester,
    server: server,
    language: language,
    overrides: [landingFirstProvider.overrideWithValue(landing)],
  );

  group('visiteur sans compte', () {
    testWidgets('arrive sur l’accueil public avec métiers et ressources', (
      tester,
    ) async {
      final (server, _) = visitorContent();
      await visitor(tester, server);

      expect(text('Trouvez le bon créateur en 24 h'), findsOneWidget);
      expect(find.text('Photographe'), findsOneWidget);
      expect(text('Écrire un bon brief'), findsOneWidget);
      expect(text('Les cinq éléments d’un brief clair.'), findsOneWidget);
    });

    testWidgets('sans l’accueil d’abord (mobile) : la connexion', (
      tester,
    ) async {
      final (server, _) = visitorContent();
      await visitor(tester, server, landing: false);

      expect(text('Se connecter'), findsWidgets);
      expect(text('Trouvez le bon créateur en 24 h'), findsNothing);
    });

    testWidgets('ouvre une page de métier puis s’inscrit', (tester) async {
      final (server, _) = visitorContent();
      final h = await visitor(tester, server);

      // La page est longue : on la fait défiler, on laisse la mise en page se
      // refaire, puis on touche (la carte du métier est en bas).
      await tester.ensureVisible(find.text('Photographe'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Photographe'));
      await tester.pumpAndSettle();
      expect(text('Des images qui vendent.'), findsOneWidget);
      expect(text('Un paragraphe.'), findsOneWidget);
      expect(text('un point'), findsOneWidget);

      await tapLabel(tester, 'Créer un compte');
      expect(h.container.read(routerProvider).state.uri.path, '/register');
    });

    testWidgets('lit un texte légal depuis le formulaire d’inscription', (
      tester,
    ) async {
      final (server, _) = visitorContent();
      final h = await visitor(tester, server);
      h.go('/register');
      await h.settle();

      await tapLabel(tester, 'Conditions d’utilisation');
      expect(text('Un paragraphe.'), findsOneWidget);
      expect(h.container.read(routerProvider).state.uri.path, '/legal/TERMS');
    });

    testWidgets('l’aide : une réponse s’ouvre, les catégories filtrent', (
      tester,
    ) async {
      final (server, _) = visitorContent();
      final h = await visitor(tester, server);
      h.go('/help');
      await h.settle();

      expect(text('Comment fonctionne le séquestre ?'), findsOneWidget);
      expect(text('Comment être vérifié ?'), findsOneWidget);
      expect(text('Les fonds restent bloqués'), findsNothing);

      await tapLabel(tester, 'Comment fonctionne le séquestre ?');
      expect(text('Les fonds restent bloqués'), findsOneWidget);

      await tapLabel(tester, 'Créateurs');
      expect(text('Comment fonctionne le séquestre ?'), findsNothing);
      expect(text('Comment être vérifié ?'), findsOneWidget);
    });

    testWidgets('une langue sans traduction : le français et un avis', (
      tester,
    ) async {
      final (server, _) = visitorContent();
      final h = await visitor(tester, server, language: 'en');
      h.go('/legal/TERMS');
      await h.settle();

      expect(text('Conditions d’utilisation'), findsWidgets);
      expect(
        text('This text is not available in your language yet'),
        findsOneWidget,
      );
    });

    testWidgets('une page traduite : pas d’avis', (tester) async {
      final (server, _) = visitorContent();
      final h = await visitor(tester, server, language: 'en');
      h.go('/resources/write-a-good-brief');
      await h.settle();

      expect(text('Write a good brief'), findsWidgets);
      expect(text('This text is not available'), findsNothing);
    });

    testWidgets('page absente : erreur avec Réessayer', (tester) async {
      final (server, _) = visitorContent();
      final h = await visitor(tester, server);
      h.go('/resources/inconnue');
      await h.settle();

      expect(text('Réessayer'), findsOneWidget);
    });
  });

  group('connecté', () {
    testWidgets('un utilisateur connecté lit l’aide depuis les réglages', (
      tester,
    ) async {
      final (server, _) = visitorContent();
      final h = await openAt(
        tester,
        server,
        '/settings',
        overrides: [
          landingFirstProvider.overrideWithValue(true),
          preferencesStoreProvider.overrideWithValue(MemoryPreferencesStore()),
        ],
      );

      await tapLabel(tester, 'Aide et informations légales');
      expect(text('Comment fonctionne le séquestre ?'), findsOneWidget);
      expect(h.container.read(routerProvider).state.uri.path, '/help');
    });
  });

  group('administration', () {
    testWidgets('liste les pages, brouillons compris', (tester) async {
      final (server, backend) = adminContent();
      backend.pages.add(
        contentJson(
          'ARTICLE',
          'brouillon',
          'fr',
          'Un brouillon',
          published: false,
        ),
      );
      await openAt(tester, server, '/admin/content');

      expect(text('Un brouillon'), findsOneWidget);
      expect(text('Brouillon'), findsWidgets);
      expect(text('Conditions d’utilisation'), findsOneWidget);
    });

    testWidgets('crée une page : le corps part tel que saisi', (tester) async {
      final (server, backend) = adminContent();
      final h = await openAt(tester, server, '/admin/content/new');

      await h.type('Identifiant court', 'ma-page');
      await h.type('Titre', 'Ma page');
      await h.type('Texte', '## Titre\n\nCorps.');
      await tapLabel(tester, 'Enregistrer');

      expect(backend.created, hasLength(1));
      expect(backend.created.single['slug'], 'ma-page');
      expect(backend.created.single['kind'], 'FAQ');
      expect(backend.created.single['language'], 'fr');
      expect(backend.created.single['body'], '## Titre\n\nCorps.');
      expect(h.container.read(routerProvider).state.uri.path, '/admin/content');
    });

    testWidgets('refus du serveur (doublon) : message sous le formulaire', (
      tester,
    ) async {
      final (server, backend) = adminContent();
      backend.writeFailure = problem(409, 'CONTENT_ALREADY_EXISTS');
      final h = await openAt(tester, server, '/admin/content/new');

      await h.type('Identifiant court', 'ma-page');
      await h.type('Titre', 'Ma page');
      await h.type('Texte', 'Corps');
      await tapLabel(tester, 'Enregistrer');

      expect(text('Une page existe déjà'), findsOneWidget);
      expect(
        h.container.read(routerProvider).state.uri.path,
        '/admin/content/new',
      );
    });

    testWidgets('supprime après confirmation', (tester) async {
      final (server, backend) = adminContent();
      await openAt(tester, server, '/admin/content');

      await tapLabel(tester, 'Supprimer', first: true);
      expect(backend.deleted, isEmpty);
      await tapLabel(tester, 'Supprimer');

      expect(backend.deleted, hasLength(1));
    });

    testWidgets('un non-administrateur ne l’atteint pas', (tester) async {
      final (server, _) = visitorContent();
      final h = await openAt(tester, server, '/admin/content');

      expect(h.container.read(routerProvider).state.uri.path, '/brand');
    });
  });
}
