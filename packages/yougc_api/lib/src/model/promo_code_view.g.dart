// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'promo_code_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PromoCodeView _$PromoCodeViewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PromoCodeView', json, ($checkedConvert) {
  final val = PromoCodeView(
    id: $checkedConvert('id', (v) => v as String?),
    code: $checkedConvert('code', (v) => v as String?),
    name: $checkedConvert('name', (v) => v as String?),
    commissionPercent: $checkedConvert('commissionPercent', (v) => v as num?),
    durationDays: $checkedConvert('durationDays', (v) => (v as num?)?.toInt()),
    validFrom: $checkedConvert(
      'validFrom',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    validUntil: $checkedConvert(
      'validUntil',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    maxRedemptions: $checkedConvert(
      'maxRedemptions',
      (v) => (v as num?)?.toInt(),
    ),
    redemptions: $checkedConvert('redemptions', (v) => (v as num?)?.toInt()),
    active: $checkedConvert('active', (v) => v as bool?),
  );
  return val;
});

Map<String, dynamic> _$PromoCodeViewToJson(PromoCodeView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'code': ?instance.code,
      'name': ?instance.name,
      'commissionPercent': ?instance.commissionPercent,
      'durationDays': ?instance.durationDays,
      'validFrom': ?instance.validFrom?.toIso8601String(),
      'validUntil': ?instance.validUntil?.toIso8601String(),
      'maxRedemptions': ?instance.maxRedemptions,
      'redemptions': ?instance.redemptions,
      'active': ?instance.active,
    };
