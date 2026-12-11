// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'brief_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BriefDraft {

 String? get id; String? get productionTypeId; String get objective; String get style; String get location; DateTime? get timelineStart; DateTime? get timelineEnd; BudgetTier? get budgetTier; num? get budgetAmount; CampaignSize? get campaignSize; BookingMode? get bookingMode; BriefStatus? get status;
/// Create a copy of BriefDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BriefDraftCopyWith<BriefDraft> get copyWith => _$BriefDraftCopyWithImpl<BriefDraft>(this as BriefDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BriefDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BriefDraft&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.productionTypeId, _this.productionTypeId) || other.productionTypeId == _this.productionTypeId)&&(identical(other.objective, _this.objective) || other.objective == _this.objective)&&(identical(other.style, _this.style) || other.style == _this.style)&&(identical(other.location, _this.location) || other.location == _this.location)&&(identical(other.timelineStart, _this.timelineStart) || other.timelineStart == _this.timelineStart)&&(identical(other.timelineEnd, _this.timelineEnd) || other.timelineEnd == _this.timelineEnd)&&(identical(other.budgetTier, _this.budgetTier) || other.budgetTier == _this.budgetTier)&&(identical(other.budgetAmount, _this.budgetAmount) || other.budgetAmount == _this.budgetAmount)&&(identical(other.campaignSize, _this.campaignSize) || other.campaignSize == _this.campaignSize)&&(identical(other.bookingMode, _this.bookingMode) || other.bookingMode == _this.bookingMode)&&(identical(other.status, _this.status) || other.status == _this.status));
}


@override
int get hashCode {
  final _this = this as BriefDraft;
  return Object.hash(runtimeType,_this.id,_this.productionTypeId,_this.objective,_this.style,_this.location,_this.timelineStart,_this.timelineEnd,_this.budgetTier,_this.budgetAmount,_this.campaignSize,_this.bookingMode,_this.status);
}

@override
String toString() {
  final _this = this as BriefDraft;
  return 'BriefDraft(id: ${_this.id}, productionTypeId: ${_this.productionTypeId}, objective: ${_this.objective}, style: ${_this.style}, location: ${_this.location}, timelineStart: ${_this.timelineStart}, timelineEnd: ${_this.timelineEnd}, budgetTier: ${_this.budgetTier}, budgetAmount: ${_this.budgetAmount}, campaignSize: ${_this.campaignSize}, bookingMode: ${_this.bookingMode}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $BriefDraftCopyWith<$Res>  {
  factory $BriefDraftCopyWith(BriefDraft value, $Res Function(BriefDraft) _then) = _$BriefDraftCopyWithImpl;
@useResult
$Res call({
 String? id, String? productionTypeId, String objective, String style, String location, DateTime? timelineStart, DateTime? timelineEnd, BudgetTier? budgetTier, num? budgetAmount, CampaignSize? campaignSize, BookingMode? bookingMode, BriefStatus? status
});




}
/// @nodoc
class _$BriefDraftCopyWithImpl<$Res>
    implements $BriefDraftCopyWith<$Res> {
  _$BriefDraftCopyWithImpl(this._self, this._then);

  final BriefDraft _self;
  final $Res Function(BriefDraft) _then;

/// Create a copy of BriefDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? productionTypeId = freezed,Object? objective = null,Object? style = null,Object? location = null,Object? timelineStart = freezed,Object? timelineEnd = freezed,Object? budgetTier = freezed,Object? budgetAmount = freezed,Object? campaignSize = freezed,Object? bookingMode = freezed,Object? status = freezed,}) {
  return _then(BriefDraft(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,productionTypeId: freezed == productionTypeId ? _self.productionTypeId : productionTypeId // ignore: cast_nullable_to_non_nullable
as String?,objective: null == objective ? _self.objective : objective // ignore: cast_nullable_to_non_nullable
as String,style: null == style ? _self.style : style // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,timelineStart: freezed == timelineStart ? _self.timelineStart : timelineStart // ignore: cast_nullable_to_non_nullable
as DateTime?,timelineEnd: freezed == timelineEnd ? _self.timelineEnd : timelineEnd // ignore: cast_nullable_to_non_nullable
as DateTime?,budgetTier: freezed == budgetTier ? _self.budgetTier : budgetTier // ignore: cast_nullable_to_non_nullable
as BudgetTier?,budgetAmount: freezed == budgetAmount ? _self.budgetAmount : budgetAmount // ignore: cast_nullable_to_non_nullable
as num?,campaignSize: freezed == campaignSize ? _self.campaignSize : campaignSize // ignore: cast_nullable_to_non_nullable
as CampaignSize?,bookingMode: freezed == bookingMode ? _self.bookingMode : bookingMode // ignore: cast_nullable_to_non_nullable
as BookingMode?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BriefStatus?,
  ));
}

}


