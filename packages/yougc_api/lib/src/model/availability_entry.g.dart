// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'availability_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AvailabilityEntry _$AvailabilityEntryFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AvailabilityEntry', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['startDate', 'endDate', 'kind']);
      final val = AvailabilityEntry(
        startDate: $checkedConvert(
          'startDate',
          (v) => DateTime.parse(v as String),
        ),
        endDate: $checkedConvert('endDate', (v) => DateTime.parse(v as String)),
        kind: $checkedConvert(
          'kind',
          (v) => $enumDecode(
            _$AvailabilityKindEnumMap,
            v,
            unknownValue: AvailabilityKind.unknownDefaultOpenApi,
          ),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AvailabilityEntryToJson(AvailabilityEntry instance) =>
    <String, dynamic>{
      'startDate': instance.startDate.toIso8601String(),
      'endDate': instance.endDate.toIso8601String(),
      'kind': _$AvailabilityKindEnumMap[instance.kind]!,
    };

const _$AvailabilityKindEnumMap = {
  AvailabilityKind.AVAILABLE: 'AVAILABLE',
  AvailabilityKind.BLOCKED: 'BLOCKED',
  AvailabilityKind.unknownDefaultOpenApi: 'unknown_default_open_api',
};
