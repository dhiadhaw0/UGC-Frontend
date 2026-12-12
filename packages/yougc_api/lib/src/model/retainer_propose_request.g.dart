// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'retainer_propose_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RetainerProposeRequest _$RetainerProposeRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('RetainerProposeRequest', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const ['creatorId', 'title', 'monthlyAmount', 'startDate'],
  );
  final val = RetainerProposeRequest(
    creatorId: $checkedConvert('creatorId', (v) => v as String),
    title: $checkedConvert('title', (v) => v as String),
    description: $checkedConvert('description', (v) => v as String?),
    monthlyAmount: $checkedConvert('monthlyAmount', (v) => v as num),
    deliveryDays: $checkedConvert('deliveryDays', (v) => (v as num?)?.toInt()),
    startDate: $checkedConvert('startDate', (v) => DateTime.parse(v as String)),
    endDate: $checkedConvert(
      'endDate',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
  );
  return val;
});

Map<String, dynamic> _$RetainerProposeRequestToJson(
  RetainerProposeRequest instance,
) => <String, dynamic>{
  'creatorId': instance.creatorId,
  'title': instance.title,
  'description': ?instance.description,
  'monthlyAmount': instance.monthlyAmount,
  'deliveryDays': ?instance.deliveryDays,
  'startDate': instance.startDate.toIso8601String(),
  'endDate': ?instance.endDate?.toIso8601String(),
};
