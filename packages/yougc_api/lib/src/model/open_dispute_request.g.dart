// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'open_dispute_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OpenDisputeRequest _$OpenDisputeRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('OpenDisputeRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['reason']);
      final val = OpenDisputeRequest(
        reason: $checkedConvert('reason', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$OpenDisputeRequestToJson(OpenDisputeRequest instance) =>
    <String, dynamic>{'reason': instance.reason};
