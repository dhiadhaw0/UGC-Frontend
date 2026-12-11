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
 String? get country; BudgetTier? get budgetTier; num? get minRate; num? get maxRate; bool get availableOnly; DateTime? get availableFrom; DateTime? get availableTo; CreatorSort get sort;
/// Create a copy of CreatorFilters
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreatorFiltersCopyWith<CreatorFilters> get copyWith => _$CreatorFiltersCopyWithImpl<CreatorFilters>(this as CreatorFilters, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CreatorFilters;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreatorFilters&&(identical(other.query, _this.query) || other.query == _this.query)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.country, _this.country) || other.country == _this.country)&&(identical(other.budgetTier, _this.budgetTier) || other.budgetTier == _this.budgetTier)&&(identical(other.minRate, _this.minRate) || other.minRate == _this.minRate)&&(identical(other.maxRate, _this.maxRate) || other.maxRate == _this.maxRate)&&(identical(other.availableOnly, _this.availableOnly) || other.availableOnly == _this.availableOnly)&&(identical(other.availableFrom, _this.availableFrom) || other.availableFrom == _this.availableFrom)&&(identical(other.availableTo, _this.availableTo) || other.availableTo == _this.availableTo)&&(identical(other.sort, _this.sort) || other.sort == _this.sort));
}


@override
int get hashCode {
  final _this = this as CreatorFilters;
  return Object.hash(runtimeType,_this.query,_this.role,_this.country,_this.budgetTier,_this.minRate,_this.maxRate,_this.availableOnly,_this.availableFrom,_this.availableTo,_this.sort);
}

@override
String toString() {
  final _this = this as CreatorFilters;
  return 'CreatorFilters(query: ${_this.query}, role: ${_this.role}, country: ${_this.country}, budgetTier: ${_this.budgetTier}, minRate: ${_this.minRate}, maxRate: ${_this.maxRate}, availableOnly: ${_this.availableOnly}, availableFrom: ${_this.availableFrom}, availableTo: ${_this.availableTo}, sort: ${_this.sort})';
}


}

