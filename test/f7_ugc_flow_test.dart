import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/payments/payment_sheet_service.dart';
import 'package:yougc/core/storage/file_save_service.dart';
import 'package:yougc/core/storage/upload_source.dart';
import 'package:yougc/design_system/components/app_button.dart';

import 'helpers/f4_fixtures.dart';
import 'helpers/f5_fixtures.dart';
import 'helpers/f7_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/pump_yougc.dart';

String norm(String s) => s.replaceAll(RegExp('[  ]'), ' ');

Finder text(String t) => find.byWidgetPredicate(
  (w) => w is Text && norm(w.data ?? '').contains(t),
  description: 'text "$t"',
);

/// Touche le texte exact [t] (espaces insécables normalisés).
Future<void> tapLabel(
  WidgetTester tester,
  String t, {
  bool first = false,
}) async {
  final all = find.byWidgetPredicate(
    (w) => w is Text && norm(w.data ?? '') == t,
    description: 'label "$t"',
  );
  final finder = first ? all.first : all.last;
  await tester.ensureVisible(finder);
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

bool enabled(WidgetTester tester, String label) =>
    tester
        .widget<AppButton>(find.widgetWithText(AppButton, label).first)
        .onPressed !=
    null;

UploadSource video(String name) =>
    UploadSource.fromBytes(name, Uint8List.fromList(List.filled(2048, 1)));

Future<YouGcHarness> open(
  WidgetTester tester,
  FakeServer server,
  String path, {
  FakeFilePicker? picker,
  FakePaymentSheet? sheet,
  FakeFileSave? saver,
}) async {
  final h = await pumpYouGc(
    tester,
    server: server,
    tokens: storedTokens,
    chatSocket: FakeChatSocket(),
    pushSource: FakePushSource(),
    picker: picker,
    overrides: [
      ...f5Overrides(sheet ?? FakePaymentSheet()),
      if (saver != null) fileSaveServiceProvider.overrideWithValue(saver),
    ],
  );
  h.go(path);
  await h.settle();
  return h;
}

void main() {
  group('assistant de campagne', () {
    testWidgets('7 étapes puis création avec une seule grandeur', (
      tester,
    ) async {
      final (ugc, server) = brandUgc();
      final h = await open(tester, server, '/brand/ugc/new');

      expect(text('Étape 1 sur 7'), findsOneWidget);
      expect(enabled(tester, 'Continuer'), isFalse);

      await h.type('Nom de la campagne', 'Ma campagne');
      await tester.pump();
      expect(enabled(tester, 'Continuer'), isFalse, reason: 'objectif requis');
      await tapLabel(tester, 'Création de contenu');
      await tapLabel(tester, 'Continuer');

      expect(text('Quel produit mettez-vous en avant ?'), findsOneWidget);
      await h.type('Type de produit', 'Crème solaire');
      await tester.pump();
      await tapLabel(tester, 'Continuer');

      expect(enabled(tester, 'Continuer'), isFalse, reason: 'un réseau requis');
      await tapLabel(tester, 'TikTok');
      await tapLabel(tester, 'Continuer');

      // ton et pays : facultatifs
      await tapLabel(tester, 'Continuer');
      // dates : facultatives
      await tapLabel(tester, 'Continuer');

      expect(text('Quelle taille de campagne ?'), findsOneWidget);
      expect(
        enabled(tester, 'Continuer'),
        isFalse,
        reason: 'le plan vient du serveur',
      );
      await h.type('Nombre de créateurs', '10');
      await tester.pump();
      await tapLabel(tester, 'Estimer');

      expect(ugc.estimates.single, {'expectedCreators': 10});
      expect(text('5 000,00 €'), findsOneWidget);
      await tapLabel(tester, 'Continuer');

      expect(text('Récapitulatif'), findsOneWidget);
      await tapLabel(tester, 'Créer la campagne');

      final body = ugc.creates.single;
      expect(body['name'], 'Ma campagne');
      expect(body['objective'], 'UGC_CREATION');
      expect(body['productType'], 'Crème solaire');
      expect(body['platforms'], ['TIKTOK']);
      expect(body['expectedCreators'], 10);
      expect(body.containsKey('budgetTotal'), isFalse);
      expect(body.containsKey('targetReach'), isFalse);
      expect(text('Brief de campagne'), findsWidgets);
    });

    testWidgets('changer de grandeur invalide le plan et envoie le budget', (
      tester,
    ) async {
      final (ugc, server) = brandUgc();
      final h = await open(tester, server, '/brand/ugc/new');
      await h.type('Nom de la campagne', 'X');
      await tester.pump();
      await tapLabel(tester, 'Ventes');
      await tapLabel(tester, 'Continuer');
      await h.type('Type de produit', 'Montre');
      await tester.pump();
      await tapLabel(tester, 'Continuer');
      await tapLabel(tester, 'Instagram');
      for (var i = 0; i < 3; i++) {
        await tapLabel(tester, 'Continuer');
      }

      await h.type('Nombre de créateurs', '4');
      await tester.pump();
      await tapLabel(tester, 'Estimer');
      expect(enabled(tester, 'Continuer'), isTrue);

      await tapLabel(tester, 'Budget total', first: true);
      expect(enabled(tester, 'Continuer'), isFalse);
      await h.type('Budget total', '2500');
      await tester.pump();
      await tapLabel(tester, 'Estimer');

      expect(ugc.estimates.last, {'budgetTotal': 2500});
      expect(text('Créateurs'), findsWidgets);
    });

    testWidgets('modification : préremplie, enregistrée par PUT', (
      tester,
    ) async {
      final (ugc, server) = brandUgc();
      await open(tester, server, '/brand/ugc/k1/edit');

      expect(
        find.widgetWithText(TextFormField, 'Nom de la campagne'),
        findsOne,
      );
      expect(
        find.byWidgetPredicate(
          (w) => w is EditableText && w.controller.text == 'Lancement été',
        ),
        findsOneWidget,
      );
      expect(enabled(tester, 'Continuer'), isTrue);
      for (var i = 0; i < 5; i++) {
        await tapLabel(tester, 'Continuer');
      }
      await tapLabel(tester, 'Continuer');
      await tapLabel(tester, 'Enregistrer');

      expect(ugc.updates, hasLength(1));
      expect(ugc.creates, isEmpty);
    });

    testWidgets('une campagne lancée ne se modifie plus : on va au suivi', (
      tester,
    ) async {
      final (_, server) = brandUgc(status: 'ACTIVE');
      await open(tester, server, '/brand/ugc/k1/edit');

      expect(text('En cours'), findsWidgets);
      expect(text('Étape 1 sur 7'), findsNothing);
    });
  });

  group('brief', () {
    testWidgets("génération par l'IA puis modification enregistrée", (
      tester,
    ) async {
      final (ugc, server) = brandUgc();
      final h = await open(tester, server, '/brand/ugc/k1/brief');

      expect(text("Générer avec l'IA"), findsOneWidget);
      await tapLabel(tester, "Générer avec l'IA");
      expect(ugc.generations, 1);
      expect(text("Rédigé par l'IA, modifiable."), findsOneWidget);

      await h.type('Texte du brief', 'Mon brief corrigé');
      await tester.pump();
      await tapLabel(tester, 'Enregistrer');

      final saved = ugc.briefSaves.single;
      expect(saved['text'], 'Mon brief corrigé');
      expect(saved['deliverables'], hasLength(1));
      expect(text('Brief enregistré.'), findsOneWidget);
    });

    testWidgets('un brief verrouillé affiche un message traduit', (
      tester,
    ) async {
      final (ugc, server) = brandUgc();
      ugc
        ..brief = {
          'id': 'b',
          'campaignId': 'k1',
          'text': 'Texte',
          'generatedBy': 'AI',
        }
        ..briefFailure = problem(409, 'BRIEF_LOCKED');
      await open(tester, server, '/brand/ugc/k1/brief');

      await tapLabel(tester, 'Enregistrer');

      expect(text('modifiable'), findsWidgets);
      expect(find.textContaining('English detail'), findsNothing);
    });

    testWidgets('écrire soi-même : le texte est obligatoire', (tester) async {
      final (ugc, server) = brandUgc();
      await open(tester, server, '/brand/ugc/k1/brief');

      await tapLabel(tester, 'Écrire moi-même');
      await tapLabel(tester, 'Enregistrer');

      expect(ugc.briefSaves, isEmpty);
      expect(text('Ce champ est obligatoire.'), findsOneWidget);
    });
  });

  group('sélection des créateurs', () {
    testWidgets('classement du serveur, choix manuel confirmé', (tester) async {
      final (ugc, server) = brandUgc();
      await open(tester, server, '/brand/ugc/k1/shortlist');

      expect(text('Inès'), findsOneWidget);
      expect(text('91 %'), findsWidgets);
      expect(enabled(tester, 'Confirmer ma sélection (0)'), isFalse);

      await tester.tap(find.byType(CheckboxListTile).first);
      await tester.pumpAndSettle();
      await tapLabel(tester, 'Confirmer ma sélection (1)');

      expect(ugc.confirms.single, {
        'creatorIds': ['cr1'],
      });
      expect(text('Envoyer les offres'), findsWidgets);
    });

    testWidgets('choix automatique : aucune liste envoyée', (tester) async {
      final (ugc, server) = brandUgc();
      await open(tester, server, '/brand/ugc/k1/shortlist');

      await tapLabel(tester, 'Choisir automatiquement les meilleurs');

      expect(ugc.confirms.single.containsKey('creatorIds'), isFalse);
    });

    testWidgets('un refus du serveur est traduit', (tester) async {
      final (ugc, server) = brandUgc();
      ugc.confirmFailure = problem(422, 'SHORTLIST_INVALID');
      await open(tester, server, '/brand/ugc/k1/shortlist');

      await tapLabel(tester, 'Choisir automatiquement les meilleurs');

      expect(text("n'est plus valable"), findsOneWidget);
    });
  });

  group('suivi de campagne', () {
    testWidgets('chiffres, créateurs et statuts viennent du serveur', (
      tester,
    ) async {
      final (_, server) = brandUgc(status: 'ACTIVE');
      await open(tester, server, '/brand/ugc/k1');

      expect(text('400,00 €'), findsWidgets);
      expect(text('25 %'), findsOneWidget);
      expect(text('Léa'), findsOneWidget);
      expect(text('Tom'), findsOneWidget);
      expect(text('Accepté'), findsWidgets);
    });

    testWidgets('envoyer les offres met la file en route', (tester) async {
      final (ugc, server) = brandUgc(status: 'MATCHING');
      await open(tester, server, '/brand/ugc/k1');

      await tapLabel(tester, 'Envoyer les offres');

      expect(ugc.offerSends, hasLength(1));
      expect(ugc.offerSends.single.containsKey('campaignCreatorIds'), isFalse);
    });

    testWidgets('annulation avec motif après confirmation', (tester) async {
      final (ugc, server) = brandUgc(status: 'MATCHING');
      final h = await open(tester, server, '/brand/ugc/k1');

      await tapLabel(tester, 'Annuler la campagne');
      expect(text('Annuler cette campagne ?'), findsOneWidget);
      await h.type('Motif (facultatif)', 'Budget gelé');
      await tester.pump();
      await tapLabel(tester, 'Annuler la campagne');

      expect(ugc.cancels.single, {'reason': 'Budget gelé'});
      expect(text('Annulée'), findsWidgets);
    });

    testWidgets('succès du dépôt seulement quand le serveur dit ESCROWED', (
      tester,
    ) async {
      final (ugc, server) = brandUgc(status: 'MATCHING');
      ugc.paymentSeq
        ..clear()
        ..addAll([
          null,
          campaignPaymentJson('PENDING'),
          campaignPaymentJson('PENDING'),
          campaignPaymentJson('ESCROWED'),
        ]);
      final sheet = FakePaymentSheet();
      await open(tester, server, '/brand/ugc/k1', sheet: sheet);

      await tapLabel(tester, 'Payer 400,00 €');
      await tapLabel(tester, 'Payer');

      expect(ugc.payKeys, hasLength(1));
      expect(ugc.payKeys.single, isNotEmpty);
      expect(sheet.secrets, ['pi_k1_secret_x']);
      expect(text('En séquestre'), findsWidgets);
    });

    testWidgets("un nouvel essai réutilise la même clé d'idempotence", (
      tester,
    ) async {
      final (ugc, server) = brandUgc(status: 'MATCHING');
      ugc.paymentSeq
        ..clear()
        ..add(null);
      final sheet = FakePaymentSheet();
      sheet.outcomes
        ..clear()
        ..add(PaymentSheetOutcome.canceled);
      await open(tester, server, '/brand/ugc/k1', sheet: sheet);

      await tapLabel(tester, 'Payer 400,00 €');
      await tapLabel(tester, 'Payer');
      expect(text('Paiement annulé'), findsOneWidget);
      await tapLabel(tester, 'Réessayer');
      await tapLabel(tester, 'Payer');

      expect(ugc.payKeys, hasLength(2));
      expect(ugc.payKeys.first, ugc.payKeys.last);
      expect(ugc.payKeys.first, isNotEmpty);
    });

    testWidgets('fermer la feuille de paiement ne prouve rien', (tester) async {
      final (ugc, server) = brandUgc(status: 'MATCHING');
      ugc.paymentSeq
        ..clear()
        ..addAll([null, campaignPaymentJson('PENDING')]);
      final sheet = FakePaymentSheet();
      sheet.outcomes
        ..clear()
        ..add(PaymentSheetOutcome.canceled);
      await open(tester, server, '/brand/ugc/k1', sheet: sheet);

      await tapLabel(tester, 'Payer 400,00 €');
      await tapLabel(tester, 'Payer');

      expect(text('En séquestre'), findsNothing);
    });
  });

  group('contenus (marque)', () {
    testWidgets('approuver un FINAL demande confirmation', (tester) async {
      final (ugc, server) = brandUgc(status: 'ACTIVE');
      ugc.deliverables = [deliverableJson('d1', type: 'FINAL')];
      await open(tester, server, '/brand/ugc/k1/creators/cc1');

      await tapLabel(tester, 'Approuver');
      expect(text('sera libérée'), findsOneWidget);
      expect(ugc.approvals, isEmpty);
      await tapLabel(tester, 'Approuver');

      expect(ugc.approvals, ['d1']);
      expect(text('Approuvé'), findsWidgets);
    });

    testWidgets('la révision exige un commentaire', (tester) async {
      final (ugc, server) = brandUgc(status: 'ACTIVE');
      await open(tester, server, '/brand/ugc/k1/creators/cc1');

      await tapLabel(tester, 'Demander une révision');
      await tapLabel(tester, 'Envoyer la demande');
      expect(ugc.revisions, isEmpty);

      await tester.enterText(
        find.widgetWithText(TextFormField, 'Ce qui doit être modifié'),
        'Plus lumineux',
      );
      await tapLabel(tester, 'Envoyer la demande');

      expect(ugc.revisions.single, {'comment': 'Plus lumineux'});
      expect(text('Révision demandée'), findsWidgets);
    });

    testWidgets("pas d'approbation avant la fin de l'analyse du fichier", (
      tester,
    ) async {
      final (ugc, server) = brandUgc(status: 'ACTIVE');
      ugc.deliverables = [deliverableJson('d1', scan: 'PENDING')];
      await open(tester, server, '/brand/ugc/k1/creators/cc1');

      expect(enabled(tester, 'Approuver'), isFalse);
    });

    testWidgets('un refus du serveur est traduit et la liste relue', (
      tester,
    ) async {
      final (ugc, server) = brandUgc(status: 'ACTIVE');
      ugc.approveFailure = problem(422, 'DRAFT_NOT_APPROVED');
      await open(tester, server, '/brand/ugc/k1/creators/cc1');

      await tapLabel(tester, 'Approuver');
      await tapLabel(tester, 'Approuver');

      expect(text('doit être approuvé'), findsOneWidget);
      expect(
        server.to('GET /api/v1/ugc/campaign-creators/cc1/deliverables').length,
        greaterThan(1),
      );
    });
  });

  group('résultats', () {
    testWidgets('indicateurs du serveur et téléchargement du rapport', (
      tester,
    ) async {
      final (ugc, server) = brandUgc(status: 'ACTIVE');
      final saver = FakeFileSave();
      await open(tester, server, '/brand/ugc/k1/insights', saver: saver);

      expect(text('12 345'), findsWidgets);
      expect(text('6,5 %'), findsWidgets);
      expect(text('Léa'), findsOneWidget);

      await tapLabel(tester, 'Télécharger le PDF');

      expect(ugc.reports, ['pdf']);
      expect(saver.saved.single.fileName, 'campaign-report.pdf');
      expect(saver.saved.single.bytes, [37, 80, 68, 70]);
      expect(text('Rapport enregistré.'), findsOneWidget);
    });
  });

  group('créateur', () {
    testWidgets('accepter une offre', (tester) async {
      final (ugc, server) = creatorUgc();
      await open(tester, server, '/creator/offers');

      expect(text('Lancement été'), findsOneWidget);
      expect(text('Offre envoyée'), findsWidgets);
      await tapLabel(tester, 'Lancement été');
      expect(text('Montrez la crème au quotidien.'), findsOneWidget);

      await tapLabel(tester, "Accepter l'offre");

      expect(ugc.accepts, 1);
      expect(text('Accepté'), findsWidgets);
      expect(text('Déposer un contenu'), findsOneWidget);
    });

    testWidgets('une offre expirée est refusée avec un message clair', (
      tester,
    ) async {
      final (ugc, server) = creatorUgc();
      ugc.acceptFailure = problem(409, 'OFFER_EXPIRED');
      await open(tester, server, '/creator/offers/cc1');

      await tapLabel(tester, "Accepter l'offre");

      expect(text('a expiré'), findsOneWidget);
      expect(find.textContaining('English detail'), findsNothing);
    });

    testWidgets('refuser demande confirmation', (tester) async {
      final (ugc, server) = creatorUgc();
      await open(tester, server, '/creator/offers/cc1');

      await tapLabel(tester, 'Refuser');
      expect(ugc.declines, 0);
      await tapLabel(tester, 'Refuser');

      expect(ugc.declines, 1);
    });

    testWidgets("dépôt d'un contenu : envoi direct sans jeton puis clé", (
      tester,
    ) async {
      final (ugc, server) = creatorUgc();
      ugc
        ..offer = offerJson(status: 'ACCEPTED')
        ..deliverables = [];
      final picker = FakeFilePicker()..next = [video('clip.mp4')];
      await open(tester, server, '/creator/offers/cc1', picker: picker);

      await tapLabel(tester, 'Choisir un fichier');

      expect(ugc.presigns, 1);
      expect(ugc.puts, hasLength(1));
      expect(
        ugc.puts.single.headers.keys.map((k) => k.toLowerCase()),
        isNot(contains('authorization')),
      );
      expect(ugc.submits.single['type'], 'DRAFT');
      expect(ugc.submits.single['storageKey'], contains('file1.mp4'));
      expect(text('Contenu déposé.'), findsOneWidget);
    });

    testWidgets('profil UGC : le taux saisi en % part en fraction', (
      tester,
    ) async {
      final (ugc, server) = creatorUgc();
      final h = await open(tester, server, '/creator/me/ugc');

      await h.type('Identifiant du compte', '@lea');
      await h.type('Vues moyennes par vidéo', '12000');
      await h.type("Taux d'engagement (%)", '4,5');
      await h.type('Tarif par vidéo', '250');
      await tester.pump();
      await tapLabel(tester, 'Enregistrer');

      final body = ugc.profileBodies.single;
      expect(body['handle'], 'lea');
      expect(body['avgViews'], 12000);
      expect(body['engagementRate'], 0.045);
      expect(body['pricePerVideo'], 250);
      expect(body['platform'], 'INSTAGRAM');
      expect(text('Profil UGC enregistré.'), findsOneWidget);
    });

    testWidgets('profil UGC : champs invalides, rien envoyé', (tester) async {
      final (ugc, server) = creatorUgc();
      final h = await open(tester, server, '/creator/me/ugc');

      await h.type('Identifiant du compte', 'lea');
      await h.type("Taux d'engagement (%)", '150');
      await tester.pump();
      await tapLabel(tester, 'Enregistrer');

      expect(ugc.profileBodies, isEmpty);
      expect(text('Valeur invalide.'), findsWidgets);
    });
  });
}
