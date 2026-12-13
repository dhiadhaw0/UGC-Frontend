// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'suspend_user_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SuspendUserRequest _$SuspendUserRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('SuspendUserRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['reason']);
      final val = SuspendUserRequest(
        reason: $checkedConvert('reason', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$SuspendUserRequestToJson(SuspendUserRequest instance) =>
    <String, dynamic>{'reason': instance.reason};
