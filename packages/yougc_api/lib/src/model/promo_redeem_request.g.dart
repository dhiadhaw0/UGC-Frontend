// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'promo_redeem_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PromoRedeemRequest _$PromoRedeemRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PromoRedeemRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['code']);
      final val = PromoRedeemRequest(
        code: $checkedConvert('code', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$PromoRedeemRequestToJson(PromoRedeemRequest instance) =>
    <String, dynamic>{'code': instance.code};
