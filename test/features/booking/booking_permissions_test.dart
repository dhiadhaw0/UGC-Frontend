import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/features/booking/domain/booking_permissions.dart';
import 'package:yougc_api/yougc_api.dart';

BookingMemberView _member(
  String id,
  String creator,
  MemberInviteStatus status, {
  String? replacedBy,
}) => BookingMemberView(
  id: id,
  creatorId: creator,
  inviteStatus: status,
  replacedByMemberId: replacedBy,
);

BookingView _booking(
  BookingStatus status,
  List<BookingMemberView> members, {
  List<CreativeRole> unfilled = const [],
}) => BookingView(
  id: 'bk1',
  status: status,
  members: members,
  unfilledRoles: unfilled,
);

BookingPermissions _of(AppRole role, BookingView booking, {String? me}) =>
    BookingPermissions.of(role: role, booking: booking, myCreatorId: me);

void main() {
  final pending = _booking(BookingStatus.PENDING, [
    _member('m1', 'c1', MemberInviteStatus.INVITED),
    _member('m2', 'c2', MemberInviteStatus.ACCEPTED),
  ]);

  group('annulation (marque seulement, depuis PENDING ou CONFIRMED)', () {
    test('marque', () {
      expect(_of(AppRole.brand, pending).canCancel, isTrue);
      expect(
        _of(AppRole.brand, _booking(BookingStatus.CONFIRMED, [])).canCancel,
        isTrue,
      );
    });

    test('jamais le créateur', () {
      expect(_of(AppRole.creator, pending, me: 'c1').canCancel, isFalse);
    });

    test('pas depuis un autre statut', () {
      for (final s in [
        BookingStatus.IN_PROGRESS,
        BookingStatus.DELIVERED,
        BookingStatus.COMPLETED,
        BookingStatus.CANCELLED,
        BookingStatus.DISPUTED,
        BookingStatus.unknownDefaultOpenApi,
      ]) {
        expect(
          _of(AppRole.brand, _booking(s, [])).canCancel,
          isFalse,
          reason: '$s',
        );
      }
    });
  });

  group('chat : ouvert à partir de la confirmation', () {
    test('selon le statut', () {
      expect(_of(AppRole.brand, pending).canOpenChat, isFalse);
      expect(
        _of(AppRole.brand, _booking(BookingStatus.CANCELLED, [])).canOpenChat,
        isFalse,
      );
      for (final s in [
        BookingStatus.CONFIRMED,
        BookingStatus.IN_PROGRESS,
        BookingStatus.DELIVERED,
        BookingStatus.COMPLETED,
        BookingStatus.DISPUTED,
      ]) {
        expect(
          _of(AppRole.brand, _booking(s, [])).canOpenChat,
          isTrue,
          reason: '$s',
        );
      }
    });
  });

  group('invitation du créateur', () {
    test('ma ligne invitée sur une réservation en attente', () {
      final p = _of(AppRole.creator, pending, me: 'c1');

      expect(p.pendingInvitation?.id, 'm1');
    });

    test("déjà acceptée, ou ligne d'un autre : rien à répondre", () {
      expect(_of(AppRole.creator, pending, me: 'c2').pendingInvitation, isNull);
      expect(_of(AppRole.creator, pending, me: 'c9').pendingInvitation, isNull);
    });

    test('réservation plus en attente : rien à répondre', () {
      final confirmed = _booking(BookingStatus.CONFIRMED, [
        _member('m1', 'c1', MemberInviteStatus.INVITED),
      ]);

      expect(
        _of(AppRole.creator, confirmed, me: 'c1').pendingInvitation,
        isNull,
      );
    });

    test("la marque n'a jamais d'invitation à traiter", () {
      expect(_of(AppRole.brand, pending, me: 'c1').pendingInvitation, isNull);
    });

    test('profil créateur pas encore chargé : rien', () {
      expect(_of(AppRole.creator, pending).pendingInvitation, isNull);
    });
  });

  group("indicateurs d'affichage (le serveur reste juge)", () {
    test('en attente des réponses', () {
      expect(_of(AppRole.brand, pending).waitingForCreators, isTrue);
      expect(_of(AppRole.brand, pending).allAccepted, isFalse);
    });

    test('tous ont accepté', () {
      final all = _booking(BookingStatus.PENDING, [
        _member('m1', 'c1', MemberInviteStatus.ACCEPTED),
        _member('m2', 'c2', MemberInviteStatus.ACCEPTED),
      ]);

      expect(_of(AppRole.brand, all).allAccepted, isTrue);
      expect(_of(AppRole.brand, all).waitingForCreators, isFalse);
    });

    test('un rôle non pourvu empêche « tous ont accepté »', () {
      final gap = _booking(
        BookingStatus.PENDING,
        [_member('m1', 'c1', MemberInviteStatus.ACCEPTED)],
        unfilled: [CreativeRole.MUA],
      );

      expect(_of(AppRole.brand, gap).allAccepted, isFalse);
    });

    test('un membre remplacé ou refusé ne compte plus', () {
      final replaced = _booking(BookingStatus.PENDING, [
        _member('m1', 'c1', MemberInviteStatus.DECLINED, replacedBy: 'm3'),
        _member('m3', 'c3', MemberInviteStatus.ACCEPTED),
      ]);

      expect(_of(AppRole.brand, replaced).allAccepted, isTrue);
    });

    test('réservation sans membre : jamais « tous ont accepté »', () {
      expect(
        _of(AppRole.brand, _booking(BookingStatus.PENDING, [])).allAccepted,
        isFalse,
      );
    });
  });

  group('paiement (marque seulement, tout le monde a accepté)', () {
    final ready = _booking(BookingStatus.PENDING, [
      _member('m1', 'c1', MemberInviteStatus.ACCEPTED),
    ]);

    test('la marque paie quand tous ont accepté', () {
      expect(_of(AppRole.brand, ready).canPay, isTrue);
    });

    test("jamais le créateur, ni l'admin", () {
      expect(_of(AppRole.creator, ready, me: 'c1').canPay, isFalse);
      expect(_of(AppRole.admin, ready).canPay, isFalse);
    });

    test("pas tant qu'une invitation est en attente", () {
      expect(_of(AppRole.brand, pending).canPay, isFalse);
    });

    test('pas depuis un autre statut (déjà payé, annulé…)', () {
      for (final s in [
        BookingStatus.CONFIRMED,
        BookingStatus.CANCELLED,
        BookingStatus.IN_PROGRESS,
        BookingStatus.unknownDefaultOpenApi,
      ]) {
        final booking = _booking(s, [
          _member('m1', 'c1', MemberInviteStatus.ACCEPTED),
        ]);
        expect(_of(AppRole.brand, booking).canPay, isFalse, reason: '$s');
      }
    });

    test('pas avec un rôle à pourvoir', () {
      final gap = _booking(
        BookingStatus.PENDING,
        [_member('m1', 'c1', MemberInviteStatus.ACCEPTED)],
        unfilled: [CreativeRole.PHOTOGRAPHER],
      );
      expect(_of(AppRole.brand, gap).canPay, isFalse);
    });
  });

  group('livraison, avis et litige', () {
    BookingView at(BookingStatus status) => _booking(status, [
      _member('m1', 'c1', MemberInviteStatus.ACCEPTED),
      _member('m2', 'c2', MemberInviteStatus.DECLINED),
    ]);

    test("la marque et le créateur de l'équipe voient les livraisons", () {
      for (final s in [
        BookingStatus.CONFIRMED,
        BookingStatus.IN_PROGRESS,
        BookingStatus.DELIVERED,
        BookingStatus.COMPLETED,
        BookingStatus.DISPUTED,
      ]) {
        expect(_of(AppRole.brand, at(s)).showDeliveries, isTrue, reason: '$s');
        expect(
          _of(AppRole.creator, at(s), me: 'c1').showDeliveries,
          isTrue,
          reason: '$s',
        );
      }
      expect(
        _of(AppRole.brand, at(BookingStatus.PENDING)).showDeliveries,
        isFalse,
      );
      expect(
        _of(AppRole.brand, at(BookingStatus.CANCELLED)).showDeliveries,
        isFalse,
      );
    });

    test('un créateur refusé ou étranger ne voit rien', () {
      final booking = at(BookingStatus.IN_PROGRESS);
      expect(_of(AppRole.creator, booking, me: 'c2').showDeliveries, isFalse);
      expect(_of(AppRole.creator, booking, me: 'c9').canDispute, isFalse);
      expect(_of(AppRole.creator, booking).canDeliver, isFalse);
    });

    test('seul le créateur livre, tant que la production est active', () {
      for (final s in [
        BookingStatus.CONFIRMED,
        BookingStatus.IN_PROGRESS,
        BookingStatus.DELIVERED,
      ]) {
        expect(_of(AppRole.creator, at(s), me: 'c1').canDeliver, isTrue);
        expect(_of(AppRole.brand, at(s)).canDeliver, isFalse);
      }
      expect(
        _of(AppRole.creator, at(BookingStatus.COMPLETED), me: 'c1').canDeliver,
        isFalse,
      );
      expect(
        _of(AppRole.creator, at(BookingStatus.DISPUTED), me: 'c1').canDeliver,
        isFalse,
      );
    });

    test('avis : seulement après COMPLETED', () {
      expect(_of(AppRole.brand, at(BookingStatus.COMPLETED)).canReview, isTrue);
      expect(
        _of(AppRole.creator, at(BookingStatus.COMPLETED), me: 'c1').canReview,
        isTrue,
      );
      for (final s in [
        BookingStatus.DELIVERED,
        BookingStatus.DISPUTED,
        BookingStatus.CANCELLED,
      ]) {
        expect(_of(AppRole.brand, at(s)).canReview, isFalse, reason: '$s');
      }
      expect(
        _of(AppRole.admin, at(BookingStatus.COMPLETED)).canReview,
        isFalse,
      );
    });

    test(
      'pourboire : la marque seulement, une fois la réservation terminée',
      () {
        final done = at(BookingStatus.COMPLETED);
        expect(_of(AppRole.brand, done).canTip, isTrue);
        expect(_of(AppRole.brand, done).showGratuities, isTrue);
        // Le créateur voit ce qu'il a reçu mais n'en offre pas.
        final creator = _of(AppRole.creator, done, me: 'c1');
        expect(creator.showGratuities, isTrue);
        expect(creator.canTip, isFalse);
        // L'admin ne participe pas à la réservation.
        expect(_of(AppRole.admin, done).showGratuities, isFalse);
        expect(_of(AppRole.admin, done).canTip, isFalse);
        for (final s in [
          BookingStatus.PENDING,
          BookingStatus.IN_PROGRESS,
          BookingStatus.DELIVERED,
          BookingStatus.DISPUTED,
          BookingStatus.CANCELLED,
        ]) {
          expect(_of(AppRole.brand, at(s)).canTip, isFalse, reason: '$s');
          expect(
            _of(AppRole.brand, at(s)).showGratuities,
            isFalse,
            reason: '$s',
          );
        }
      },
    );

    test('litige : seulement depuis IN_PROGRESS ou DELIVERED', () {
      for (final s in [BookingStatus.IN_PROGRESS, BookingStatus.DELIVERED]) {
        expect(_of(AppRole.brand, at(s)).canDispute, isTrue, reason: '$s');
        expect(
          _of(AppRole.creator, at(s), me: 'c1').canDispute,
          isTrue,
          reason: '$s',
        );
      }
      for (final s in [
        BookingStatus.PENDING,
        BookingStatus.CONFIRMED,
        BookingStatus.COMPLETED,
        BookingStatus.DISPUTED,
        BookingStatus.CANCELLED,
      ]) {
        expect(_of(AppRole.brand, at(s)).canDispute, isFalse, reason: '$s');
      }
    });
  });
}
