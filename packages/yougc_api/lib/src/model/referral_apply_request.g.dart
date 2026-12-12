// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'referral_apply_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReferralApplyRequest _$ReferralApplyRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ReferralApplyRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['code']);
  final val = ReferralApplyRequest(
    code: $checkedConvert('code', (v) => v as String),
  );
  return val;
});

Map<String, dynamic> _$ReferralApplyRequestToJson(
  ReferralApplyRequest instance,
) => <String, dynamic>{'code': instance.code};
