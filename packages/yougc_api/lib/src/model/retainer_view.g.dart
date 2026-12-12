// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'retainer_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RetainerView _$RetainerViewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('RetainerView', json, ($checkedConvert) {
  final val = RetainerView(
    id: $checkedConvert('id', (v) => v as String?),
    brandId: $checkedConvert('brandId', (v) => v as String?),
    brandName: $checkedConvert('brandName', (v) => v as String?),
    creatorId: $checkedConvert('creatorId', (v) => v as String?),
    creatorName: $checkedConvert('creatorName', (v) => v as String?),
    title: $checkedConvert('title', (v) => v as String?),
    description: $checkedConvert('description', (v) => v as String?),
    monthlyAmount: $checkedConvert('monthlyAmount', (v) => v as num?),
    currency: $checkedConvert('currency', (v) => v as String?),
    deliveryDays: $checkedConvert('deliveryDays', (v) => (v as num?)?.toInt()),
    startDate: $checkedConvert(
      'startDate',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    endDate: $checkedConvert(
      'endDate',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    status: $checkedConvert(
      'status',
      (v) => $enumDecodeNullable(
        _$RetainerStatusEnumMap,
        v,
        unknownValue: RetainerStatus.unknownDefaultOpenApi,
      ),
    ),
    nextCycleOn: $checkedConvert(
      'nextCycleOn',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    endedReason: $checkedConvert('endedReason', (v) => v as String?),
    createdAt: $checkedConvert(
      'createdAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    cycles: $checkedConvert(
      'cycles',
      (v) => (v as List<dynamic>?)
          ?.map((e) => RetainerCycleView.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$RetainerViewToJson(RetainerView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'brandId': ?instance.brandId,
      'brandName': ?instance.brandName,
      'creatorId': ?instance.creatorId,
      'creatorName': ?instance.creatorName,
      'title': ?instance.title,
      'description': ?instance.description,
      'monthlyAmount': ?instance.monthlyAmount,
      'currency': ?instance.currency,
      'deliveryDays': ?instance.deliveryDays,
      'startDate': ?instance.startDate?.toIso8601String(),
      'endDate': ?instance.endDate?.toIso8601String(),
      'status': ?_$RetainerStatusEnumMap[instance.status],
      'nextCycleOn': ?instance.nextCycleOn?.toIso8601String(),
      'endedReason': ?instance.endedReason,
      'createdAt': ?instance.createdAt?.toIso8601String(),
      'cycles': ?instance.cycles?.map((e) => e.toJson()).toList(),
    };

const _$RetainerStatusEnumMap = {
  RetainerStatus.PROPOSED: 'PROPOSED',
  RetainerStatus.ACTIVE: 'ACTIVE',
  RetainerStatus.DECLINED: 'DECLINED',
  RetainerStatus.ENDED: 'ENDED',
  RetainerStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
