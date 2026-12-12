// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contract_sign_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContractSignRequest _$ContractSignRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ContractSignRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['signedName', 'accepted']);
      final val = ContractSignRequest(
        signedName: $checkedConvert('signedName', (v) => v as String),
        accepted: $checkedConvert('accepted', (v) => v as bool),
      );
      return val;
    });

Map<String, dynamic> _$ContractSignRequestToJson(
  ContractSignRequest instance,
) => <String, dynamic>{
  'signedName': instance.signedName,
  'accepted': instance.accepted,
};
