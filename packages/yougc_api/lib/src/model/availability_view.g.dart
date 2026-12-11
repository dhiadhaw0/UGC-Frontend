// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'availability_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AvailabilityView _$AvailabilityViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AvailabilityView', json, ($checkedConvert) {
      final val = AvailabilityView(
        startDate: $checkedConvert(
          'startDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        endDate: $checkedConvert(
          'endDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        kind: $checkedConvert(
          'kind',
          (v) => $enumDecodeNullable(
            _$AvailabilityKindEnumMap,
            v,
            unknownValue: AvailabilityKind.unknownDefaultOpenApi,
          ),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AvailabilityViewToJson(AvailabilityView instance) =>
    <String, dynamic>{
      'startDate': ?instance.startDate?.toIso8601String(),
      'endDate': ?instance.endDate?.toIso8601String(),
      'kind': ?_$AvailabilityKindEnumMap[instance.kind],
    };

const _$AvailabilityKindEnumMap = {
  AvailabilityKind.AVAILABLE: 'AVAILABLE',
  AvailabilityKind.BLOCKED: 'BLOCKED',
  AvailabilityKind.unknownDefaultOpenApi: 'unknown_default_open_api',
};
