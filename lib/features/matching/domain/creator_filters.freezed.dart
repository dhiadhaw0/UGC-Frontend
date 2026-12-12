// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'creator_filters.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CreatorFilters {

 String? get query; CreativeRole? get role;/// Code pays ISO à 2 lettres.
 String? get country; BudgetTier? get budgetTier; num? get minRate; num? get maxRate; bool get availableOnly;/// Compétence ou mot-clé (contient, sans tenir compte de la casse).
 String? get skill;/// Langue parlée (code ISO 639-1 en minuscules).
 String? get language; Sector? get sector;/// Badge de confiance (calculé par le serveur, rafraîchi chaque heure).
 CreatorBadge? get badge;/// Délai habituel maximal, en jours.
 int? get maxTurnaroundDays;/// Note minimale (un créateur sans avis n'y répond jamais).
 num? get minRating; DateTime? get availableFrom; DateTime? get availableTo; CreatorSort get sort;
/// Create a copy of CreatorFilters
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreatorFiltersCopyWith<CreatorFilters> get copyWith => _$CreatorFiltersCopyWithImpl<CreatorFilters>(this as CreatorFilters, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CreatorFilters;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreatorFilters&&(identical(other.query, _this.query) || other.query == _this.query)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.country, _this.country) || other.country == _this.country)&&(identical(other.budgetTier, _this.budgetTier) || other.budgetTier == _this.budgetTier)&&(identical(other.minRate, _this.minRate) || other.minRate == _this.minRate)&&(identical(other.maxRate, _this.maxRate) || other.maxRate == _this.maxRate)&&(identical(other.availableOnly, _this.availableOnly) || other.availableOnly == _this.availableOnly)&&(identical(other.skill, _this.skill) || other.skill == _this.skill)&&(identical(other.language, _this.language) || other.language == _this.language)&&(identical(other.sector, _this.sector) || other.sector == _this.sector)&&(identical(other.badge, _this.badge) || other.badge == _this.badge)&&(identical(other.maxTurnaroundDays, _this.maxTurnaroundDays) || other.maxTurnaroundDays == _this.maxTurnaroundDays)&&(identical(other.minRating, _this.minRating) || other.minRating == _this.minRating)&&(identical(other.availableFrom, _this.availableFrom) || other.availableFrom == _this.availableFrom)&&(identical(other.availableTo, _this.availableTo) || other.availableTo == _this.availableTo)&&(identical(other.sort, _this.sort) || other.sort == _this.sort));
}


@override
int get hashCode {
  final _this = this as CreatorFilters;
  return Object.hash(runtimeType,_this.query,_this.role,_this.country,_this.budgetTier,_this.minRate,_this.maxRate,_this.availableOnly,_this.skill,_this.language,_this.sector,_this.badge,_this.maxTurnaroundDays,_this.minRating,_this.availableFrom,_this.availableTo,_this.sort);
}

@override
String toString() {
  final _this = this as CreatorFilters;
  return 'CreatorFilters(query: ${_this.query}, role: ${_this.role}, country: ${_this.country}, budgetTier: ${_this.budgetTier}, minRate: ${_this.minRate}, maxRate: ${_this.maxRate}, availableOnly: ${_this.availableOnly}, skill: ${_this.skill}, language: ${_this.language}, sector: ${_this.sector}, badge: ${_this.badge}, maxTurnaroundDays: ${_this.maxTurnaroundDays}, minRating: ${_this.minRating}, availableFrom: ${_this.availableFrom}, availableTo: ${_this.availableTo}, sort: ${_this.sort})';
}


}

