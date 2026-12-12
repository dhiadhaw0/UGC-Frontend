import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:yougc_api/yougc_api.dart';

part 'creator_filters.freezed.dart';

/// Tris proposés (champs acceptés par le backend : `ratingAvg`, `rateMin`,
/// `rateMax`, `experienceYears`…).
enum CreatorSort {
  bestRated('ratingAvg,desc'),
  rateAscending('rateMin,asc'),
  rateDescending('rateMax,desc'),
  mostExperienced('experienceYears,desc');

  new(this.param);

  /// Valeur du paramètre `sort` (format Spring).
  final String param;
}

/// Critères de recherche de créateurs. Un changement relance la recherche
/// depuis la première page.
@freezed
abstract class CreatorFilters with _$CreatorFilters {
  const factory({
    String? query,
    CreativeRole? role,

    /// Code pays ISO à 2 lettres.
    String? country,
    BudgetTier? budgetTier,
    num? minRate,
    num? maxRate,
    @Default(false) bool availableOnly,

    /// Compétence ou mot-clé (contient, sans tenir compte de la casse).
    String? skill,

    /// Langue parlée (code ISO 639-1 en minuscules).
    String? language,
    Sector? sector,

    /// Badge de confiance (calculé par le serveur, rafraîchi chaque heure).
    CreatorBadge? badge,

    /// Délai habituel maximal, en jours.
    int? maxTurnaroundDays,

    /// Note minimale (un créateur sans avis n'y répond jamais).
    num? minRating,
    DateTime? availableFrom,
    DateTime? availableTo,
    @Default(CreatorSort.bestRated) CreatorSort sort,
  }) = _CreatorFilters;

  const new _();

  /// Nombre de filtres actifs (hors recherche texte et tri), pour le badge du
  /// bouton « Filtres ».
  int get activeCount =>
      [
        role,
        country,
        budgetTier,
        minRate,
        maxRate,
        availableFrom ?? availableTo,
        skill,
        language,
        sector,
        badge,
        maxTurnaroundDays,
        minRating,
      ].where((v) => v != null).length +
      (availableOnly ? 1 : 0);
}
