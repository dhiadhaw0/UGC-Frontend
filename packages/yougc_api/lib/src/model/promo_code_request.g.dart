// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'promo_code_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PromoCodeRequest _$PromoCodeRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PromoCodeRequest', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const ['code', 'name', 'commissionPercent', 'durationDays'],
  );
  final val = PromoCodeRequest(
    code: $checkedConvert('code', (v) => v as String),
    name: $checkedConvert('name', (v) => v as String),
    commissionPercent: $checkedConvert('commissionPercent', (v) => v as num),
    durationDays: $checkedConvert('durationDays', (v) => (v as num).toInt()),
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
    active: $checkedConvert('active', (v) => v as bool?),
  );
  return val;
});

Map<String, dynamic> _$PromoCodeRequestToJson(PromoCodeRequest instance) =>
    <String, dynamic>{
      'code': instance.code,
      'name': instance.name,
      'commissionPercent': instance.commissionPercent,
      'durationDays': instance.durationDays,
      'validFrom': ?instance.validFrom?.toIso8601String(),
      'validUntil': ?instance.validUntil?.toIso8601String(),
      'maxRedemptions': ?instance.maxRedemptions,
      'active': ?instance.active,
    };
