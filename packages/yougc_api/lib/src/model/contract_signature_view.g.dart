// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contract_signature_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContractSignatureView _$ContractSignatureViewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ContractSignatureView', json, ($checkedConvert) {
  final val = ContractSignatureView(
    role: $checkedConvert('role', (v) => v as String?),
    signedName: $checkedConvert('signedName', (v) => v as String?),
    signedAt: $checkedConvert(
      'signedAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
  );
  return val;
});

Map<String, dynamic> _$ContractSignatureViewToJson(
  ContractSignatureView instance,
) => <String, dynamic>{
  'role': ?instance.role,
  'signedName': ?instance.signedName,
  'signedAt': ?instance.signedAt?.toIso8601String(),
};
