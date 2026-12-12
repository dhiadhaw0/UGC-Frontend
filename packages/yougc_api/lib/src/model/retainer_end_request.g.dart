// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'retainer_end_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RetainerEndRequest _$RetainerEndRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('RetainerEndRequest', json, ($checkedConvert) {
      final val = RetainerEndRequest(
        reason: $checkedConvert('reason', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$RetainerEndRequestToJson(RetainerEndRequest instance) =>
    <String, dynamic>{'reason': ?instance.reason};
