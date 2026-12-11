import 'package:flutter_test/flutter_test.dart';

import 'helpers/agency_fixtures.dart';
import 'helpers/pump_yougc.dart';
import 'helpers/ui_helpers.dart';

/// Saisit une valeur puis laisse l'écran se redessiner (`enterText` ne le fait pas).
Future<void> _type(
  WidgetTester tester,
  YouGcHarness h,
  String label,
  String value,
) async {
  await h.type(label, value);
  await tester.pump();
}

void main() {
  group('agence — créer ou rejoindre', () {
    testWidgets('sans agence : créer la mienne, puis la voir en propriétaire', (
      tester,
    ) async {
      final (server, agency) = creatorAgency();
      final h = await openAt(tester, server, '/creator/agency');

      expect(text("Vous n'avez pas d'agence"), findsOneWidget);
      expect(text("Aucune invitation pour l'instant"), findsOneWidget);

      await h.type("Nom de l'agence", 'Studio Lune');
      await tapLabel(tester, 'Créer mon agence');

      expect(agency.created, hasLength(1));
      expect(agency.created.single['name'], 'Studio Lune');
      expect(text('Studio Lune'), findsWidgets);
      expect(text('Propriétaire'), findsOneWidget);
      expect(text('Votre part des revenus : 100 %'), findsOneWidget);
    });

    testWidgets('le nom de l’agence est obligatoire', (tester) async {
      final (server, agency) = creatorAgency();
      await openAt(tester, server, '/creator/agency');

      await tapLabel(tester, 'Créer mon agence');

      expect(agency.created, isEmpty);
    });

    testWidgets('accepter une invitation : je rejoins avec 0 %', (
      tester,
    ) async {
      final (server, agency) = creatorAgency();
      agency.invitations.add(luneInvitation());
      await openAt(tester, server, '/creator/agency');

      expect(text('Studio Lune'), findsOneWidget);
      expect(text('Agence de Léa'), findsOneWidget);

      await tapLabel(tester, 'Rejoindre');

      expect(agency.accepted, 1);
      expect(text('Votre part des revenus : 0 %'), findsOneWidget);
      // Un membre ne modifie rien : pas de boutons de propriétaire.
      expect(text('Inviter un créateur'), findsNothing);
      expect(text("Quitter l'agence"), findsWidgets);
    });

    testWidgets('refuser une invitation', (tester) async {
      final (server, agency) = creatorAgency();
      agency.invitations.add(luneInvitation());
      await openAt(tester, server, '/creator/agency');

      await tapLabel(tester, 'Refuser');

      expect(agency.declined, 1);
      expect(text('Studio Lune'), findsNothing);
    });
  });

  group('agence — propriétaire', () {
    testWidgets('membres, parts, badges et actions de gestion', (tester) async {
      final (server, _) = creatorAgency(agency: luneAgency());
      await openAt(tester, server, '/creator/agency');

      expect(text('Votre part des revenus : 50 %'), findsOneWidget);
      expect(text('Responsable de compte : Ana'), findsOneWidget);
      expect(text('Léa'), findsOneWidget);
      expect(text('30 % des revenus'), findsOneWidget);
      expect(text('20 % des revenus'), findsOneWidget);
      expect(text('Inviter un créateur'), findsOneWidget);
      expect(text('Modifier la répartition'), findsOneWidget);
      expect(text('Modifier le profil'), findsOneWidget);
      expect(text("Quitter l'agence"), findsNothing); // le propriétaire reste
    });

    testWidgets('retirer un membre demande confirmation', (tester) async {
      final (server, agency) = creatorAgency(agency: luneAgency());
      await openAt(tester, server, '/creator/agency');

      await tapLabel(tester, 'Retirer', first: true);
      expect(text('Retirer ce membre ?'), findsOneWidget);
      expect(agency.removed, isEmpty);

      await tapLabel(tester, 'Retirer');

      expect(agency.removed, ['c2']);
      expect(text('Ana'), findsNothing);
    });

    testWidgets('annuler une invitation se fait sans confirmation', (
      tester,
    ) async {
      final raw = luneAgency();
      (raw['members']! as List<Object?>).add(
        agencyMember(creatorId: 'c4', name: 'Zoé', status: 'INVITED'),
      );
      final (server, agency) = creatorAgency(agency: raw);
      await openAt(tester, server, '/creator/agency');

      expect(text('Invité'), findsOneWidget);
      await tapLabel(tester, "Annuler l'invitation");

      expect(agency.removed, ['c4']);
    });

    testWidgets('modifier le profil envoie le nom et le responsable', (
      tester,
    ) async {
      final (server, agency) = creatorAgency(agency: luneAgency());
      final h = await openAt(tester, server, '/creator/agency');
      await tapLabel(tester, 'Modifier le profil');

      await h.type("Nom de l'agence", 'Studio Soleil');
      await tapLabel(tester, 'Enregistrer');

      expect(agency.updates, hasLength(1));
      expect(agency.updates.single['name'], 'Studio Soleil');
      expect(agency.updates.single['accountManagerCreatorId'], 'c2');
      expect(text('Agence enregistrée'), findsOneWidget);
    });
  });

  group('agence — répartition des revenus', () {
    testWidgets('le total doit faire 100 % pour enregistrer', (tester) async {
      final (server, agency) = creatorAgency(agency: luneAgency());
      final h = await openAt(tester, server, '/creator/agency');
      await tapLabel(tester, 'Modifier la répartition');

      expect(text('Total : 100 %'), findsOneWidget);
      expect(isEnabled(tester, 'Enregistrer'), isTrue);

      await _type(tester, h, 'Part de Ben (%)', '25');

      expect(text('Total : 105 %'), findsOneWidget);
      expect(text('Le total doit faire exactement 100 %.'), findsOneWidget);
      expect(isEnabled(tester, 'Enregistrer'), isFalse);
      expect(agency.shareBodies, isEmpty);

      await _type(tester, h, 'Part de Ben (%)', '15');
      await _type(tester, h, 'Part de Léa (%)', '55');
      await tapLabel(tester, 'Enregistrer');

      expect(agency.shareBodies, hasLength(1));
      final shares = (agency.shareBodies.single['shares']! as List)
          .cast<Map<String, Object?>>();
      expect(
        {for (final s in shares) s['creatorId']: s['shareBps']},
        {'c1': 5500, 'c2': 3000, 'c3': 1500},
      );
      expect(text('Répartition enregistrée'), findsOneWidget);
    });

    testWidgets('les décimales passent en points de base exacts', (
      tester,
    ) async {
      final (server, agency) = creatorAgency(agency: luneAgency());
      final h = await openAt(tester, server, '/creator/agency');
      await tapLabel(tester, 'Modifier la répartition');

      await _type(tester, h, 'Part de Léa (%)', '33,34');
      await _type(tester, h, 'Part de Ana (%)', '33.33');
      await _type(tester, h, 'Part de Ben (%)', '33.33');

      expect(text('Total : 100 %'), findsOneWidget);
      await tapLabel(tester, 'Enregistrer');

      final shares = (agency.shareBodies.single['shares']! as List)
          .cast<Map<String, Object?>>();
      expect(
        {for (final s in shares) s['creatorId']: s['shareBps']},
        {'c1': 3334, 'c2': 3333, 'c3': 3333},
      );
    });

    testWidgets('une saisie invalide désactive l’enregistrement', (
      tester,
    ) async {
      final (server, _) = creatorAgency(agency: luneAgency());
      final h = await openAt(tester, server, '/creator/agency/shares');

      await _type(tester, h, 'Part de Ben (%)', '12,345');

      expect(isEnabled(tester, 'Enregistrer'), isFalse);
    });
  });

  group('agence — inviter, quitter, versements', () {
    testWidgets('inviter un créateur depuis la recherche', (tester) async {
      final (server, agency) = creatorAgency(agency: luneAgency());
      await openAt(tester, server, '/creator/agency/invite');

      await tapLabel(tester, 'Inviter', first: true);

      expect(agency.invites, ['c2']);
      expect(text('Invitation envoyée'), findsOneWidget);
    });

    testWidgets('invitation refusée par le serveur : message clair', (
      tester,
    ) async {
      final (server, agency) = creatorAgency(agency: luneAgency());
      agency.inviteFailure = problem409();
      await openAt(tester, server, '/creator/agency/invite');

      await tapLabel(tester, 'Inviter', first: true);

      expect(
        text(
          'Ce créateur appartient déjà à une agence (ou vous en avez déjà une).',
        ),
        findsOneWidget,
      );
    });

    testWidgets('un membre quitte l’agence après confirmation', (tester) async {
      final (server, agency) = creatorAgency(
        agency: luneAgency(ownedByMe: false, myBps: 3000),
      );
      await openAt(tester, server, '/creator/agency');

      await tapLabel(tester, "Quitter l'agence");
      expect(text("Quitter l'agence ?"), findsOneWidget);
      expect(agency.left, 0);

      await tapLabel(tester, "Quitter l'agence");

      expect(agency.left, 1);
      expect(text("Vous n'avez pas d'agence"), findsOneWidget);
    });

    testWidgets('versements : brut, commission et net du serveur', (
      tester,
    ) async {
      final (server, agency) = creatorAgency(agency: luneAgency());
      agency.payouts.add(lunePayout());
      await openAt(tester, server, '/creator/agency/payouts');

      expect(text('Reçu : 102,00 €'), findsOneWidget);
      expect(text('Part brute : 120,00 €'), findsOneWidget);
      expect(text('Commission : 18,00 €'), findsOneWidget);
    });

    testWidgets('aucun versement : état vide', (tester) async {
      final (server, _) = creatorAgency(agency: luneAgency());
      await openAt(tester, server, '/creator/agency/payouts');

      expect(text("Aucun versement pour l'instant"), findsOneWidget);
    });
  });

  group('agence — profil public', () {
    testWidgets('la marque voit les membres, jamais les pourcentages', (
      tester,
    ) async {
      final (server, agency) = brandAgency();
      agency.publicAgency = {
        'id': 'ag1',
        'name': 'Studio Lune',
        'description': 'Vidéo et son',
        'owner': marketCreatorOf('c1', 'Léa'),
        'accountManager': marketCreatorOf('c2', 'Ana'),
        'members': [marketCreatorOf('c2', 'Ana'), marketCreatorOf('c3', 'Ben')],
      };
      await openAt(tester, server, '/creators/c1');

      expect(text('Agence'), findsOneWidget);
      expect(text('Studio Lune'), findsOneWidget);
      expect(text('Responsable de compte : Ana'), findsOneWidget);
      expect(text('Ben'), findsOneWidget);
      expect(text('%'), findsNothing);
    });

    testWidgets('sans agence : aucune section', (tester) async {
      final (server, _) = brandAgency();
      await openAt(tester, server, '/creators/c1');

      expect(text('Agence'), findsNothing);
    });
  });
}
