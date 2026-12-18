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
        'QUOTE_EXPIRED',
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

    test('demande de retrait : la file des retraits, côté admin seulement', () {
      expect(
        _route(AppRole.admin, 'WITHDRAWAL_REQUESTED', {'withdrawalId': 'w1'}),
        '/admin/withdrawals',
      );
      expect(_route(AppRole.creator, 'WITHDRAWAL_REQUESTED', {}), isNull);
      expect(_route(AppRole.brand, 'WITHDRAWAL_REQUESTED', {}), isNull);
    });

    test('retrait : l’historique du portefeuille, côté créateur seulement', () {
      for (final type in ['WITHDRAWAL_PAID', 'WITHDRAWAL_REJECTED']) {
        expect(
          _route(AppRole.creator, type, {'withdrawalId': 'w1'}),
          '/creator/me/wallet/history',
        );
        expect(_route(AppRole.brand, type, {}), isNull);
        expect(_route(AppRole.admin, type, {}), isNull);
      }
    });

    test('pourboire reçu : la réservation', () {
      expect(
        _route(AppRole.creator, 'GRATUITY_RECEIVED', {'bookingId': 'bk3'}),
        '/creator/bookings/bk3',
      );
      expect(_route(AppRole.creator, 'GRATUITY_RECEIVED', {}), isNull);
    });

    test('engagement mensuel : le détail dans l’espace du rôle', () {
      for (final type in [
        'RETAINER_PROPOSED',
        'RETAINER_ACCEPTED',
        'RETAINER_DECLINED',
        'RETAINER_ENDED',
      ]) {
        expect(
          _route(AppRole.brand, type, {'retainerId': 'r1'}),
          '/brand/retainers/r1',
        );
        expect(
          _route(AppRole.creator, type, {'retainerId': 'r1'}),
          '/creator/retainers/r1',
        );
        expect(_route(AppRole.brand, type, {}), isNull);
      }
    });

    test('mois à payer : la réservation du mois, sinon l’engagement', () {
      expect(
        _route(AppRole.brand, 'RETAINER_CYCLE_DUE', {
          'retainerId': 'r1',
          'bookingId': 'bk7',
        }),
        '/brand/bookings/bk7',
      );
      expect(
        _route(AppRole.brand, 'RETAINER_CYCLE_DUE', {'retainerId': 'r1'}),
        '/brand/retainers/r1',
      );
    });

    test('abonnement : l’écran de la marque seulement', () {
      for (final type in [
        'SUBSCRIPTION_ACTIVATED',
        'SUBSCRIPTION_EXPIRING',
        'SUBSCRIPTION_EXPIRED',
      ]) {
        expect(_route(AppRole.brand, type, {}), '/brand/subscription');
        expect(_route(AppRole.creator, type, {}), isNull);
      }
    });

    test("récompense de parrainage : l'écran des offres, pour une marque", () {
      expect(_route(AppRole.brand, 'REFERRAL_REWARDED', {}), '/brand/rewards');
      expect(_route(AppRole.creator, 'REFERRAL_REWARDED', {}), isNull);
    });

    test('support : le ticket pour tout rôle, sinon la liste', () {
      for (final role in AppRole.values) {
        expect(
          _route(role, 'SUPPORT_REPLY', {'ticketId': 't1'}),
          '/support/tickets/t1',
        );
        expect(_route(role, 'SUPPORT_REPLY', {}), '/support');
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

  test('projet : un jalon mène à sa page, sinon au tableau', () {
    for (final type in [
      'MILESTONE_SUBMITTED',
      'MILESTONE_APPROVED',
      'MILESTONE_CHANGES_REQUESTED',
      'TASK_ASSIGNED',
      'PROJECT_REMINDER',
    ]) {
      expect(
        _route(AppRole.brand, type, {'bookingId': 'bk1', 'milestoneId': 'm1'}),
        '/brand/bookings/bk1/project/m1',
        reason: type,
      );
      expect(
        _route(AppRole.creator, type, {'bookingId': 'bk1'}),
        '/creator/bookings/bk1/project',
        reason: type,
      );
      expect(_route(AppRole.admin, type, {'bookingId': 'bk1'}), isNull);
      expect(_route(AppRole.brand, type), isNull);
    }
  });

  test('fichiers de projet : un fichier mène à sa page, sinon à la liste', () {
    for (final type in ['PROJECT_FILE_UPLOADED', 'FILE_COMMENT']) {
      expect(
        _route(AppRole.creator, type, {'bookingId': 'bk1', 'fileId': 'f1'}),
        '/creator/bookings/bk1/project/files/f1',
        reason: type,
      );
      expect(
        _route(AppRole.brand, type, {'bookingId': 'bk1'}),
        '/brand/bookings/bk1/project/files',
        reason: type,
      );
      expect(_route(AppRole.admin, type, {'bookingId': 'bk1'}), isNull);
    }
  });

  test('contrats : un contrat mène à sa page, sinon à la liste', () {
    for (final type in [
      'CONTRACT_PROPOSED',
      'CONTRACT_SIGNED',
      'CONTRACT_DECLINED',
    ]) {
      expect(
        _route(AppRole.creator, type, {'bookingId': 'bk1', 'contractId': 'k1'}),
        '/creator/bookings/bk1/project/contracts/k1',
        reason: type,
      );
      expect(
        _route(AppRole.brand, type, {'bookingId': 'bk1'}),
        '/brand/bookings/bk1/project/contracts',
        reason: type,
      );
      expect(_route(AppRole.admin, type, {'bookingId': 'bk1'}), isNull);
    }
  });

  test('rendez-vous : la liste des rendez-vous du projet', () {
    for (final type in [
      'MEETING_INVITED',
      'MEETING_UPDATED',
      'MEETING_CANCELLED',
      'MEETING_REMINDER',
    ]) {
      expect(
        _route(AppRole.creator, type, {'bookingId': 'bk1', 'meetingId': 'mt1'}),
        '/creator/bookings/bk1/project/meetings',
        reason: type,
      );
      expect(
        _route(AppRole.brand, type, {'bookingId': 'bk1'}),
        '/brand/bookings/bk1/project/meetings',
        reason: type,
      );
      expect(_route(AppRole.admin, type, {'bookingId': 'bk1'}), isNull);
      expect(_route(AppRole.brand, type), isNull);
    }
  });
}
