import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/preferences/app_preferences.dart';
import 'package:yougc/features/notifications/domain/notification_preferences.dart';
import 'package:yougc_api/yougc_api.dart';

import 'helpers/f2_fixtures.dart';
import 'helpers/f9_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/pump_yougc.dart';
import 'helpers/ui_helpers.dart';

/// Préférences de notification côté serveur : ne renvoie que les choix
/// enregistrés, comme le vrai backend.
class FakePreferencesBackend {
  new(this.server) {
    server
      ..on(
        'GET /api/v1/notifications/preferences',
        (_) => jsonResponse(200, _view()),
      )
      ..on('PUT /api/v1/notifications/preferences', (r) {
        final body = server.bodyOf(r);
        puts.add(body);
        final failure = putFailure;
        if (failure != null) return failure;
        final locale = body['locale'];
        if (locale is String) this.locale = locale;
        for (final raw in (body['items'] as List<dynamic>?) ?? const []) {
          final item = raw as Map<String, dynamic>;
          saved.removeWhere(
            (s) => s['channel'] == item['channel'] && s['type'] == item['type'],
          );
          saved.add(item);
        }
        return jsonResponse(200, _view());
      });
  }

  final FakeServer server;
  String locale = 'fr';
  final List<Map<String, dynamic>> saved = [];
  final List<Map<String, dynamic>> puts = [];
  ResponseBody? putFailure;

  Map<String, Object?> _view() => {'locale': locale, 'items': saved};
}