/// @nodoc
abstract mixin class $CreatorFiltersCopyWith<$Res>  {
  factory $CreatorFiltersCopyWith(CreatorFilters value, $Res Function(CreatorFilters) _then) = _$CreatorFiltersCopyWithImpl;
@useResult
$Res call({
 String? query, CreativeRole? role, String? country, BudgetTier? budgetTier, num? minRate, num? maxRate, bool availableOnly, DateTime? availableFrom, DateTime? availableTo, CreatorSort sort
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
@pragma('vm:prefer-inline') @override $Res call({Object? query = freezed,Object? role = freezed,Object? country = freezed,Object? budgetTier = freezed,Object? minRate = freezed,Object? maxRate = freezed,Object? availableOnly = null,Object? availableFrom = freezed,Object? availableTo = freezed,Object? sort = null,}) {
  return _then(CreatorFilters(
query: freezed == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as CreativeRole?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,budgetTier: freezed == budgetTier ? _self.budgetTier : budgetTier // ignore: cast_nullable_to_non_nullable
as BudgetTier?,minRate: freezed == minRate ? _self.minRate : minRate // ignore: cast_nullable_to_non_nullable
as num?,maxRate: freezed == maxRate ? _self.maxRate : maxRate // ignore: cast_nullable_to_non_nullable
as num?,availableOnly: null == availableOnly ? _self.availableOnly : availableOnly // ignore: cast_nullable_to_non_nullable
as bool,availableFrom: freezed == availableFrom ? _self.availableFrom : availableFrom // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? query,  CreativeRole? role,  String? country,  BudgetTier? budgetTier,  num? minRate,  num? maxRate,  bool availableOnly,  DateTime? availableFrom,  DateTime? availableTo,  CreatorSort sort)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreatorFilters() when $default != null:
return $default(_that.query,_that.role,_that.country,_that.budgetTier,_that.minRate,_that.maxRate,_that.availableOnly,_that.availableFrom,_that.availableTo,_that.sort);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? query,  CreativeRole? role,  String? country,  BudgetTier? budgetTier,  num? minRate,  num? maxRate,  bool availableOnly,  DateTime? availableFrom,  DateTime? availableTo,  CreatorSort sort)  $default,) {final _that = this;
switch (_that) {
case _CreatorFilters():
return $default(_that.query,_that.role,_that.country,_that.budgetTier,_that.minRate,_that.maxRate,_that.availableOnly,_that.availableFrom,_that.availableTo,_that.sort);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? query,  CreativeRole? role,  String? country,  BudgetTier? budgetTier,  num? minRate,  num? maxRate,  bool availableOnly,  DateTime? availableFrom,  DateTime? availableTo,  CreatorSort sort)?  $default,) {final _that = this;
switch (_that) {
case _CreatorFilters() when $default != null:
return $default(_that.query,_that.role,_that.country,_that.budgetTier,_that.minRate,_that.maxRate,_that.availableOnly,_that.availableFrom,_that.availableTo,_that.sort);case _:
  return null;

}
}

}

/// @nodoc


class _CreatorFilters extends CreatorFilters {
  const _CreatorFilters({this.query, this.role, this.country, this.budgetTier, this.minRate, this.maxRate, this.availableOnly = false, this.availableFrom, this.availableTo, this.sort = CreatorSort.bestRated}): super._();
  

@override final  String? query;
@override final  CreativeRole? role;
/// Code pays ISO à 2 lettres.
@override final  String? country;
@override final  BudgetTier? budgetTier;
@override final  num? minRate;
@override final  num? maxRate;
@override@JsonKey() final  bool availableOnly;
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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreatorFilters&&(identical(other.query, query) || other.query == query)&&(identical(other.role, role) || other.role == role)&&(identical(other.country, country) || other.country == country)&&(identical(other.budgetTier, budgetTier) || other.budgetTier == budgetTier)&&(identical(other.minRate, minRate) || other.minRate == minRate)&&(identical(other.maxRate, maxRate) || other.maxRate == maxRate)&&(identical(other.availableOnly, availableOnly) || other.availableOnly == availableOnly)&&(identical(other.availableFrom, availableFrom) || other.availableFrom == availableFrom)&&(identical(other.availableTo, availableTo) || other.availableTo == availableTo)&&(identical(other.sort, sort) || other.sort == sort));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query,role,country,budgetTier,minRate,maxRate,availableOnly,availableFrom,availableTo,sort);
}

@override
String toString() {
    return 'CreatorFilters(query: $query, role: $role, country: $country, budgetTier: $budgetTier, minRate: $minRate, maxRate: $maxRate, availableOnly: $availableOnly, availableFrom: $availableFrom, availableTo: $availableTo, sort: $sort)';
}


}

/// @nodoc
abstract mixin class _$CreatorFiltersCopyWith<$Res> implements $CreatorFiltersCopyWith<$Res> {
  factory _$CreatorFiltersCopyWith(_CreatorFilters value, $Res Function(_CreatorFilters) _then) = __$CreatorFiltersCopyWithImpl;
@override @useResult
$Res call({
 String? query, CreativeRole? role, String? country, BudgetTier? budgetTier, num? minRate, num? maxRate, bool availableOnly, DateTime? availableFrom, DateTime? availableTo, CreatorSort sort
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
@override @pragma('vm:prefer-inline') $Res call({Object? query = freezed,Object? role = freezed,Object? country = freezed,Object? budgetTier = freezed,Object? minRate = freezed,Object? maxRate = freezed,Object? availableOnly = null,Object? availableFrom = freezed,Object? availableTo = freezed,Object? sort = null,}) {
  return _then(_CreatorFilters(
query: freezed == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as CreativeRole?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,budgetTier: freezed == budgetTier ? _self.budgetTier : budgetTier // ignore: cast_nullable_to_non_nullable
as BudgetTier?,minRate: freezed == minRate ? _self.minRate : minRate // ignore: cast_nullable_to_non_nullable
as num?,maxRate: freezed == maxRate ? _self.maxRate : maxRate // ignore: cast_nullable_to_non_nullable
as num?,availableOnly: null == availableOnly ? _self.availableOnly : availableOnly // ignore: cast_nullable_to_non_nullable
as bool,availableFrom: freezed == availableFrom ? _self.availableFrom : availableFrom // ignore: cast_nullable_to_non_nullable
as DateTime?,availableTo: freezed == availableTo ? _self.availableTo : availableTo // ignore: cast_nullable_to_non_nullable
as DateTime?,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as CreatorSort,
  ));
}


}

// dart format on
