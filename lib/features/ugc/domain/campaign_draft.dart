import 'package:yougc/core/forms/validators.dart';
import 'package:yougc_api/yougc_api.dart';

/// Grandeur que la marque fixe à l'étape « taille » : le serveur en déduit les
/// deux autres (`POST /ugc/campaigns/estimate`).
enum CampaignSizeMode { creators, budget, reach }

/// Réponses de l'assistant de campagne (7 étapes), gardées sur l'appareil
/// jusqu'à la création : le serveur exige déjà `name`, `objective`,
/// `productType` **et** une des trois grandeurs du plan pour créer.
class CampaignDraft {
  const new({
    this.name = '',
    this.objective,
    this.productType = '',
    this.productDescription = '',
    this.shipsProduct,
    this.platforms = const [],
    this.formats = const [],
    this.tone = '',
    this.countries = const [],
    this.startDate,
    this.endDate,
    this.sizeMode = CampaignSizeMode.creators,
    this.sizeText = '',
    this.plan,
  });

  /// Brouillon pré-rempli depuis une campagne existante (`SETUP`).
  factory fromCampaign(CampaignView c) => CampaignDraft(
    name: c.name ?? '',
    objective: c.objective,
    productType: c.productType ?? '',
    productDescription: c.productDescription ?? '',
    shipsProduct: c.shipsProduct,
    platforms: [
      for (final p in c.platforms ?? const <String>[])
        SocialPlatform.values.firstWhere(
          (v) => v.name == p,
          orElse: () => SocialPlatform.unknownDefaultOpenApi,
        ),
    ],
    formats: c.formats ?? const [],
    tone: c.tone ?? '',
    countries: c.targetCountries ?? const [],
    startDate: c.startDate,
    endDate: c.endDate,
    sizeText: '${c.expectedCreators ?? ''}',
    plan: PlanView(
      expectedCreators: c.expectedCreators,
      budgetTotal: c.budgetTotal,
      estimatedReach: c.targetReach,
    ),
  );

  final String name;
  final CampaignObjective? objective;
  final String productType;
  final String productDescription;

  /// `null` : laisser le serveur décider (oui pour l'envoi de produits).
  final bool? shipsProduct;
  final List<SocialPlatform> platforms;
  final List<String> formats;
  final String tone;
  final List<String> countries;
  final DateTime? startDate;
  final DateTime? endDate;
  final CampaignSizeMode sizeMode;

  /// Saisie brute de la grandeur choisie (nombre de créateurs, budget, reach).
  final String sizeText;

  /// Dernière estimation **du serveur** pour [sizeMode] et [sizeText].
  final PlanView? plan;

  CampaignDraft copyWith({
    String? name,
    CampaignObjective? objective,
    String? productType,
    String? productDescription,
    bool? shipsProduct,
    List<SocialPlatform>? platforms,
    List<String>? formats,
    String? tone,
    List<String>? countries,
    DateTime? startDate,
    DateTime? endDate,
    bool clearDates = false,
    CampaignSizeMode? sizeMode,
    String? sizeText,
    PlanView? plan,
    bool clearPlan = false,
  }) => CampaignDraft(
    name: name ?? this.name,
    objective: objective ?? this.objective,
    productType: productType ?? this.productType,
    productDescription: productDescription ?? this.productDescription,
    shipsProduct: shipsProduct ?? this.shipsProduct,
    platforms: platforms ?? this.platforms,
    formats: formats ?? this.formats,
    tone: tone ?? this.tone,
    countries: countries ?? this.countries,
    startDate: clearDates ? null : (startDate ?? this.startDate),
    endDate: clearDates ? null : (endDate ?? this.endDate),
    sizeMode: sizeMode ?? this.sizeMode,
    sizeText: sizeText ?? this.sizeText,
    plan: clearPlan ? null : (plan ?? this.plan),
  );

  /// Valeur saisie à l'étape « taille », `null` si absente ou invalide.
  num? get sizeValue => switch (sizeMode) {
    CampaignSizeMode.budget => FormValidators.parseMoney(sizeText),
    CampaignSizeMode.creators || CampaignSizeMode.reach => int.tryParse(
      sizeText.trim().replaceAll(RegExp(r'\s'), ''),
    ),
  };

  /// Requête d'estimation : **une seule** grandeur (contrat).
  PlanRequest? get planRequest {
    final value = sizeValue;
    if (value == null || value <= 0) return null;
    return switch (sizeMode) {
      CampaignSizeMode.creators => PlanRequest(expectedCreators: value.toInt()),
      CampaignSizeMode.budget => PlanRequest(budgetTotal: value),
      CampaignSizeMode.reach => PlanRequest(targetReach: value.toInt()),
    };
  }

  /// Requête de création / mise à jour. Seule la grandeur choisie est envoyée :
  /// le serveur recalcule le plan comme dans l'estimation.
  CampaignRequest? get request {
    final objective = this.objective;
    final plan = planRequest;
    if (objective == null || plan == null) return null;
    String? clean(String s) => s.trim().isEmpty ? null : s.trim();
    return CampaignRequest(
      name: name.trim(),
      objective: objective,
      productType: productType.trim(),
      productDescription: clean(productDescription),
      expectedCreators: plan.expectedCreators,
      budgetTotal: plan.budgetTotal,
      targetReach: plan.targetReach,
      startDate: startDate,
      endDate: endDate,
      tone: clean(tone),
      platforms: platforms,
      targetCountries: countries,
      formats: formats,
      shipsProduct: shipsProduct,
    );
  }
}
