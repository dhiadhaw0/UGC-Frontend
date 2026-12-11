import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/features/brief/domain/brief_draft.dart';
import 'package:yougc_api/yougc_api.dart';

void main() {
  group('BriefStep', () {
    test('cinq questions numérotées de 1 à 5', () {
      expect(BriefStep.questions, hasLength(5));
      expect(BriefStep.questions.map((s) => s.questionNumber), [1, 2, 3, 4, 5]);
      expect(BriefStep.type.questionNumber, isNull);
      expect(BriefStep.recap.questionNumber, isNull);
    });
  });

  group('BriefDraft.firstIncompleteStep (reprise)', () {
    const complete = BriefDraft(
      id: 'b1',
      productionTypeId: 't1',
      objective: 'a',
      style: 'b',
      location: 'c',
      budgetTier: BudgetTier.STANDARD,
      budgetAmount: 100,
    );
    final dated = complete.copyWith(
      timelineStart: DateTime(2027, 3),
      timelineEnd: DateTime(2027, 3, 5),
    );

    test('sans type : choix du type', () {
      expect(const BriefDraft().firstIncompleteStep, BriefStep.type);
    });

    test('première question sans réponse', () {
      expect(
        const BriefDraft(productionTypeId: 't1').firstIncompleteStep,
        BriefStep.objective,
      );
      expect(
        const BriefDraft(
          productionTypeId: 't1',
          objective: 'a',
        ).firstIncompleteStep,
        BriefStep.style,
      );
      expect(
        const BriefDraft(
          productionTypeId: 't1',
          objective: 'a',
          style: 'b',
          location: ' ',
        ).firstIncompleteStep,
        BriefStep.location,
        reason: "un lieu vide d'espaces n'est pas une réponse",
      );
      expect(complete.firstIncompleteStep, BriefStep.dates);
    });

    test('un trou est repéré même si les réponses suivantes existent', () {
      final gap = dated.copyWith(style: '');
      expect(gap.firstIncompleteStep, BriefStep.style);
    });

    test('tout répondu : récapitulatif', () {
      expect(dated.firstIncompleteStep, BriefStep.recap);
    });

    test('budget : il faut le palier ET le montant', () {
      expect(
        dated.copyWith(budgetAmount: null).isAnswered(BriefStep.budget),
        isFalse,
      );
      expect(
        dated.copyWith(budgetTier: null).isAnswered(BriefStep.budget),
        isFalse,
      );
    });

    test('nombre de questions répondues', () {
      expect(const BriefDraft().answeredCount, 0);
      expect(dated.answeredCount, 5);
    });
  });

  test('BriefDraft.fromView lit les réponses du serveur', () {
    final draft = BriefDraft.fromView(
      BriefView.fromJson({
        'id': 'b1',
        'productionTypeId': 't1',
        'objective': 'Lancer',
        'timelineStart': '2027-03-01',
        'budgetTier': 'PREMIUM',
        'budgetAmount': 1234.5,
        'bookingMode': 'BUILD',
        'status': 'DRAFT',
      }),
    );

    expect(draft.objective, 'Lancer');
    expect(draft.style, '', reason: 'absent = vide');
    expect(draft.timelineStart, DateTime(2027, 3));
    expect(draft.budgetTier, BudgetTier.PREMIUM);
    expect(draft.budgetAmount, 1234.5);
    expect(draft.bookingMode, BookingMode.BUILD);
    expect(draft.status, BriefStatus.DRAFT);
  });

  group('stepOfField : écran qui porte un champ en erreur', () {
    test('chaque champ du brief', () {
      expect(stepOfField('objective'), BriefStep.objective);
      expect(stepOfField('style'), BriefStep.style);
      expect(stepOfField('location'), BriefStep.location);
      expect(stepOfField('timelineStart'), BriefStep.dates);
      expect(stepOfField('timelineEnd'), BriefStep.dates);
      expect(stepOfField('budgetTier'), BriefStep.budget);
      expect(stepOfField('budgetAmount'), BriefStep.budget);
      expect(stepOfField('campaignSize'), BriefStep.budget);
      expect(stepOfField('bookingMode'), BriefStep.recap);
      expect(stepOfField('productionTypeId'), BriefStep.type);
      expect(stepOfField('inconnu'), BriefStep.recap);
    });
  });
}
