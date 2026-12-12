// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'withholding_exemption_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WithholdingExemptionRequest _$WithholdingExemptionRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('WithholdingExemptionRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['exempt']);
  final val = WithholdingExemptionRequest(
    exempt: $checkedConvert('exempt', (v) => v as bool),
  );
  return val;
});

Map<String, dynamic> _$WithholdingExemptionRequestToJson(
  WithholdingExemptionRequest instance,
) => <String, dynamic>{'exempt': instance.exempt};
