// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gratuity_create_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GratuityCreateRequest _$GratuityCreateRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('GratuityCreateRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['creatorId', 'kind', 'amount']);
  final val = GratuityCreateRequest(
    creatorId: $checkedConvert('creatorId', (v) => v as String),
    kind: $checkedConvert(
      'kind',
      (v) => $enumDecode(
        _$GratuityKindEnumMap,
        v,
        unknownValue: GratuityKind.unknownDefaultOpenApi,
      ),
    ),
    amount: $checkedConvert('amount', (v) => v as num),
    message: $checkedConvert('message', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$GratuityCreateRequestToJson(
  GratuityCreateRequest instance,
) => <String, dynamic>{
  'creatorId': instance.creatorId,
  'kind': _$GratuityKindEnumMap[instance.kind]!,
  'amount': instance.amount,
  'message': ?instance.message,
};

const _$GratuityKindEnumMap = {
  GratuityKind.TIP: 'TIP',
  GratuityKind.BONUS: 'BONUS',
  GratuityKind.unknownDefaultOpenApi: 'unknown_default_open_api',
};
