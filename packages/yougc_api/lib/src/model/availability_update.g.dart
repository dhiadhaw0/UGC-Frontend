// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'availability_update.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AvailabilityUpdate _$AvailabilityUpdateFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AvailabilityUpdate', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['entries']);
      final val = AvailabilityUpdate(
        entries: $checkedConvert(
          'entries',
          (v) => (v as List<dynamic>)
              .map((e) => AvailabilityEntry.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AvailabilityUpdateToJson(AvailabilityUpdate instance) =>
    <String, dynamic>{
      'entries': instance.entries.map((e) => e.toJson()).toList(),
    };
