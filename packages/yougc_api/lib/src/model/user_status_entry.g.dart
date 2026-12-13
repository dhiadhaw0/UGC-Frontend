// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_status_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserStatusEntry _$UserStatusEntryFromJson(Map<String, dynamic> json) =>
    $checkedCreate('UserStatusEntry', json, ($checkedConvert) {
      final val = UserStatusEntry(
        id: $checkedConvert('id', (v) => v as String?),
        fromStatus: $checkedConvert(
          'fromStatus',
          (v) => $enumDecodeNullable(
            _$AccountStatusEnumMap,
            v,
            unknownValue: AccountStatus.unknownDefaultOpenApi,
          ),
        ),
        toStatus: $checkedConvert(
          'toStatus',
          (v) => $enumDecodeNullable(
            _$AccountStatusEnumMap,
            v,
            unknownValue: AccountStatus.unknownDefaultOpenApi,
          ),
        ),
        reason: $checkedConvert('reason', (v) => v as String?),
        actorId: $checkedConvert('actorId', (v) => v as String?),
        actorEmail: $checkedConvert('actorEmail', (v) => v as String?),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$UserStatusEntryToJson(UserStatusEntry instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'fromStatus': ?_$AccountStatusEnumMap[instance.fromStatus],
      'toStatus': ?_$AccountStatusEnumMap[instance.toStatus],
      'reason': ?instance.reason,
      'actorId': ?instance.actorId,
      'actorEmail': ?instance.actorEmail,
      'createdAt': ?instance.createdAt?.toIso8601String(),
    };

const _$AccountStatusEnumMap = {
  AccountStatus.ACTIVE: 'ACTIVE',
  AccountStatus.SUSPENDED: 'SUSPENDED',
  AccountStatus.DELETED: 'DELETED',
  AccountStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
