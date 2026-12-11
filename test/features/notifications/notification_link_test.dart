import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/features/notifications/domain/notification_link.dart';

String? _route(AppRole role, String? type, [Map<String, Object>? data]) =>
    routeForNotification(role: role, type: type, data: data);

void main() {
  test('message : la conversation, sinon la réservation', () {
    expect(
      _route(AppRole.brand, 'NEW_MESSAGE', {
        'conversationId': 'k1',
        'bookingId': 'bk1',
      }),
      '/chat/k1',
    );
    expect(
      _route(AppRole.brand, 'NEW_MESSAGE', {'bookingId': 'bk1'}),
      '/brand/bookings/bk1',
    );
  });

  test("réservation : l'écran dépend du rôle", () {
    const data = {'bookingId': 'bk1'};

    expect(
      _route(AppRole.brand, 'BOOKING_CONFIRMED', data),
      '/brand/bookings/bk1',
    );
    expect(
      _route(AppRole.creator, 'BOOKING_CONFIRMED', data),
      '/creator/bookings/bk1',
    );
    expect(_route(AppRole.admin, 'BOOKING_CONFIRMED', data), isNull);
  });

  test('invitation : la liste des invitations pour un créateur', () {
    expect(
      _route(AppRole.creator, 'BOOKING_INVITATION', {'bookingId': 'bk1'}),
      '/creator/invitations',
    );
  });

  test('types de réservation, de livraison, de paiement et de litige', () {
    for (final type in [
      'ALL_MEMBERS_ACCEPTED',
      'MEMBER_DECLINED',
      'BOOKING_CANCELLED',
      'DELIVERABLE_TO_REVIEW',
      'DELIVERABLE_APPROVED',
      'REVISION_REQUESTED',
      'PAYMENT_RELEASED',
      'PAYMENT_REFUNDED',
      'DEADLINE_REMINDER',
      'DISPUTE_OPENED',
      'DISPUTE_RESOLVED',
      'REVIEW_RECEIVED',
    ]) {
      expect(
        _route(AppRole.brand, type, {'bookingId': 'bk1'}),
        '/brand/bookings/bk1',
        reason: type,
      );
    }
  });

  test("validation du profil créateur : l'accueil créateur", () {
    expect(_route(AppRole.creator, 'CREATOR_VERIFIED'), '/creator');
    expect(_route(AppRole.creator, 'CREATOR_REJECTED'), '/creator');
  });

  test('sans identifiant, type inconnu ou campagne UGC : aucun écran', () {
    expect(_route(AppRole.brand, 'BOOKING_CONFIRMED'), isNull);
    expect(
      _route(AppRole.brand, 'BOOKING_CONFIRMED', {'bookingId': ''}),
      isNull,
    );
    expect(
      _route(AppRole.brand, 'TYPE_DU_FUTUR', {'bookingId': 'bk1'}),
      isNull,
    );
    expect(_route(AppRole.brand, 'UGC_OFFER', {'campaignId': 'k'}), isNull);
    expect(_route(AppRole.brand, null), isNull);
  });

  group('place de marché', () {
    test('candidature reçue : la mission, côté marque seulement', () {
      expect(
        _route(AppRole.brand, 'JOB_APPLICATION_RECEIVED', {'jobId': 'j1'}),
        '/brand/jobs/j1',
      );
      expect(
        _route(AppRole.creator, 'JOB_APPLICATION_RECEIVED', {'jobId': 'j1'}),
        isNull,
      );
    });

    test('candidature retenue : la réservation, sinon la mission', () {
      expect(
        _route(AppRole.creator, 'JOB_APPLICATION_ACCEPTED', {
          'jobId': 'j1',
          'bookingId': 'bk1',
        }),
        '/creator/bookings/bk1',
      );
      expect(
        _route(AppRole.creator, 'JOB_APPLICATION_ACCEPTED', {'jobId': 'j1'}),
        '/creator/jobs/j1',
      );
      expect(
        _route(AppRole.creator, 'JOB_APPLICATION_REJECTED', {'jobId': 'j1'}),
        '/creator/jobs/j1',
      );
    });

    test('commande d’un service : la réservation du créateur', () {
      expect(
        _route(AppRole.creator, 'GIG_ORDER_RECEIVED', {'bookingId': 'bk2'}),
        '/creator/bookings/bk2',
      );
      expect(_route(AppRole.creator, 'GIG_ORDER_RECEIVED', {}), isNull);
    });

    test('devis : l’écran du devis dans l’espace du rôle', () {
      for (final type in [
        'QUOTE_REQUESTED',
        'QUOTE_OFFERED',
        'QUOTE_ACCEPTED',
        'QUOTE_DECLINED',
      ]) {
        expect(
          _route(AppRole.brand, type, {'quoteId': 'q1'}),
          '/brand/quotes/q1',
        );
        expect(
          _route(AppRole.creator, type, {'quoteId': 'q1'}),
          '/creator/quotes/q1',
        );
        expect(_route(AppRole.brand, type, {}), isNull);
      }
    });

    test('invitation d’agence : l’écran agence du créateur seulement', () {
      expect(
        _route(AppRole.creator, 'AGENCY_INVITATION', {}),
        '/creator/agency',
      );
      expect(_route(AppRole.brand, 'AGENCY_INVITATION', {}), isNull);
    });
  });
}
