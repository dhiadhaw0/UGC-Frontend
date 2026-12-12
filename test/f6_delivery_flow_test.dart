import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/router.dart';
import 'package:yougc/core/storage/upload_source.dart';
import 'package:yougc/design_system/components/app_button.dart';

import 'helpers/f4_fixtures.dart';
import 'helpers/f6_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/pump_yougc.dart';

String norm(String s) => s.replaceAll(RegExp('[  ]'), ' ');

Finder text(String t) => find.byWidgetPredicate(
  (w) => w is Text && norm(w.data ?? '').contains(t),
  description: 'text "$t"',
);

Future<void> tapLabel(
  WidgetTester tester,
  String t, {
  bool first = false,
}) async {
  final all = find.byWidgetPredicate(
    (w) => w is Text && norm(w.data ?? '') == t,
  );
  final finder = first ? all.first : all.last;
  await tester.ensureVisible(finder);
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Future<YouGcHarness> open(
  WidgetTester tester,
  FakeF4Backend f4, {
  required String path,
  FakeFilePicker? picker,
}) async {
  final h = await pumpYouGc(
    tester,
    server: f4.server,
    tokens: storedTokens,
    chatSocket: FakeChatSocket(),
    pushSource: FakePushSource(),
    picker: picker,
  );
  h.go(path);
  await h.settle();
  return h;
}

/// Marque : deux créateurs ont accepté, une livraison approuvée, une à relire.
(FakeF4Backend, FakeDeliveryBackend) brandSetup({
  String status = 'DELIVERED',
  List<Map<String, Object?>>? deliveries,
}) {
  final f4 = FakeF4Backend()
    ..addBooking(
      bookingJson(
        'bk1',
        status: status,
        members: [
          memberJson('m1', invite: 'ACCEPTED'),
          memberJson(
            'm2',
            creatorId: 'c2',
            name: 'Karim Benali',
            invite: 'ACCEPTED',
          ),
        ],
      ),
    );
  final backend = FakeDeliveryBackend(
    f4,
    deliveries ??
        [
          deliveryJson('d1', status: 'APPROVED'),
          deliveryJson('d2', creatorId: 'c2'),
        ],
  );
  return (f4, backend);
}

/// Créateur : sa livraison (par défaut à faire) sur un booking confirmé.
(FakeF4Backend, FakeDeliveryBackend) creatorSetup({
  String status = 'CONFIRMED',
  String delivery = 'PENDING',
  int revisions = 0,
  String? comment,
}) {
  final f4 = FakeF4Backend(role: 'CREATOR')
    ..addBooking(
      bookingJson(
        'bk1',
        status: status,
        total: null,
        fee: null,
        members: [memberJson('m1', invite: 'ACCEPTED')],
      ),
    );
  final backend = FakeDeliveryBackend(f4, [
    deliveryJson(
      'd1',

      status: delivery,
      revisions: revisions,
      comment: comment,
    ),
  ]);
  return (f4, backend);
}

UploadSource file(String name) =>
    UploadSource.fromBytes(name, Uint8List.fromList(List.filled(2048, 1)));

bool enabled(WidgetTester tester, String label) =>
    tester
        .widget<AppButton>(find.widgetWithText(AppButton, label).first)
        .onPressed !=
    null;

void main() {
  group('marque : revue des livraisons', () {
    testWidgets('le détail résume les livraisons du serveur', (tester) async {
      final (f4, _) = brandSetup();
      await open(tester, f4, path: '/brand/bookings/bk1');

      expect(text('1 sur 2 livraisons approuvées'), findsOneWidget);
      expect(text('1 à relire'), findsOneWidget);
      expect(text('Voir les livraisons'), findsOneWidget);
    });

    testWidgets('une carte par créateur, avec statut et fichiers sains', (
      tester,
    ) async {
      final (f4, _) = brandSetup();
      await open(tester, f4, path: '/brand/bookings/bk1/deliveries');

      expect(text('Léa Martin'), findsOneWidget);
      expect(text('Karim Benali'), findsOneWidget);
      expect(text('Approuvée'), findsOneWidget);
      expect(text('En relecture'), findsOneWidget);
      expect(
        find.byKey(const ValueKey('img:https://files.test/fd2')),
        findsOne,
      );
    });

    testWidgets("fichier non analysé : aucun lien, pas d'approbation", (
      tester,
    ) async {
      final (f4, _) = brandSetup(
        deliveries: [
          deliveryJson(
            'd2',
            creatorId: 'c2',
            files: [fileJson('x', scan: 'PENDING')],
          ),
        ],
      );
      await open(tester, f4, path: '/brand/bookings/bk1/deliveries');

      expect(text('Analyse du fichier en cours'), findsOneWidget);
      expect(
        find.byKey(const ValueKey('img:https://files.test/x')),
        findsNothing,
      );
      expect(enabled(tester, 'Approuver'), isFalse);
    });

    testWidgets('approuver : confirmation, puis le serveur dit APPROVED', (
      tester,
    ) async {
      final (f4, backend) = brandSetup();
      await open(tester, f4, path: '/brand/bookings/bk1/deliveries');

      await tapLabel(tester, 'Approuver');
      expect(text('Sa part du paiement lui sera libérée'), findsOneWidget);
      expect(backend.approvals, isEmpty, reason: 'rien avant confirmation');
      await tapLabel(tester, 'Approuver');

      expect(backend.approvals, ['d2']);
      expect(text('Approuvée'), findsNWidgets(2));
      expect(text('Approuver'), findsNothing);
      // Tout est approuvé : le serveur a fait passer la réservation à COMPLETED.
      expect(backend.booking['status'], 'COMPLETED');
    });

    testWidgets("annuler la confirmation n'envoie rien", (tester) async {
      final (f4, backend) = brandSetup();
      await open(tester, f4, path: '/brand/bookings/bk1/deliveries');

      await tapLabel(tester, 'Approuver');
      await tapLabel(tester, 'Annuler');

      expect(backend.approvals, isEmpty);
    });

    testWidgets('révision : commentaire obligatoire puis envoyé', (
      tester,
    ) async {
      final (f4, backend) = brandSetup();
      final h = await open(tester, f4, path: '/brand/bookings/bk1/deliveries');

      await tapLabel(tester, 'Demander une révision');
      await tapLabel(tester, 'Envoyer la demande');
      expect(text('Expliquez ce qui doit être modifié.'), findsOneWidget);
      expect(backend.revisions, isEmpty);

      await h.type('Ce qui doit être modifié', 'Cadrage trop serré');
      await tapLabel(tester, 'Envoyer la demande');

      expect(backend.revisions.single['comment'], 'Cadrage trop serré');
      expect(text('Révision demandée'), findsOneWidget);
      expect(text('Révisions utilisées : 1 sur 2'), findsOneWidget);
    });

    testWidgets('plafond de révisions atteint : bouton désactivé', (
      tester,
    ) async {
      final (f4, backend) = brandSetup(
        deliveries: [deliveryJson('d2', creatorId: 'c2', revisions: 2)],
      );
      await open(tester, f4, path: '/brand/bookings/bk1/deliveries');

      expect(text('Plafond de révisions atteint'), findsOneWidget);
      expect(enabled(tester, 'Demander une révision'), isFalse);
      expect(backend.revisions, isEmpty);
    });

    testWidgets('refus du serveur : message localisé, jamais le detail', (
      tester,
    ) async {
      final (f4, backend) = brandSetup();
      backend.approveFailure = problem(409, 'FILE_NOT_SCANNED');
      await open(tester, f4, path: '/brand/bookings/bk1/deliveries');

      await tapLabel(tester, 'Approuver');
      await tapLabel(tester, 'Approuver');

      expect(find.textContaining('English detail'), findsNothing);
      expect(text('En relecture'), findsOneWidget, reason: 'état relu');
    });
  });

  group('créateur : dépôt de la livraison', () {
    testWidgets("le détail propose de livrer, puis ouvre l'écran", (
      tester,
    ) async {
      final (f4, _) = creatorSetup();
      await open(tester, f4, path: '/creator/bookings/bk1');

      expect(text('À livrer'), findsWidgets);
      await tapLabel(tester, 'Livrer mes fichiers');

      expect(text('Ajouter des fichiers'), findsOneWidget);
      expect(enabled(tester, 'Soumettre la livraison'), isFalse);
    });

    testWidgets('envoi direct sans jeton, puis soumission des clés', (
      tester,
    ) async {
      final (f4, backend) = creatorSetup();
      final picker = FakeFilePicker()..next = [file('a.png'), file('b.png')];
      await open(
        tester,
        f4,
        path: '/creator/bookings/bk1/deliver',
        picker: picker,
      );

      await tapLabel(tester, 'Ajouter des fichiers');
      expect(backend.presigns, 2);
      expect(backend.puts, hasLength(2));
      for (final put in backend.puts) {
        expect(
          put.headers.keys.map((k) => k.toLowerCase()),
          isNot(contains('authorization')),
        );
      }

      await tapLabel(tester, 'Soumettre la livraison');
      await tapLabel(tester, 'Soumettre la livraison');

      final files = (backend.submits.single['files'] as List)
          .cast<Map<String, dynamic>>();
      expect(files, hasLength(2));
      expect(files[0]['storageKey'], contains('file1.png'));
      expect(files.every((f) => f['fileType'] == 'FINAL'), isTrue);
      expect(text('Votre livraison est en cours de relecture'), findsOneWidget);
    });

    testWidgets('des fichiers bruts seuls ne se soumettent pas', (
      tester,
    ) async {
      final (f4, backend) = creatorSetup();
      final picker = FakeFilePicker()..next = [file('a.png')];
      await open(
        tester,
        f4,
        path: '/creator/bookings/bk1/deliver',
        picker: picker,
      );

      await tapLabel(tester, 'Ajouter des fichiers');
      await tapLabel(tester, 'Brut');

      expect(
        text('Ajoutez au moins un fichier Brouillon ou Final'),
        findsWidgets,
      );
      expect(enabled(tester, 'Soumettre la livraison'), isFalse);
      expect(backend.submits, isEmpty);

      await tapLabel(tester, 'Brouillon');
      expect(enabled(tester, 'Soumettre la livraison'), isTrue);
      await tapLabel(tester, 'Soumettre la livraison');
      await tapLabel(tester, 'Soumettre la livraison');
      final sent = (backend.submits.single['files'] as List)
          .cast<Map<String, dynamic>>();
      expect(sent.single['fileType'], 'DRAFT');
    });

    testWidgets('envoi refusé par le stockage : réessayer ou retirer', (
      tester,
    ) async {
      final (f4, backend) = creatorSetup();
      backend.putFailure = problem(403, 'ACCESS_DENIED');
      final picker = FakeFilePicker()..next = [file('a.png')];
      await open(
        tester,
        f4,
        path: '/creator/bookings/bk1/deliver',
        picker: picker,
      );

      await tapLabel(tester, 'Ajouter des fichiers');
      expect(text("Le stockage a refusé l'envoi"), findsOneWidget);
      expect(enabled(tester, 'Soumettre la livraison'), isFalse);

      backend.putFailure = null;
      await tapLabel(tester, 'Réessayer');
      expect(text('Envoyé'), findsOneWidget);
      expect(enabled(tester, 'Soumettre la livraison'), isTrue);
    });

    testWidgets('révision demandée : commentaire visible, redépôt possible', (
      tester,
    ) async {
      final (f4, _) = creatorSetup(
        status: 'DELIVERED',
        delivery: 'REVISION_REQUESTED',
        revisions: 1,
        comment: 'Cadrage trop serré',
      );
      await open(tester, f4, path: '/creator/bookings/bk1/deliver');

      expect(text('La marque demande une révision'), findsOneWidget);
      expect(text('Cadrage trop serré'), findsOneWidget);
      expect(text('Ajouter des fichiers'), findsOneWidget);
    });

    testWidgets('déjà soumise ailleurs : le serveur tranche', (tester) async {
      final (f4, backend) = creatorSetup();
      final picker = FakeFilePicker()..next = [file('a.png')];
      await open(
        tester,
        f4,
        path: '/creator/bookings/bk1/deliver',
        picker: picker,
      );
      await tapLabel(tester, 'Ajouter des fichiers');

      // Entre-temps la livraison est partie depuis un autre appareil.
      backend.submitFailure = problem(409, 'DELIVERY_NOT_OPEN');
      backend.deliveries.first['status'] = 'UNDER_REVIEW';
      await tapLabel(tester, 'Soumettre la livraison');
      await tapLabel(tester, 'Soumettre la livraison');

      expect(text('Votre livraison est en cours de relecture'), findsOneWidget);
      expect(text('Ajouter des fichiers'), findsNothing);
    });

    testWidgets('livraison approuvée : plus de dépôt', (tester) async {
      final (f4, _) = creatorSetup(status: 'DELIVERED', delivery: 'APPROVED');
      await open(tester, f4, path: '/creator/bookings/bk1/deliver');

      expect(text('Votre livraison est approuvée'), findsOneWidget);
      expect(text('Ajouter des fichiers'), findsNothing);
    });
  });

  group('avis', () {
    testWidgets('la marque note chaque créateur', (tester) async {
      final (f4, backend) = brandSetup(status: 'COMPLETED');
      await open(tester, f4, path: '/brand/bookings/bk1');

      await tapLabel(tester, 'Donner un avis');
      expect(text('Léa Martin'), findsOneWidget);
      expect(text('Karim Benali'), findsOneWidget);

      // Sans note : refusé localement.
      await tapLabel(tester, "Envoyer l'avis");
      expect(text('Choisissez une note de 1 à 5.'), findsOneWidget);
      expect(backend.reviews, isEmpty);

      await tester.tap(find.byTooltip('4 sur 5').first);
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Commentaire (facultatif)').first,
        'Très pro',
      );
      await tapLabel(tester, "Envoyer l'avis", first: true);

      expect(backend.reviews.single, {
        'creatorId': 'c1',
        'rating': 4,
        'comment': 'Très pro',
      });
      expect(text('Avis envoyé, merci.'), findsOneWidget);
      // L'autre créateur reste à noter.
      expect(text("Envoyer l'avis"), findsOneWidget);
    });

    testWidgets('avis déjà donnés et reçus : relus et affichés', (
      tester,
    ) async {
      final (f4, backend) = brandSetup(status: 'COMPLETED');
      backend.reviewViews.addAll([
        {
          'id': 'r1',
          'bookingId': 'bk1',
          'reviewerId': '3f2b6c1e-0000-4000-8000-000000000001',
          'revieweeId': 'u-creator',
          'rating': 5,
          'comment': 'Excellent travail',
        },
        {
          'id': 'r2',
          'bookingId': 'bk1',
          'reviewerId': 'u-creator',
          'revieweeId': '3f2b6c1e-0000-4000-8000-000000000001',
          'rating': 3,
        },
      ]);
      await open(tester, f4, path: '/brand/bookings/bk1/review');

      expect(text('Avis que vous avez donnés'), findsOneWidget);
      expect(text('5/5 — Excellent travail'), findsOneWidget);
      expect(text('Avis reçus'), findsOneWidget);
      expect(text('3/5'), findsOneWidget);
    });

    testWidgets('créateur : avis déjà donné, la carte le dit d’emblée', (
      tester,
    ) async {
      final (f4, backend) = creatorSetup(status: 'COMPLETED');
      backend.reviewViews.add({
        'id': 'r1',
        'bookingId': 'bk1',
        'reviewerId': '3f2b6c1e-0000-4000-8000-000000000001',
        'revieweeId': 'u-brand',
        'rating': 4,
      });
      await open(tester, f4, path: '/creator/bookings/bk1/review');

      expect(text('Vous avez déjà donné votre avis.'), findsOneWidget);
      expect(text("Envoyer l'avis"), findsNothing);
    });

    testWidgets('déjà noté : message, sans erreur affichée', (tester) async {
      final (f4, backend) = brandSetup(status: 'COMPLETED');
      backend.reviewFailure = problem(409, 'REVIEW_ALREADY_POSTED');
      await open(tester, f4, path: '/brand/bookings/bk1/review');

      await tester.tap(find.byTooltip('5 sur 5').first);
      await tester.pumpAndSettle();
      await tapLabel(tester, "Envoyer l'avis", first: true);

      expect(text('Vous avez déjà donné votre avis.'), findsWidgets);
      expect(find.textContaining('English detail'), findsNothing);
    });

    testWidgets('le créateur note la marque (sans creatorId)', (tester) async {
      final (f4, backend) = creatorSetup(
        status: 'COMPLETED',
        delivery: 'APPROVED',
      );
      await open(tester, f4, path: '/creator/bookings/bk1');

      await tapLabel(tester, 'Donner un avis');
      expect(text('La marque'), findsWidgets);
      await tester.tap(find.byTooltip('3 sur 5').first);
      await tester.pumpAndSettle();
      await tapLabel(tester, "Envoyer l'avis");

      expect(backend.reviews.single, {'rating': 3});
    });

    testWidgets('pas de bouton avant COMPLETED', (tester) async {
      final (f4, _) = brandSetup();
      await open(tester, f4, path: '/brand/bookings/bk1');

      expect(text('Donner un avis'), findsNothing);
    });
  });

  group('litige', () {
    testWidgets('la médiation se demande depuis la réservation', (
      tester,
    ) async {
      final (f4, _) = brandSetup();
      final h = await open(tester, f4, path: '/brand/bookings/bk1');

      await tapLabel(tester, 'Demander une médiation');

      expect(
        h.container.read(routerProvider).state.uri.toString(),
        '/support/new?category=MEDIATION&booking=bk1',
      );
    });

    testWidgets('motif obligatoire, puis le serveur gèle la réservation', (
      tester,
    ) async {
      final (f4, backend) = brandSetup();
      final h = await open(tester, f4, path: '/brand/bookings/bk1');

      await tapLabel(tester, 'Signaler un problème');
      expect(text('gèle les fonds'), findsOneWidget);
      await tapLabel(tester, 'Ouvrir le litige');
      expect(
        text('Décrivez le problème pour ouvrir un litige.'),
        findsOneWidget,
      );
      expect(backend.disputes, isEmpty);

      await h.type('Décrivez le problème', 'Fichiers inutilisables');
      await tapLabel(tester, 'Ouvrir le litige');

      expect(backend.disputes.single['reason'], 'Fichiers inutilisables');
      expect(backend.booking['status'], 'DISPUTED');
      expect(text('Signaler un problème'), findsNothing);
    });

    testWidgets('après ouverture, le litige est relu et son état affiché', (
      tester,
    ) async {
      final (f4, backend) = brandSetup();
      final h = await open(tester, f4, path: '/brand/bookings/bk1');

      await tapLabel(tester, 'Signaler un problème');
      await h.type('Décrivez le problème', 'Fichiers inutilisables');
      await tapLabel(tester, 'Ouvrir le litige');

      expect(backend.disputeReads, greaterThanOrEqualTo(2)); // avant + après
      expect(text('Fichiers inutilisables'), findsOneWidget);
      expect(text('Litige ouvert le'), findsOneWidget);
      expect(text('les fonds restent gelés'), findsOneWidget);
      expect(text('Signaler un problème'), findsNothing);
    });

    testWidgets('litige tranché : la décision de l’équipe est visible', (
      tester,
    ) async {
      final (f4, backend) = brandSetup(status: 'CANCELLED');
      backend.disputeViews.add({
        'id': 'dp0',
        'bookingId': 'bk1',
        'status': 'RESOLVED_BRAND',
        'reason': 'Livrable manquant',
        'resolution': 'Remboursement complet de la marque.',
        'createdAt': '2026-11-30T09:00:00Z',
      });
      await open(tester, f4, path: '/brand/bookings/bk1');

      expect(text('Livrable manquant'), findsOneWidget);
      expect(
        text('Décision : Remboursement complet de la marque.'),
        findsOneWidget,
      );
      expect(text('Tranché : marque'), findsOneWidget);
      expect(text('les fonds restent gelés'), findsNothing);
    });

    testWidgets('litige déjà ouvert : message localisé', (tester) async {
      final (f4, backend) = brandSetup();
      backend.disputeFailure = problem(409, 'DISPUTE_ALREADY_OPEN');
      final h = await open(tester, f4, path: '/brand/bookings/bk1');

      await tapLabel(tester, 'Signaler un problème');
      await h.type('Décrivez le problème', 'Retard');
      await tapLabel(tester, 'Ouvrir le litige');

      expect(
        text('Un litige est déjà ouvert sur cette réservation.'),
        findsOneWidget,
      );
    });

    testWidgets('le créateur aussi peut signaler un problème', (tester) async {
      final (f4, _) = creatorSetup(status: 'IN_PROGRESS');
      await open(tester, f4, path: '/creator/bookings/bk1');

      expect(text('Signaler un problème'), findsOneWidget);
    });

    testWidgets('pas de litige hors IN_PROGRESS / DELIVERED', (tester) async {
      for (final status in ['CONFIRMED', 'COMPLETED', 'CANCELLED']) {
        final (f4, _) = brandSetup(status: status);
        await open(tester, f4, path: '/brand/bookings/bk1');
        expect(text('Signaler un problème'), findsNothing, reason: status);
      }
    });
  });
}