/// @nodoc
abstract mixin class $CreatorFiltersCopyWith<$Res>  {
  factory $CreatorFiltersCopyWith(CreatorFilters value, $Res Function(CreatorFilters) _then) = _$CreatorFiltersCopyWithImpl;
@useResult
$Res call({
 String? query, CreativeRole? role, String? country, BudgetTier? budgetTier, num? minRate, num? maxRate, bool availableOnly, String? skill, String? language, Sector? sector, CreatorBadge? badge, int? maxTurnaroundDays, num? minRating, DateTime? availableFrom, DateTime? availableTo, CreatorSort sort
});




}
/// @nodoc
class _$CreatorFiltersCopyWithImpl<$Res>
    implements $CreatorFiltersCopyWith<$Res> {
  _$CreatorFiltersCopyWithImpl(this._self, this._then);

  final CreatorFilters _self;
  final $Res Function(CreatorFilters) _then;

/// Create a copy of CreatorFilters
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? query = freezed,Object? role = freezed,Object? country = freezed,Object? budgetTier = freezed,Object? minRate = freezed,Object? maxRate = freezed,Object? availableOnly = null,Object? skill = freezed,Object? language = freezed,Object? sector = freezed,Object? badge = freezed,Object? maxTurnaroundDays = freezed,Object? minRating = freezed,Object? availableFrom = freezed,Object? availableTo = freezed,Object? sort = null,}) {
  return _then(CreatorFilters(
query: freezed == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as CreativeRole?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,budgetTier: freezed == budgetTier ? _self.budgetTier : budgetTier // ignore: cast_nullable_to_non_nullable
as BudgetTier?,minRate: freezed == minRate ? _self.minRate : minRate // ignore: cast_nullable_to_non_nullable
as num?,maxRate: freezed == maxRate ? _self.maxRate : maxRate // ignore: cast_nullable_to_non_nullable
as num?,availableOnly: null == availableOnly ? _self.availableOnly : availableOnly // ignore: cast_nullable_to_non_nullable
as bool,skill: freezed == skill ? _self.skill : skill // ignore: cast_nullable_to_non_nullable
as String?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,sector: freezed == sector ? _self.sector : sector // ignore: cast_nullable_to_non_nullable
as Sector?,badge: freezed == badge ? _self.badge : badge // ignore: cast_nullable_to_non_nullable
as CreatorBadge?,maxTurnaroundDays: freezed == maxTurnaroundDays ? _self.maxTurnaroundDays : maxTurnaroundDays // ignore: cast_nullable_to_non_nullable
as int?,minRating: freezed == minRating ? _self.minRating : minRating // ignore: cast_nullable_to_non_nullable
as num?,availableFrom: freezed == availableFrom ? _self.availableFrom : availableFrom // ignore: cast_nullable_to_non_nullable
as DateTime?,availableTo: freezed == availableTo ? _self.availableTo : availableTo // ignore: cast_nullable_to_non_nullable
as DateTime?,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as CreatorSort,
  ));
}

}