/// Adds pattern-matching-related methods to [BriefDraft].
extension BriefDraftPatterns on BriefDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BriefDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BriefDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BriefDraft value)  $default,){
final _that = this;
switch (_that) {
case _BriefDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BriefDraft value)?  $default,){
final _that = this;
switch (_that) {
case _BriefDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? productionTypeId,  String objective,  String style,  String location,  DateTime? timelineStart,  DateTime? timelineEnd,  BudgetTier? budgetTier,  num? budgetAmount,  CampaignSize? campaignSize,  BookingMode? bookingMode,  BriefStatus? status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BriefDraft() when $default != null:
return $default(_that.id,_that.productionTypeId,_that.objective,_that.style,_that.location,_that.timelineStart,_that.timelineEnd,_that.budgetTier,_that.budgetAmount,_that.campaignSize,_that.bookingMode,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? productionTypeId,  String objective,  String style,  String location,  DateTime? timelineStart,  DateTime? timelineEnd,  BudgetTier? budgetTier,  num? budgetAmount,  CampaignSize? campaignSize,  BookingMode? bookingMode,  BriefStatus? status)  $default,) {final _that = this;
switch (_that) {
case _BriefDraft():
return $default(_that.id,_that.productionTypeId,_that.objective,_that.style,_that.location,_that.timelineStart,_that.timelineEnd,_that.budgetTier,_that.budgetAmount,_that.campaignSize,_that.bookingMode,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? productionTypeId,  String objective,  String style,  String location,  DateTime? timelineStart,  DateTime? timelineEnd,  BudgetTier? budgetTier,  num? budgetAmount,  CampaignSize? campaignSize,  BookingMode? bookingMode,  BriefStatus? status)?  $default,) {final _that = this;
switch (_that) {
case _BriefDraft() when $default != null:
return $default(_that.id,_that.productionTypeId,_that.objective,_that.style,_that.location,_that.timelineStart,_that.timelineEnd,_that.budgetTier,_that.budgetAmount,_that.campaignSize,_that.bookingMode,_that.status);case _:
  return null;

}
}

}

/// @nodoc


class _BriefDraft extends BriefDraft {
  const _BriefDraft({this.id, this.productionTypeId, this.objective = '', this.style = '', this.location = '', this.timelineStart, this.timelineEnd, this.budgetTier, this.budgetAmount, this.campaignSize, this.bookingMode, this.status}): super._();
  

@override final  String? id;
@override final  String? productionTypeId;
@override@JsonKey() final  String objective;
@override@JsonKey() final  String style;
@override@JsonKey() final  String location;
@override final  DateTime? timelineStart;
@override final  DateTime? timelineEnd;
@override final  BudgetTier? budgetTier;
@override final  num? budgetAmount;
@override final  CampaignSize? campaignSize;
@override final  BookingMode? bookingMode;
@override final  BriefStatus? status;

/// Create a copy of BriefDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BriefDraftCopyWith<_BriefDraft> get copyWith => __$BriefDraftCopyWithImpl<_BriefDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BriefDraft&&(identical(other.id, id) || other.id == id)&&(identical(other.productionTypeId, productionTypeId) || other.productionTypeId == productionTypeId)&&(identical(other.objective, objective) || other.objective == objective)&&(identical(other.style, style) || other.style == style)&&(identical(other.location, location) || other.location == location)&&(identical(other.timelineStart, timelineStart) || other.timelineStart == timelineStart)&&(identical(other.timelineEnd, timelineEnd) || other.timelineEnd == timelineEnd)&&(identical(other.budgetTier, budgetTier) || other.budgetTier == budgetTier)&&(identical(other.budgetAmount, budgetAmount) || other.budgetAmount == budgetAmount)&&(identical(other.campaignSize, campaignSize) || other.campaignSize == campaignSize)&&(identical(other.bookingMode, bookingMode) || other.bookingMode == bookingMode)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,productionTypeId,objective,style,location,timelineStart,timelineEnd,budgetTier,budgetAmount,campaignSize,bookingMode,status);
}

@override
String toString() {
    return 'BriefDraft(id: $id, productionTypeId: $productionTypeId, objective: $objective, style: $style, location: $location, timelineStart: $timelineStart, timelineEnd: $timelineEnd, budgetTier: $budgetTier, budgetAmount: $budgetAmount, campaignSize: $campaignSize, bookingMode: $bookingMode, status: $status)';
}


}

