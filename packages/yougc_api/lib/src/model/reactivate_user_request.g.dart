// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reactivate_user_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReactivateUserRequest _$ReactivateUserRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ReactivateUserRequest', json, ($checkedConvert) {
  final val = ReactivateUserRequest(
    reason: $checkedConvert('reason', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$ReactivateUserRequestToJson(
  ReactivateUserRequest instance,
) => <String, dynamic>{'reason': ?instance.reason};