/// Adds pattern-matching-related methods to [CreatorFilters].
extension CreatorFiltersPatterns on CreatorFilters {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreatorFilters value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreatorFilters() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreatorFilters value)  $default,){
final _that = this;
switch (_that) {
case _CreatorFilters():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreatorFilters value)?  $default,){
final _that = this;
switch (_that) {
case _CreatorFilters() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? query,  CreativeRole? role,  String? country,  BudgetTier? budgetTier,  num? minRate,  num? maxRate,  bool availableOnly,  String? skill,  String? language,  Sector? sector,  CreatorBadge? badge,  int? maxTurnaroundDays,  num? minRating,  DateTime? availableFrom,  DateTime? availableTo,  CreatorSort sort)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreatorFilters() when $default != null:
return $default(_that.query,_that.role,_that.country,_that.budgetTier,_that.minRate,_that.maxRate,_that.availableOnly,_that.skill,_that.language,_that.sector,_that.badge,_that.maxTurnaroundDays,_that.minRating,_that.availableFrom,_that.availableTo,_that.sort);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? query,  CreativeRole? role,  String? country,  BudgetTier? budgetTier,  num? minRate,  num? maxRate,  bool availableOnly,  String? skill,  String? language,  Sector? sector,  CreatorBadge? badge,  int? maxTurnaroundDays,  num? minRating,  DateTime? availableFrom,  DateTime? availableTo,  CreatorSort sort)  $default,) {final _that = this;
switch (_that) {
case _CreatorFilters():
return $default(_that.query,_that.role,_that.country,_that.budgetTier,_that.minRate,_that.maxRate,_that.availableOnly,_that.skill,_that.language,_that.sector,_that.badge,_that.maxTurnaroundDays,_that.minRating,_that.availableFrom,_that.availableTo,_that.sort);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? query,  CreativeRole? role,  String? country,  BudgetTier? budgetTier,  num? minRate,  num? maxRate,  bool availableOnly,  String? skill,  String? language,  Sector? sector,  CreatorBadge? badge,  int? maxTurnaroundDays,  num? minRating,  DateTime? availableFrom,  DateTime? availableTo,  CreatorSort sort)?  $default,) {final _that = this;
switch (_that) {
case _CreatorFilters() when $default != null:
return $default(_that.query,_that.role,_that.country,_that.budgetTier,_that.minRate,_that.maxRate,_that.availableOnly,_that.skill,_that.language,_that.sector,_that.badge,_that.maxTurnaroundDays,_that.minRating,_that.availableFrom,_that.availableTo,_that.sort);case _:
  return null;

}
}

}

/// @nodoc


class _CreatorFilters extends CreatorFilters {
  const _CreatorFilters({this.query, this.role, this.country, this.budgetTier, this.minRate, this.maxRate, this.availableOnly = false, this.skill, this.language, this.sector, this.badge, this.maxTurnaroundDays, this.minRating, this.availableFrom, this.availableTo, this.sort = CreatorSort.bestRated}): super._();
  

@override final  String? query;
@override final  CreativeRole? role;
/// Code pays ISO à 2 lettres.
@override final  String? country;
@override final  BudgetTier? budgetTier;
@override final  num? minRate;
@override final  num? maxRate;
@override@JsonKey() final  bool availableOnly;
/// Compétence ou mot-clé (contient, sans tenir compte de la casse).
@override final  String? skill;
/// Langue parlée (code ISO 639-1 en minuscules).
@override final  String? language;
@override final  Sector? sector;
/// Badge de confiance (calculé par le serveur, rafraîchi chaque heure).
@override final  CreatorBadge? badge;
/// Délai habituel maximal, en jours.
@override final  int? maxTurnaroundDays;
/// Note minimale (un créateur sans avis n'y répond jamais).
@override final  num? minRating;
@override final  DateTime? availableFrom;
@override final  DateTime? availableTo;
@override@JsonKey() final  CreatorSort sort;

/// Create a copy of CreatorFilters
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreatorFiltersCopyWith<_CreatorFilters> get copyWith => __$CreatorFiltersCopyWithImpl<_CreatorFilters>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreatorFilters&&(identical(other.query, query) || other.query == query)&&(identical(other.role, role) || other.role == role)&&(identical(other.country, country) || other.country == country)&&(identical(other.budgetTier, budgetTier) || other.budgetTier == budgetTier)&&(identical(other.minRate, minRate) || other.minRate == minRate)&&(identical(other.maxRate, maxRate) || other.maxRate == maxRate)&&(identical(other.availableOnly, availableOnly) || other.availableOnly == availableOnly)&&(identical(other.skill, skill) || other.skill == skill)&&(identical(other.language, language) || other.language == language)&&(identical(other.sector, sector) || other.sector == sector)&&(identical(other.badge, badge) || other.badge == badge)&&(identical(other.maxTurnaroundDays, maxTurnaroundDays) || other.maxTurnaroundDays == maxTurnaroundDays)&&(identical(other.minRating, minRating) || other.minRating == minRating)&&(identical(other.availableFrom, availableFrom) || other.availableFrom == availableFrom)&&(identical(other.availableTo, availableTo) || other.availableTo == availableTo)&&(identical(other.sort, sort) || other.sort == sort));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query,role,country,budgetTier,minRate,maxRate,availableOnly,skill,language,sector,badge,maxTurnaroundDays,minRating,availableFrom,availableTo,sort);
}

