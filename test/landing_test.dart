import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/router.dart';

import 'helpers/fakes.dart';
import 'helpers/landing_fixtures.dart';
import 'helpers/pump_yougc.dart';
import 'helpers/ui_helpers.dart';

void main() {
  Future<YouGcHarness> visit(
    WidgetTester tester,
    FakeServer server, {
    String language = 'fr',
  }) => pumpYouGc(
    tester,
    server: server,
    language: language,
    overrides: [landingFirstProvider.overrideWithValue(true)],
  );

  // Pour un élément loin dans la page : on le rend visible, on laisse la mise
  // en page se refaire, puis on touche.
  Future<void> tapFar(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  group('héros', () {
    testWidgets('promesse et deux entrées, connexion en haut', (tester) async {
      final (server, _, _) = landingVisitor();
      await visit(tester, server);

      expect(text('Trouvez le bon créateur en 24 h'), findsOneWidget);
      expect(text('Je suis une marque'), findsWidgets);
      expect(text('Je suis un créateur'), findsWidgets);
      expect(text('Se connecter'), findsWidgets);
    });

    testWidgets('« Je suis un créateur » ouvre l’inscription créateur', (
      tester,
    ) async {
      final (server, _, _) = landingVisitor();
      final h = await visit(tester, server);

      await tapLabel(tester, 'Je suis un créateur', first: true);

      final uri = h.container.read(routerProvider).state.uri;
      expect(uri.path, '/register');
      expect(uri.queryParameters['type'], 'creator');
      expect(text("Nom d'affichage"), findsOneWidget);
    });

    testWidgets('« Je suis une marque » ouvre l’inscription marque', (
      tester,
    ) async {
      final (server, _, _) = landingVisitor();
      final h = await visit(tester, server);

      await tapLabel(tester, 'Je suis une marque', first: true);

      final uri = h.container.read(routerProvider).state.uri;
      expect(uri.queryParameters['type'], 'brand');
      expect(text("Nom de l'entreprise"), findsOneWidget);
    });

    testWidgets('un type inconnu garde « marque »', (tester) async {
      final (server, _, _) = landingVisitor();
      final h = await visit(tester, server);
      h.go('/register?type=admin');
      await h.settle();

      expect(text("Nom de l'entreprise"), findsOneWidget);
    });

    testWidgets('sans l’accueil d’abord (mobile) : la connexion', (
      tester,
    ) async {
      final (server, _, _) = landingVisitor();
      await pumpYouGc(
        tester,
        server: server,
        overrides: [landingFirstProvider.overrideWithValue(false)],
      );

      expect(text('Trouvez le bon créateur en 24 h'), findsNothing);
    });
  });

  group('chiffres de confiance', () {
    testWidgets('créateurs, projets et fonds, tels que le serveur les donne', (
      tester,
    ) async {
      final (server, _, _) = landingVisitor(
        stats: statsJson(funds: [('EUR', 48250), ('TND', 1200.5)]),
      );
      await visit(tester, server);

      expect(text('128'), findsOneWidget);
      expect(text('créateurs vérifiés'), findsOneWidget);
      expect(text('342'), findsOneWidget);
      expect(text('projets livrés'), findsOneWidget);
      expect(text('48 250,00 €'), findsOneWidget);
      // une ligne par devise, jamais de somme entre devises
      expect(text('1 200,500'), findsOneWidget);
      expect(text('passés par le séquestre'), findsNWidgets(2));
    });

    testWidgets('le singulier est accordé', (tester) async {
      final (server, _, _) = landingVisitor(
        stats: statsJson(creators: 1, projects: 1, funds: []),
      );
      await visit(tester, server);

      expect(text('créateur vérifié'), findsOneWidget);
      expect(text('projet livré'), findsOneWidget);
    });

    testWidgets('une valeur absente n’est pas affichée', (tester) async {
      final (server, _, _) = landingVisitor(
        stats: statsJson(creators: null, projects: 12, funds: []),
      );
      await visit(tester, server);

      expect(text('projets livrés'), findsOneWidget);
      expect(text('créateurs vérifiés'), findsNothing);
      expect(text('passés par le séquestre'), findsNothing);
    });

    testWidgets('plateforme vide ou lecture en échec : section absente', (
      tester,
    ) async {
      final (server, _, _) = landingVisitor(
        stats: statsJson(creators: null, projects: null, funds: []),
      );
      await visit(tester, server);
      expect(text('La confiance, en chiffres'), findsNothing);
      expect(text('Trouvez le bon créateur en 24 h'), findsOneWidget);
    });

    testWidgets('serveur muet : l’accueil reste complet, sans erreur', (
      tester,
    ) async {
      final (server, _, _) = landingVisitor();
      await visit(tester, server);

      expect(text('La confiance, en chiffres'), findsNothing);
      expect(text('Comment ça marche'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  group('témoignages', () {
    testWidgets('affiche citation, nom et fonction', (tester) async {
      final (server, _, _) = landingVisitor(
        testimonials: [
          testimonialJson('t1', 'Sana Ben Ali'),
          testimonialJson(
            't2',
            'Karim Trabelsi',
            kind: 'CREATOR',
            label: null,
            quote: 'Des paiements sans stress.',
          ),
        ],
      );
      await visit(tester, server);

      expect(text('Ils nous font confiance'), findsOneWidget);
      expect(text('“Une équipe trouvée en une journée.”'), findsOneWidget);
      expect(text('Sana Ben Ali'), findsOneWidget);
      expect(text('Responsable marketing, Atelier Noor · Marque'), findsOne);
      expect(text('Karim Trabelsi'), findsOneWidget);
      expect(text('Créateur'), findsOneWidget);
    });

    testWidgets('sans témoignage publié : aucune section', (tester) async {
      final (server, _, _) = landingVisitor(
        testimonials: [testimonialJson('t1', 'Brouillon', published: false)],
      );
      await visit(tester, server);

      expect(text('Ils nous font confiance'), findsNothing);
      expect(text('Brouillon'), findsNothing);
    });

    testWidgets('sans témoignage dans la langue : ceux en français', (
      tester,
    ) async {
      final (server, _, _) = landingVisitor(
        testimonials: [testimonialJson('t1', 'Sana Ben Ali')],
      );
      await visit(tester, server, language: 'en');

      expect(text('They trust us'), findsOneWidget);
      expect(text('Sana Ben Ali'), findsOneWidget);
    });
  });

  group('parcours, métiers et FAQ', () {
    testWidgets('trois étapes', (tester) async {
      final (server, _, _) = landingVisitor();
      await visit(tester, server);

      expect(text('Décrivez votre besoin'), findsOneWidget);
      expect(text('Choisissez votre équipe'), findsOneWidget);
      expect(text('Payez en sécurité, recevez vos fichiers'), findsOneWidget);
    });

    testWidgets('un métier en photo ouvre sa page', (tester) async {
      final (server, _, _) = landingVisitor();
      final h = await visit(tester, server);

      await tapFar(tester, find.text('Photographe'));

      expect(
        h.container.read(routerProvider).state.uri.path,
        '/metiers/PHOTOGRAPHER',
      );
      expect(text('Des images qui vendent.'), findsOneWidget);
    });

    testWidgets(
      'FAQ courte : la réponse s’ouvre, « Toute l’aide » ouvre l’aide',
      (tester) async {
        final (server, _, _) = landingVisitor();
        final h = await visit(tester, server);

        await tapFar(tester, text('Comment fonctionne le séquestre ?'));
        expect(
          text('Les fonds restent bloqués jusqu’à la validation.'),
          findsOneWidget,
        );

        await tapFar(tester, text('Toute l’aide'));
        expect(h.container.read(routerProvider).state.uri.path, '/help');
      },
    );

    testWidgets('dernier appel : mêmes entrées', (tester) async {
      final (server, _, _) = landingVisitor();
      final h = await visit(tester, server);

      expect(text('Prêt à lancer votre premier projet ?'), findsOneWidget);
      await tapFar(tester, text('Je suis un créateur').last);
      expect(
        h.container.read(routerProvider).state.uri.queryParameters['type'],
        'creator',
      );
    });
  });

  group('en arabe', () {
    testWidgets('le héros et les chiffres sont traduits', (tester) async {
      final (server, _, _) = landingVisitor(stats: statsJson(funds: []));
      await visit(tester, server, language: 'ar');

      expect(text('اعثر على المبدع المناسب في 24 ساعة'), findsOneWidget);
      expect(text('أنا مبدع'), findsWidgets);
      expect(text('مبدعًا موثّقًا'), findsOneWidget);
    });
  });

  group('administration des témoignages', () {
    testWidgets('liste, brouillons compris', (tester) async {
      final (server, _) = adminLanding(
        testimonials: [
          testimonialJson('t1', 'Sana Ben Ali'),
          testimonialJson('t2', 'Karim', published: false, consent: false),
        ],
      );
      await openAt(tester, server, '/admin/testimonials');

      expect(text('Sana Ben Ali'), findsOneWidget);
      expect(text('Karim'), findsOneWidget);
      expect(text('Brouillon'), findsOneWidget);
    });

    testWidgets('liste vide : message', (tester) async {
      final (server, _) = adminLanding();
      await openAt(tester, server, '/admin/testimonials');

      expect(text('Aucun témoignage'), findsOneWidget);
    });

    testWidgets('crée un témoignage publié avec accord', (tester) async {
      final (server, backend) = adminLanding();
      final h = await openAt(tester, server, '/admin/testimonials/new');

      await h.type('Nom affiché', 'Sana Ben Ali');
      await h.type('Citation', 'Très bonne équipe.');
      await h.type(
        'Lien de la photo (facultatif)',
        'https://images.example.test/sana.jpg',
      );
      await tapLabel(
        tester,
        'J’ai l’accord de la personne pour publier sa citation et sa photo',
      );
      await tapLabel(tester, 'Publié sur l’accueil');
      await tapLabel(tester, 'Enregistrer');

      expect(backend.created, hasLength(1));
      final sent = backend.created.single;
      expect(sent['authorName'], 'Sana Ben Ali');
      expect(sent['consentConfirmed'], true);
      expect(sent['published'], true);
      expect(sent['photoUrl'], 'https://images.example.test/sana.jpg');
      expect(sent['language'], 'fr');
      expect(sent['kind'], 'BRAND');
      expect(
        h.container.read(routerProvider).state.uri.path,
        '/admin/testimonials',
      );
    });

    testWidgets('sans accord, « Publié » n’est pas proposé', (tester) async {
      final (server, _) = adminLanding();
      await openAt(tester, server, '/admin/testimonials/new');

      final published = tester.widget<SwitchListTile>(
        find.widgetWithText(SwitchListTile, 'Publié sur l’accueil'),
      );
      expect(published.onChanged, isNull);
    });

    testWidgets('lien de photo non https : refusé avant l’envoi', (
      tester,
    ) async {
      final (server, backend) = adminLanding();
      final h = await openAt(tester, server, '/admin/testimonials/new');

      await h.type('Nom affiché', 'Sana');
      await h.type('Citation', 'Bien.');
      await h.type('Lien de la photo (facultatif)', 'http://x.test/a.jpg');
      await tapLabel(tester, 'Enregistrer');

      expect(text('Le lien doit commencer par https://'), findsOneWidget);
      expect(backend.created, isEmpty);
    });

    testWidgets('refus du serveur : message localisé sous le formulaire', (
      tester,
    ) async {
      final (server, backend) = adminLanding();
      backend.writeFailure = problem(422, 'TESTIMONIAL_CONSENT_REQUIRED');
      final h = await openAt(tester, server, '/admin/testimonials/new');

      await h.type('Nom affiché', 'Sana');
      await h.type('Citation', 'Bien.');
      await tapLabel(tester, 'Enregistrer');

      expect(text('Confirmez l’accord de la personne'), findsOneWidget);
      expect(
        h.container.read(routerProvider).state.uri.path,
        '/admin/testimonials/new',
      );
    });

    testWidgets('modifie puis supprime', (tester) async {
      final (server, backend) = adminLanding(
        testimonials: [testimonialJson('t1', 'Sana Ben Ali')],
      );
      final h = await openAt(tester, server, '/admin/testimonials');

      await tapLabel(tester, 'Modifier');
      expect(
        h.container.read(routerProvider).state.uri.path,
        '/admin/testimonials/t1',
      );
      await h.type('Citation', 'Nouvelle citation.');
      await tapLabel(tester, 'Enregistrer');
      expect(backend.updated.single['quote'], 'Nouvelle citation.');

      await tapLabel(tester, 'Supprimer');
      await tapLabel(tester, 'Supprimer');
      expect(backend.deleted, ['t1']);
    });

    testWidgets('l’entrée est dans « Plus »', (tester) async {
      final (server, _) = adminLanding();
      await openAt(tester, server, '/admin/more');

      expect(text('Témoignages'), findsOneWidget);
    });
  });
}
