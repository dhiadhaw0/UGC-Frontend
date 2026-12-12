import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/preferences/app_preferences.dart';
import 'package:yougc/core/storage/file_save_service.dart';

import 'helpers/f7_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/meetings_fixtures.dart';
import 'helpers/ui_helpers.dart';

void main() {
  group('rendez-vous', () {
    testWidgets('vide : message et bouton de planification', (tester) async {
      final (server, _) = brandMeetings();
      await openAt(tester, server, '/brand/bookings/bk1/project/meetings');

      expect(text('Aucun rendez-vous prévu.'), findsOneWidget);
      expect(text('Planifier un rendez-vous'), findsOneWidget);
    });

    testWidgets('liste : à venir, invités et réponse de chacun', (
      tester,
    ) async {
      final (server, backend) = creatorMeetings();
      backend.seed('Point d’étape', myResponse: 'ACCEPTED');
      await openAt(tester, server, '/creator/bookings/bk1/project/meetings');

      expect(text('À venir'), findsOneWidget);
      expect(text('Point d’étape'), findsOneWidget);
      expect(text('Organisé par Acme'), findsOneWidget);
      expect(text('Léa Martin · Présent'), findsOneWidget);
      expect(text('Votre réponse : Présent'), findsOneWidget);
      expect(text('Rejoindre la visio'), findsOneWidget);
    });

    testWidgets('un invité déjà pris : avertissement du serveur affiché', (
      tester,
    ) async {
      final (server, backend) = brandMeetings();
      backend.seed('Point d’étape').conflicts = ['Sam Roux', 'Léa Martin'];
      backend.seed('Autre point', inHours: 30);
      await openAt(tester, server, '/brand/bookings/bk1/project/meetings');

      expect(
        text('Déjà pris à cette heure : Sam Roux, Léa Martin'),
        findsOneWidget,
      );
      expect(find.textContaining('Déjà pris'), findsOneWidget);
    });

    testWidgets('planifier : titre, date, heure, invités → requête en UTC', (
      tester,
    ) async {
      final (server, backend) = brandMeetings();
      final h = await openAt(
        tester,
        server,
        '/brand/bookings/bk1/project/meetings',
      );

      await tapLabel(tester, 'Planifier un rendez-vous', first: true);
      await h.type('Titre', 'Point d’étape');
      await tester.pump();
      await tapLabel(tester, 'Choisir la date');
      await tapLabel(tester, 'OK');
      await tapLabel(tester, "Choisir l'heure");
      await tapLabel(tester, 'OK');
      final sam = find.widgetWithText(FilterChip, 'Sam Roux');
      await tester.ensureVisible(sam);
      await tester.tap(sam);
      await tester.pump();
      await tapLabel(tester, 'Enregistrer');

      final call = backend.calls.single;
      expect(call.$1, 'create');
      expect(call.$2['title'], 'Point d’étape');
      expect(call.$2['durationMinutes'], 30);
      expect(call.$2['creatorIds'], ['c2']);
      final today = DateTime.now();
      final expected = DateTime(today.year, today.month, today.day, 10).toUtc();
      expect(DateTime.parse(call.$2['startsAt'] as String).toUtc(), expected);
      expect(text('Point d’étape'), findsOneWidget);
    });

    testWidgets('date et heure obligatoires', (tester) async {
      final (server, backend) = brandMeetings();
      final h = await openAt(
        tester,
        server,
        '/brand/bookings/bk1/project/meetings',
      );

      await tapLabel(tester, 'Planifier un rendez-vous', first: true);
      await h.type('Titre', 'Sans horaire');
      await tester.pump();
      await tapLabel(tester, 'Enregistrer');

      expect(backend.calls, isEmpty);
    });

    testWidgets('refus du serveur : message localisé', (tester) async {
      final (server, backend) = brandMeetings();
      backend.writeFailure = problem(422, 'MEETING_NEEDS_GUESTS');
      final h = await openAt(
        tester,
        server,
        '/brand/bookings/bk1/project/meetings',
      );

      await tapLabel(tester, 'Planifier un rendez-vous', first: true);
      await h.type('Titre', 'Seul');
      await tester.pump();
      await tapLabel(tester, 'Choisir la date');
      await tapLabel(tester, 'OK');
      await tapLabel(tester, "Choisir l'heure");
      await tapLabel(tester, 'OK');
      await tapLabel(tester, 'Enregistrer');

      expect(text('Invitez au moins un autre participant.'), findsOneWidget);
    });

    testWidgets('répondre : accepter puis refuser', (tester) async {
      final (server, backend) = creatorMeetings();
      backend.seed('Point d’étape');
      await openAt(tester, server, '/creator/bookings/bk1/project/meetings');

      await tapLabel(tester, 'Accepter');
      expect(text('Votre réponse : Présent'), findsOneWidget);
      await tapLabel(tester, 'Refuser');
      expect(text('Votre réponse : Absent'), findsOneWidget);

      expect(backend.calls.map((c) => c.$2['accept']), [true, false]);
    });

    testWidgets('annuler demande confirmation et marque « Annulé »', (
      tester,
    ) async {
      final (server, backend) = brandMeetings();
      backend.seed('Point d’étape');
      await openAt(tester, server, '/brand/bookings/bk1/project/meetings');

      await tapLabel(tester, 'Annuler le rendez-vous', first: true);
      expect(text('Annuler ce rendez-vous ?'), findsOneWidget);
      await tapLabel(tester, 'Annuler le rendez-vous');

      expect(backend.calls.last.$1, 'cancel');
      expect(text('Annulé'), findsOneWidget);
      expect(find.text('Rejoindre la visio'), findsNothing);
    });

    testWidgets(
      'un invité sans droit de gestion ne voit ni modifier ni annuler',
      (tester) async {
        final (server, backend) = creatorMeetings();
        backend.seed('Point d’étape', manageable: false);
        await openAt(tester, server, '/creator/bookings/bk1/project/meetings');

        expect(find.text('Annuler le rendez-vous'), findsNothing);
        expect(find.text('Modifier'), findsNothing);
      },
    );

    testWidgets('ajouter à l’agenda enregistre le fichier .ics', (
      tester,
    ) async {
      final (server, backend) = creatorMeetings();
      backend.seed('Point d’étape');
      final saver = FakeFileSave();
      await openAt(
        tester,
        server,
        '/creator/bookings/bk1/project/meetings',
        overrides: [fileSaveServiceProvider.overrideWithValue(saver)],
      );

      await tapLabel(tester, 'Ajouter à mon agenda');

      expect(backend.icsDownloads, 1);
      expect(saver.saved.single.mimeType, 'text/calendar');
      expect(
        String.fromCharCodes(saver.saved.single.bytes),
        startsWith('BEGIN:VCALENDAR'),
      );
      expect(text("Fichier d'agenda enregistré."), findsOneWidget);
    });

    testWidgets('erreur de chargement : « Réessayer » relit', (tester) async {
      final (server, backend) = brandMeetings();
      backend.listFailure = problem(500, 'INTERNAL');
      await openAt(tester, server, '/brand/bookings/bk1/project/meetings');

      backend
        ..listFailure = null
        ..seed('Point d’étape');
      await tapLabel(tester, 'Réessayer');

      expect(text('Point d’étape'), findsOneWidget);
    });
  });

  group('calendrier', () {
    final now = DateTime.now();
    String day(int d) =>
        DateTime(now.year, now.month, d).toIso8601String().substring(0, 10);

    testWidgets('le mois courant regroupe les lignes par jour', (tester) async {
      final (server, backend) = brandMeetings();
      backend.calendarItems = [
        calendarItem('MILESTONE', 'Premier jet', day(10), id: 'm1'),
        calendarItem('TASK', 'Montage', day(10), id: 't1'),
        calendarItem('SHOOT', 'Studio Paris', day(20)),
      ];
      await openAt(tester, server, '/brand/bookings/bk1/project/calendar');

      expect(text('Premier jet'), findsOneWidget);
      expect(text('Montage'), findsOneWidget);
      expect(text('Studio Paris'), findsOneWidget);
      expect(text('Échéance de jalon · Toute la journée'), findsOneWidget);
      final request = backend.calendarRequests.single;
      expect(
        request['from'],
        DateTime(now.year, now.month).toIso8601String().substring(0, 10),
      );
      expect(
        request['to'],
        DateTime(now.year, now.month + 1).toIso8601String().substring(0, 10),
      );
      expect(
        request.containsKey('all'),
        isFalse,
        reason: 'calendrier du projet',
      );
    });

    testWidgets('le décalage horaire de l’appareil est envoyé', (tester) async {
      final (server, backend) = brandMeetings();
      await openAt(tester, server, '/brand/bookings/bk1/project/calendar');

      final offset = DateTime(now.year, now.month).timeZoneOffset.inMinutes;
      expect(backend.calendarRequests.single['tzOffsetMinutes'], '$offset');
    });

    testWidgets('vue semaine : sept jours depuis le lundi, semaine suivante', (
      tester,
    ) async {
      final (server, backend) = brandMeetings();
      backend.calendarItems = [
        calendarItem('MILESTONE', 'Premier jet', day(now.day), id: 'm1'),
      ];
      await openAt(tester, server, '/brand/bookings/bk1/project/calendar');

      await tapLabel(tester, 'Semaine');
      final monday = DateTime(now.year, now.month, now.day - (now.weekday - 1));
      String iso(DateTime d) => d.toIso8601String().substring(0, 10);
      expect(backend.calendarRequests.last['from'], iso(monday));
      expect(
        backend.calendarRequests.last['to'],
        iso(DateTime(monday.year, monday.month, monday.day + 7)),
      );
      expect(text('Premier jet'), findsOneWidget);
      expect(
        text('Rien de prévu'),
        findsNWidgets(6),
        reason: 'six jours vides',
      );

      await tester.tap(find.byTooltip('Semaine suivante'));
      await tester.pumpAndSettle();
      expect(
        backend.calendarRequests.last['from'],
        iso(DateTime(monday.year, monday.month, monday.day + 7)),
      );

      await tapLabel(tester, 'Mois');
      expect(
        backend.calendarRequests.last['from'],
        iso(
          DateTime(monday.year, monday.month, monday.day + 7).copyWith(day: 1),
        ),
      );
    });

    testWidgets('mois suivant : nouvelle fenêtre demandée', (tester) async {
      final (server, backend) = brandMeetings();
      await openAt(tester, server, '/brand/bookings/bk1/project/calendar');
      expect(text('Rien de prévu ce mois-ci.'), findsOneWidget);

      await tester.tap(find.byTooltip('Mois suivant'));
      await tester.pumpAndSettle();

      final next = DateTime(now.year, now.month + 1);
      expect(
        backend.calendarRequests.last['from'],
        next.toIso8601String().substring(0, 10),
      );
      await tester.tap(find.byTooltip('Mois précédent'));
      await tester.pumpAndSettle();
      expect(backend.calendarRequests.length, greaterThanOrEqualTo(2));
    });

    testWidgets('un rendez-vous affiche son heure locale et sa durée', (
      tester,
    ) async {
      final (server, backend) = creatorMeetings();
      final start = DateTime(now.year, now.month, 15, 9, 30);
      backend.calendarItems = [
        calendarItem(
          'MEETING',
          'Point d’étape',
          day(15),
          startsAt: start.toUtc().toIso8601String(),
          minutes: 45,
        ),
      ];
      await openAt(tester, server, '/creator/bookings/bk1/project/calendar');

      expect(text('Point d’étape'), findsOneWidget);
      expect(find.textContaining('09:30 · 45 min'), findsOneWidget);
    });

    testWidgets('toucher une ligne ouvre l’écran concerné', (tester) async {
      final (server, backend) = brandMeetings();
      backend
        ..calendarItems = [
          calendarItem(
            'MEETING',
            'Point d’étape',
            day(15),
            startsAt: DateTime(
              now.year,
              now.month,
              15,
              9,
            ).toUtc().toIso8601String(),
            minutes: 30,
          ),
        ]
        ..seed('Point d’étape');
      await openAt(tester, server, '/brand/bookings/bk1/project/calendar');

      await tapLabel(tester, 'Point d’étape');

      expect(text('Planifier un rendez-vous'), findsOneWidget);
    });

    testWidgets('mon agenda : tous les projets, avec le nom du projet', (
      tester,
    ) async {
      final (server, backend) = brandMeetings();
      backend.calendarItems = [calendarItem('SHOOT', 'Studio Paris', day(20))];
      await openAt(tester, server, '/brand/agenda');

      expect(text('Mon agenda'), findsWidgets);
      expect(find.textContaining('Shooting lookbook'), findsOneWidget);
      expect(backend.calendarRequests.single['all'], 'true');
    });

    testWidgets('erreur : « Réessayer » relit', (tester) async {
      final (server, backend) = brandMeetings();
      backend.calendarFailure = problem(500, 'INTERNAL');
      await openAt(tester, server, '/brand/bookings/bk1/project/calendar');

      backend
        ..calendarFailure = null
        ..calendarItems = [calendarItem('TASK', 'Montage', day(10))];
      await tapLabel(tester, 'Réessayer');

      expect(text('Montage'), findsOneWidget);
    });
  });

  group('rendez-vous et calendrier — accessibilité', () {
    void seed(FakeMeetingsBackend b) {
      final now = DateTime.now();
      b
        ..seed('Point d’étape avec un titre assez long pour passer à la ligne')
        ..seed('Ancien rendez-vous', inHours: -30)
        ..calendarItems = [
          calendarItem(
            'MEETING',
            'Point d’étape',
            DateTime(
              now.year,
              now.month,
              15,
            ).toIso8601String().substring(0, 10),
            startsAt: DateTime(
              now.year,
              now.month,
              15,
              9,
            ).toUtc().toIso8601String(),
            minutes: 45,
          ),
        ];
    }

    testWidgets('texte à 200 % : rendez-vous', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final (server, backend) = brandMeetings();
      seed(backend);
      await openAt(tester, server, '/brand/bookings/bk1/project/meetings');
      expect(tester.takeException(), isNull);
    });

    testWidgets('texte à 200 % : calendrier', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final (server, backend) = brandMeetings();
      seed(backend);
      await openAt(tester, server, '/brand/bookings/bk1/project/calendar');
      expect(tester.takeException(), isNull);
    });

    testWidgets('arabe à 150 %', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final prefs = MemoryPreferencesStore()..data['yougc.language'] = 'ar';
      final (server, backend) = creatorMeetings();
      seed(backend);
      await openAt(
        tester,
        server,
        '/creator/bookings/bk1/project/meetings',
        overrides: [preferencesStoreProvider.overrideWithValue(prefs)],
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('cibles tactiles et libellés', (tester) async {
      final semantics = tester.ensureSemantics();
      final (server, backend) = brandMeetings();
      seed(backend);
      await openAt(tester, server, '/brand/bookings/bk1/project/calendar');
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      semantics.dispose();
    });
  });
}