@override
String toString() {
    return 'CreatorFilters(query: $query, role: $role, country: $country, budgetTier: $budgetTier, minRate: $minRate, maxRate: $maxRate, availableOnly: $availableOnly, skill: $skill, language: $language, sector: $sector, badge: $badge, maxTurnaroundDays: $maxTurnaroundDays, minRating: $minRating, availableFrom: $availableFrom, availableTo: $availableTo, sort: $sort)';
}


}

/// @nodoc
abstract mixin class _$CreatorFiltersCopyWith<$Res> implements $CreatorFiltersCopyWith<$Res> {
  factory _$CreatorFiltersCopyWith(_CreatorFilters value, $Res Function(_CreatorFilters) _then) = __$CreatorFiltersCopyWithImpl;
@override @useResult
$Res call({
 String? query, CreativeRole? role, String? country, BudgetTier? budgetTier, num? minRate, num? maxRate, bool availableOnly, String? skill, String? language, Sector? sector, CreatorBadge? badge, int? maxTurnaroundDays, num? minRating, DateTime? availableFrom, DateTime? availableTo, CreatorSort sort
});




}
/// @nodoc
class __$CreatorFiltersCopyWithImpl<$Res>
    implements _$CreatorFiltersCopyWith<$Res> {
  __$CreatorFiltersCopyWithImpl(this._self, this._then);

  final _CreatorFilters _self;
  final $Res Function(_CreatorFilters) _then;

/// Create a copy of CreatorFilters
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = freezed,Object? role = freezed,Object? country = freezed,Object? budgetTier = freezed,Object? minRate = freezed,Object? maxRate = freezed,Object? availableOnly = null,Object? skill = freezed,Object? language = freezed,Object? sector = freezed,Object? badge = freezed,Object? maxTurnaroundDays = freezed,Object? minRating = freezed,Object? availableFrom = freezed,Object? availableTo = freezed,Object? sort = null,}) {
  return _then(_CreatorFilters(
query: freezed == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as CreativeRole?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,budgetTier: freezed == budgetTier ? _self.budgetTier : budgetTier // ignore: cast_nullable_to_non_nullable
as BudgetTier?,minRate: freezed == minRate ? _self.minRate : minRate // ignore: cast_nullable_to_non_nullable
as num?,maxRate: freezed == maxRate ? _self.maxRate : maxRate // ignore: cast_nullable_to_non_nullable
as num?,availableOnly: null == availableOnly ? _self.availableOnly : availableOnly // ignore: cast_nullable_to_non_nullable
as bool,skill: freezed == skill ? _self.skill : skill // ignore: cast_nullable_to_non_nullable
as String?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,sector: freezed == sector ? _self.sector : sector // ignore: cast_nullable_to_non_nullable
as Sector?,badge: freezed == badge ? _self.badge : badge // ignore: cast_nullable_to_non_nullable
as CreatorBadge?,maxTurnaroundDays: freezed == maxTurnaroundDays ? _self.maxTurnaroundDays : maxTurnaroundDays // ignore: cast_nullable_to_non_nullable
as int?,minRating: freezed == minRating ? _self.minRating : minRating // ignore: cast_nullable_to_non_nullable
as num?,availableFrom: freezed == availableFrom ? _self.availableFrom : availableFrom // ignore: cast_nullable_to_non_nullable
as DateTime?,availableTo: freezed == availableTo ? _self.availableTo : availableTo // ignore: cast_nullable_to_non_nullable
as DateTime?,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as CreatorSort,
  ));
}


}

// dart format on
