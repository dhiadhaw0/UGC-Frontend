import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/features/ugc/application/campaign_wizard_controller.dart';
import 'package:yougc/features/ugc/domain/campaign_draft.dart';
import 'package:yougc_api/yougc_api.dart';

CampaignDraft complete() => const CampaignDraft(
  name: 'Été',
  objective: CampaignObjective.UGC_CREATION,
  productType: 'Crème',
  platforms: [SocialPlatform.TIKTOK],
  sizeText: '10',
);

void main() {
  group('CampaignDraft : une seule grandeur de taille', () {
    test('nombre de créateurs', () {
      final request = complete().planRequest!;
      expect(request.toJson(), {'expectedCreators': 10});
    });

    test('budget : virgule ou point, jamais plus de trois décimales', () {
      final draft = complete().copyWith(
        sizeMode: CampaignSizeMode.budget,
        sizeText: '2500,50',
      );
      expect(draft.planRequest!.toJson(), {'budgetTotal': 2500.5});
      expect(draft.copyWith(sizeText: '2500,5055').planRequest, isNull);
    });

    test('portée visée', () {
      final draft = complete().copyWith(
        sizeMode: CampaignSizeMode.reach,
        sizeText: '100 000',
      );
      expect(draft.planRequest!.toJson(), {'targetReach': 100000});
    });

    test('saisie vide, nulle ou invalide : pas de requête', () {
      for (final text in ['', '0', 'abc', '-3']) {
        expect(
          complete().copyWith(sizeText: text).planRequest,
          isNull,
          reason: text,
        );
      }
    });

    test("la création n'envoie que la grandeur choisie", () {
      final request = complete().request!;
      expect(request.expectedCreators, 10);
      expect(request.budgetTotal, isNull);
      expect(request.targetReach, isNull);
      expect(request.name, 'Été');
      expect(request.platforms, [SocialPlatform.TIKTOK]);
    });

    test('sans objectif ou sans taille : pas de requête de création', () {
      expect(const CampaignDraft(sizeText: '10').request, isNull);
      expect(complete().copyWith(sizeText: '').request, isNull);
    });

    test('les textes vides ne sont pas envoyés', () {
      final request = complete().copyWith(tone: '  ').request!;
      expect(request.tone, isNull);
      expect(request.productDescription, isNull);
    });
  });

  group('CampaignDraft.fromCampaign', () {
    test('reprend les réponses, un réseau inconnu reste inconnu', () {
      final draft = CampaignDraft.fromCampaign(
        CampaignView(
          name: 'Été',
          objective: CampaignObjective.EVENT,
          productType: 'Crème',
          platforms: ['TIKTOK', 'MYSPACE'],
          expectedCreators: 8,
          budgetTotal: 4000,
        ),
      );
      expect(draft.name, 'Été');
      expect(draft.platforms, [
        SocialPlatform.TIKTOK,
        SocialPlatform.unknownDefaultOpenApi,
      ]);
      expect(draft.plan?.expectedCreators, 8);
      expect(draft.sizeText, '8');
    });
  });

  group('CampaignWizardState.canContinue', () {
    bool can(CampaignStep step, CampaignDraft draft) =>
        CampaignWizardState(draft: draft, step: step).canContinue;

    test('objectif : nom et objectif', () {
      expect(can(CampaignStep.objective, const CampaignDraft()), isFalse);
      expect(
        can(
          CampaignStep.objective,
          const CampaignDraft(name: 'x', objective: CampaignObjective.EVENT),
        ),
        isTrue,
      );
    });

    test('produit : type obligatoire', () {
      expect(can(CampaignStep.product, const CampaignDraft()), isFalse);
      expect(
        can(CampaignStep.product, const CampaignDraft(productType: 'x')),
        isTrue,
      );
    });

    test('réseaux : au moins un', () {
      expect(can(CampaignStep.platforms, const CampaignDraft()), isFalse);
      expect(can(CampaignStep.platforms, complete()), isTrue);
    });

    test('dates : facultatives, mais cohérentes', () {
      expect(can(CampaignStep.dates, const CampaignDraft()), isTrue);
      final inverted = CampaignDraft(
        startDate: DateTime(2027, 3, 5),
        endDate: DateTime(2027, 3),
      );
      expect(can(CampaignStep.dates, inverted), isFalse);
    });

    test('taille : il faut le plan du serveur', () {
      expect(can(CampaignStep.size, complete()), isFalse);
      expect(
        can(
          CampaignStep.size,
          complete().copyWith(plan: PlanView(expectedCreators: 10)),
        ),
        isTrue,
      );
    });
  });

  group('CampaignWizardController', () {
    ProviderContainer container() {
      final c = ProviderContainer(retry: (_, _) => null);
      addTearDown(c.dispose);
      return c;
    }

    test('changer la grandeur efface le plan du serveur', () {
      final c = container();
      final notifier = c.read(campaignWizardProvider(null).notifier)
        ..seed(complete().copyWith(plan: PlanView(expectedCreators: 10)));
      expect(c.read(campaignWizardProvider(null)).draft.plan, isNotNull);

      notifier.update((d) => d.copyWith(name: 'Autre nom'));
      expect(
        c.read(campaignWizardProvider(null)).draft.plan,
        isNotNull,
        reason: 'un autre champ ne change pas le plan',
      );

      notifier.update((d) => d.copyWith(sizeText: '12'));
      expect(c.read(campaignWizardProvider(null)).draft.plan, isNull);

      notifier
        ..update((d) => d.copyWith(plan: PlanView(expectedCreators: 12)))
        ..update((d) => d.copyWith(sizeMode: CampaignSizeMode.budget));
      expect(c.read(campaignWizardProvider(null)).draft.plan, isNull);
    });

    test('avancer et reculer, sans dépasser les bornes', () {
      final c = container();
      final notifier = c.read(campaignWizardProvider(null).notifier);
      expect(c.read(campaignWizardProvider(null)).step, CampaignStep.objective);

      notifier.back();
      expect(c.read(campaignWizardProvider(null)).step, CampaignStep.objective);

      notifier.next();
      expect(
        c.read(campaignWizardProvider(null)).step,
        CampaignStep.objective,
        reason: 'étape incomplète : on ne passe pas',
      );

      notifier
        ..seed(complete())
        ..next();
      expect(c.read(campaignWizardProvider(null)).step, CampaignStep.product);

      notifier.back();
      expect(c.read(campaignWizardProvider(null)).step, CampaignStep.objective);
    });

    test("goTo ouvre l'étape demandée", () {
      final c = container();
      c.read(campaignWizardProvider(null).notifier).goTo(CampaignStep.recap);
      expect(c.read(campaignWizardProvider(null)).step, CampaignStep.recap);
    });
  });
}