/// @nodoc
abstract mixin class _$BriefDraftCopyWith<$Res> implements $BriefDraftCopyWith<$Res> {
  factory _$BriefDraftCopyWith(_BriefDraft value, $Res Function(_BriefDraft) _then) = __$BriefDraftCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? productionTypeId, String objective, String style, String location, DateTime? timelineStart, DateTime? timelineEnd, BudgetTier? budgetTier, num? budgetAmount, CampaignSize? campaignSize, BookingMode? bookingMode, BriefStatus? status
});




}
/// @nodoc
class __$BriefDraftCopyWithImpl<$Res>
    implements _$BriefDraftCopyWith<$Res> {
  __$BriefDraftCopyWithImpl(this._self, this._then);

  final _BriefDraft _self;
  final $Res Function(_BriefDraft) _then;

/// Create a copy of BriefDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? productionTypeId = freezed,Object? objective = null,Object? style = null,Object? location = null,Object? timelineStart = freezed,Object? timelineEnd = freezed,Object? budgetTier = freezed,Object? budgetAmount = freezed,Object? campaignSize = freezed,Object? bookingMode = freezed,Object? status = freezed,}) {
  return _then(_BriefDraft(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,productionTypeId: freezed == productionTypeId ? _self.productionTypeId : productionTypeId // ignore: cast_nullable_to_non_nullable
as String?,objective: null == objective ? _self.objective : objective // ignore: cast_nullable_to_non_nullable
as String,style: null == style ? _self.style : style // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,timelineStart: freezed == timelineStart ? _self.timelineStart : timelineStart // ignore: cast_nullable_to_non_nullable
as DateTime?,timelineEnd: freezed == timelineEnd ? _self.timelineEnd : timelineEnd // ignore: cast_nullable_to_non_nullable
as DateTime?,budgetTier: freezed == budgetTier ? _self.budgetTier : budgetTier // ignore: cast_nullable_to_non_nullable
as BudgetTier?,budgetAmount: freezed == budgetAmount ? _self.budgetAmount : budgetAmount // ignore: cast_nullable_to_non_nullable
as num?,campaignSize: freezed == campaignSize ? _self.campaignSize : campaignSize // ignore: cast_nullable_to_non_nullable
as CampaignSize?,bookingMode: freezed == bookingMode ? _self.bookingMode : bookingMode // ignore: cast_nullable_to_non_nullable
as BookingMode?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BriefStatus?,
  ));
}


}

// dart format on
