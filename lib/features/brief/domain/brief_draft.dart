import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:yougc_api/yougc_api.dart';

part 'brief_draft.freezed.dart';

/// Écrans du Smart Brief. Le **type de production** vient du catalogue et le
/// **récapitulatif** porte le mode de réservation : les cinq questions
/// (objectif, style, lieu, dates, budget) sont celles du spec.
enum BriefStep {
  type,
  objective,
  style,
  location,
  dates,
  budget,
  recap;

  /// Les cinq questions, dans l'ordre.
  static const List<BriefStep> questions = [
    objective,
    style,
    location,
    dates,
    budget,
  ];

  /// Rang 1 à 5 d'une question, `null` pour le type et le récapitulatif.
  int? get questionNumber {
    final i = questions.indexOf(this);
    return i < 0 ? null : i + 1;
  }
}

/// Réponses saisies, telles que le serveur les connaît (un brouillon est
/// toujours relu du serveur : il en est la source de vérité).
@freezed
abstract class BriefDraft with _$BriefDraft {
  const factory({
    String? id,
    String? productionTypeId,
    @Default('') String objective,
    @Default('') String style,
    @Default('') String location,
    DateTime? timelineStart,
    DateTime? timelineEnd,
    BudgetTier? budgetTier,
    num? budgetAmount,
    CampaignSize? campaignSize,
    BookingMode? bookingMode,
    BriefStatus? status,
  }) = _BriefDraft;

  const new _();

  factory fromView(BriefView view) => BriefDraft(
    id: view.id,
    productionTypeId: view.productionTypeId,
    objective: view.objective ?? '',
    style: view.style ?? '',
    location: view.location ?? '',
    timelineStart: view.timelineStart,
    timelineEnd: view.timelineEnd,
    budgetTier: view.budgetTier,
    budgetAmount: view.budgetAmount,
    campaignSize: view.campaignSize,
    bookingMode: view.bookingMode,
    status: view.status,
  );

  /// Une question est répondue quand ses champs sont renseignés.
  bool isAnswered(BriefStep step) => switch (step) {
    BriefStep.type => productionTypeId != null,
    BriefStep.objective => objective.trim().isNotEmpty,
    BriefStep.style => style.trim().isNotEmpty,
    BriefStep.location => location.trim().isNotEmpty,
    BriefStep.dates => timelineStart != null && timelineEnd != null,
    BriefStep.budget => budgetTier != null && budgetAmount != null,
    BriefStep.recap => false,
  };

  /// Reprise d'un brouillon : première question sans réponse, sinon le
  /// récapitulatif.
  BriefStep get firstIncompleteStep {
    if (productionTypeId == null) return BriefStep.type;
    for (final q in BriefStep.questions) {
      if (!isAnswered(q)) return q;
    }
    return BriefStep.recap;
  }

  /// Nombre de questions répondues (0 à 5), pour la barre de progression.
  int get answeredCount => BriefStep.questions.where(isAnswered).length;
}

/// Écran qui porte un champ renvoyé en erreur par le serveur.
BriefStep stepOfField(String field) => switch (field) {
  'productionTypeId' => BriefStep.type,
  'objective' => BriefStep.objective,
  'style' => BriefStep.style,
  'location' => BriefStep.location,
  'timelineStart' || 'timelineEnd' => BriefStep.dates,
  'budgetTier' || 'budgetAmount' || 'campaignSize' => BriefStep.budget,
  _ => BriefStep.recap, // bookingMode et le reste
};
