import 'package:flutter_test/flutter_test.dart';
import 'package:yougc_api/yougc_api.dart';

/// Contrat entre l'app et le backend : le client généré depuis
/// `docs/openapi.json` doit compiler (donc ce fichier compile) et se comporter
/// comme le spec l'exige.
void main() {
  group('client généré', () {
    test('les enums du backend existent, avec une valeur « inconnue »', () {
      // Un enum par type, partagé entre tous les modèles (pas une copie par modèle).
      expect(BookingStatus.values, contains(BookingStatus.DISPUTED));
      expect(PaymentStatus.values, contains(PaymentStatus.ESCROWED));
      expect(CreativeRole.values, contains(CreativeRole.UGC_CREATOR));
      expect(
        CreatorCampaignStatus.values,
        contains(CreatorCampaignStatus.REMOVED),
      );

      for (final all in <List<Enum>>[
        BookingStatus.values,
        PaymentStatus.values,
        DeliveryStatus.values,
        CreatorCampaignStatus.values,
        UserType.values,
      ]) {
        expect(
          all.map((e) => e.name),
          contains('unknownDefaultOpenApi'),
          reason: '${all.first.runtimeType}',
        );
      }
    });

    test('une réponse de connexion se désérialise', () {
      final response = TokenResponse.fromJson({
        'accessToken': 'a',
        'refreshToken': 'r',
        'tokenType': 'Bearer',
        'expiresIn': 900,
        'user': {
          'id': '3f2b6c1e-0000-4000-8000-000000000001',
          'email': 'marque@example.com',
          'userType': 'BRAND',
          'emailVerified': true,
          'status': 'ACTIVE',
        },
      });

      expect(response.expiresIn, 900);
      expect(response.user?.userType, UserType.BRAND);
      expect(response.user?.emailVerified, isTrue);
    });

    test('un statut inconnu (backend plus récent) ne fait pas planter', () {
      // Le backend ajoute demain `ON_HOLD` : l'app doit toujours s'ouvrir.
      final view = BookingSummaryView.fromJson({
        'id': '3f2b6c1e-0000-4000-8000-000000000002',
        'status': 'ON_HOLD',
        'memberCount': 3,
      });

      expect(view.status, BookingStatus.unknownDefaultOpenApi);
      expect(view.memberCount, 3);
    });

    test('un rôle inconnu dans une liste ne fait pas planter', () {
      final creator = CreatorSummaryView.fromJson({
        'id': '3f2b6c1e-0000-4000-8000-000000000003',
        'displayName': 'Léa',
        'primaryRole': 'PHOTOGRAPHER',
        'secondaryRoles': ['VIDEOGRAPHER', 'DRONE_PILOT'],
        'available': true,
        'ratingCount': 0,
      });

      expect(creator.secondaryRoles, [
        CreativeRole.VIDEOGRAPHER,
        CreativeRole.unknownDefaultOpenApi,
      ]);
    });

    test(
      'les montants arrivent en nombres (jamais calculés en double côté app)',
      () {
        final payment = PayIntentView.fromJson({
          'paymentId': '3f2b6c1e-0000-4000-8000-000000000004',
          'paymentIntentId': 'pi_123',
          'clientSecret': 'secret',
          'amount': 1234.5,
          'currency': 'EUR',
          'status': 'PENDING',
        });

        // Le contrat expose un `num` : la conversion en Decimal / centimes se fera
        // dans le domaine (phase F5), pas dans ce modèle généré.
        expect(payment.amount, 1234.5);
        expect(payment.status, PaymentStatus.PENDING);
      },
    );

    test('BriefView = brief de production, UgcBriefView = brief UGC', () {
      // Contrat corrigé par openapi/prepare_spec.mjs (collision de noms côté
      // backend) : le brief de production doit porter ses réponses.
      final brief = BriefView.fromJson({
        'id': 'b1',
        'productionTypeId': 't1',
        'objective': 'Lancer',
        'style': 'Luxe',
        'location': 'Paris',
        'timelineStart': '2027-03-01',
        'timelineEnd': '2027-03-05',
        'budgetTier': 'STANDARD',
        'budgetAmount': 2500,
        'currency': 'EUR',
        'campaignSize': 'M',
        'bookingMode': 'SUGGEST',
        'status': 'MATCHED',
      });
      expect(brief.objective, 'Lancer');
      expect(brief.status, BriefStatus.MATCHED);
      expect(brief.bookingMode, BookingMode.SUGGEST);
      expect(brief.campaignSize, CampaignSize.M);

      final ugc = UgcBriefView.fromJson({
        'id': 'u1',
        'campaignId': 'k1',
        'text': 'Brief UGC',
        'generatedBy': 'AI',
      });
      expect(ugc.campaignId, 'k1');
      expect(ugc.generatedBy, UgcBriefSource.AI);
    });

    test("une requête de brief n'envoie que les champs renseignés", () {
      // `PUT /briefs/{id}` fusionne : un champ absent est conservé côté serveur.
      expect(BriefRequest(objective: 'x').toJson(), {'objective': 'x'});
      expect(
        BriefRequest(budgetTier: BudgetTier.PREMIUM, budgetAmount: 10).toJson(),
        {'budgetTier': 'PREMIUM', 'budgetAmount': 10},
      );
    });
  });
}