void main() {
  group('préférences : règle d’affichage', () {
    test('sans choix enregistré : tout actif, sauf l’e-mail des messages', () {
      expect(
        preferenceEnabled(const [], NotificationChannel.PUSH, 'NEW_MESSAGE'),
        isTrue,
      );
      expect(
        preferenceEnabled(const [], NotificationChannel.EMAIL, 'NEW_MESSAGE'),
        isFalse,
      );
      expect(
        preferenceEnabled(
          const [],
          NotificationChannel.EMAIL,
          'BOOKING_CONFIRMED',
        ),
        isTrue,
      );
    });

    test('un choix enregistré l’emporte sur le défaut', () {
      final saved = [
        PreferenceItem(
          channel: NotificationChannel.EMAIL,
          type: 'NEW_MESSAGE',
          enabled: true,
        ),
      ];
      expect(
        preferenceEnabled(saved, NotificationChannel.EMAIL, 'NEW_MESSAGE'),
        isTrue,
      );
    });

    test('une famille n’est active que si tous ses types le sont', () {
      final saved = [
        PreferenceItem(
          channel: NotificationChannel.PUSH,
          type: 'PAYMENT_REFUNDED',
          enabled: false,
        ),
      ];
      expect(
        groupEnabled(
          saved,
          NotificationGroup.payments,
          NotificationChannel.PUSH,
        ),
        isFalse,
      );
      expect(
        groupEnabled(
          saved,
          NotificationGroup.payments,
          NotificationChannel.EMAIL,
        ),
        isTrue,
      );
    });

    test('chaque type du serveur appartient à une seule famille', () {
      const serverTypes = {
        'BOOKING_INVITATION', 'ALL_MEMBERS_ACCEPTED', 'MEMBER_DECLINED', //
        'BOOKING_CONFIRMED', 'BOOKING_CANCELLED', 'NEW_MESSAGE',
        'DELIVERABLE_TO_REVIEW', 'DELIVERABLE_APPROVED', 'REVISION_REQUESTED',
        'PAYMENT_RELEASED', 'PAYMENT_REFUNDED', 'DEADLINE_REMINDER',
        'DISPUTE_OPENED', 'DISPUTE_RESOLVED', 'CREATOR_VERIFIED',
        'CREATOR_REJECTED', 'REVIEW_RECEIVED', 'UGC_OFFER',
        'UGC_OFFER_ACCEPTED', 'UGC_OFFER_DECLINED', 'UGC_CAMPAIGN_ACTIVE',
        'UGC_CAMPAIGN_CANCELLED', 'UGC_PRODUCT_SHIPPED',
        'UGC_DELIVERABLE_SUBMITTED', 'UGC_DELIVERABLE_APPROVED',
        'UGC_REVISION_REQUESTED', 'FILE_REJECTED', 'CONTENT_REMOVED',
        'REPORT_RESOLVED', 'UGC_CREATOR_REMOVED', 'SOCIAL_CONNECTION_EXPIRED',
        'JOB_APPLICATION_RECEIVED', 'JOB_APPLICATION_ACCEPTED',
        'JOB_APPLICATION_REJECTED', 'GIG_ORDER_RECEIVED', 'QUOTE_REQUESTED',
        'QUOTE_OFFERED',
        'QUOTE_ACCEPTED',
        'QUOTE_DECLINED',
        'QUOTE_EXPIRED',
        'WITHDRAWAL_REQUESTED',
        'AGENCY_INVITATION',
        'MILESTONE_SUBMITTED', 'MILESTONE_APPROVED',
        'MILESTONE_CHANGES_REQUESTED', 'TASK_ASSIGNED', 'PROJECT_REMINDER',
        'PROJECT_FILE_UPLOADED', 'FILE_COMMENT', 'CONTRACT_PROPOSED',
        'CONTRACT_SIGNED', 'CONTRACT_DECLINED', 'MEETING_INVITED',
        'MEETING_UPDATED', 'MEETING_CANCELLED', 'MEETING_REMINDER',
        'WITHDRAWAL_PAID', 'WITHDRAWAL_REJECTED', 'GRATUITY_RECEIVED',
        'RETAINER_PROPOSED', 'RETAINER_ACCEPTED', 'RETAINER_DECLINED',
        'RETAINER_ENDED', 'RETAINER_CYCLE_DUE', 'SUBSCRIPTION_ACTIVATED',
        'SUBSCRIPTION_EXPIRING',
        'SUBSCRIPTION_EXPIRED',
        'SUPPORT_REPLY',
        'REFERRAL_REWARDED',
      };
      final all = [for (final g in NotificationGroup.values) ...g.types];
      expect(all.toSet(), serverTypes);
      expect(all.length, serverTypes.length, reason: 'aucun doublon');
    });
  });

  group('écran des préférences', () {
    late FakeServer server;
    late FakePreferencesBackend backend;

    setUp(() {
      server = brandServer();
      FakeAccountBackend(server);
      backend = FakePreferencesBackend(server);
    });

    Future<void> open(WidgetTester tester) async {
      await openAt(
        tester,
        server,
        '/settings/notifications',
        overrides: [
          preferencesStoreProvider.overrideWithValue(MemoryPreferencesStore()),
        ],
      );
    }

    testWidgets('couper les e-mails de paiement envoie toute la famille', (
      tester,
    ) async {
      await open(tester);
      expect(text('Paiements'), findsWidgets);

      final card = find.ancestor(
        of: text('Paiements').first,
        matching: find.byType(Card),
      );
      final emailSwitch = find.descendant(
        of: card.first,
        matching: find.widgetWithText(SwitchListTile, 'Par e-mail'),
      );
      await tester.ensureVisible(emailSwitch);
      await tester.tap(emailSwitch);
      await tester.pumpAndSettle();

      final items = (backend.puts.single['items'] as List<dynamic>)
          .cast<Map<String, dynamic>>();
      expect(items.map((i) => i['type']).toSet(), {
        'PAYMENT_RELEASED',
        'PAYMENT_REFUNDED',
        'WITHDRAWAL_PAID',
        'WITHDRAWAL_REJECTED',
        'WITHDRAWAL_REQUESTED',
        'GRATUITY_RECEIVED',
        'SUBSCRIPTION_ACTIVATED',
        'SUBSCRIPTION_EXPIRING',
        'SUBSCRIPTION_EXPIRED',
        'REFERRAL_REWARDED',
      });
      expect(items.every((i) => i['channel'] == 'EMAIL'), isTrue);
      expect(items.every((i) => i['enabled'] == false), isTrue);
      expect(tester.widget<SwitchListTile>(emailSwitch).value, isFalse);
    });

    testWidgets('refus du serveur : l’ancien état reste, message traduit', (
      tester,
    ) async {
      backend.putFailure = problem(500, 'INTERNAL_ERROR');
      await open(tester);

      final push = find.widgetWithText(SwitchListTile, 'Notification push');
      await tester.ensureVisible(push.first);
      await tester.tap(push.first);
      await tester.pumpAndSettle();

      expect(tester.widget<SwitchListTile>(push.first).value, isTrue);
      expect(find.textContaining('English detail'), findsNothing);
    });
  });

  group('langue envoyée au serveur', () {
    testWidgets('choisir English prévient le serveur', (tester) async {
      final server = brandServer();
      FakeAccountBackend(server);
      final backend = FakePreferencesBackend(server);
      await openAt(
        tester,
        server,
        '/settings',
        overrides: [
          preferencesStoreProvider.overrideWithValue(MemoryPreferencesStore()),
        ],
      );

      await tapLabel(tester, 'English');

      expect(backend.puts.single['locale'], 'en');
      expect(backend.locale, 'en');
    });
  });
}
