// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_home_moderation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminHomeModeration _$AdminHomeModerationFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AdminHomeModeration', json, ($checkedConvert) {
  final val = AdminHomeModeration(
    creatorsPending: $checkedConvert(
      'creatorsPending',
      (v) => (v as num?)?.toInt(),
    ),
    reportsOpen: $checkedConvert('reportsOpen', (v) => (v as num?)?.toInt()),
    usersSuspendedLast7Days: $checkedConvert(
      'usersSuspendedLast7Days',
      (v) => (v as num?)?.toInt(),
    ),
    disputesOpen: $checkedConvert('disputesOpen', (v) => (v as num?)?.toInt()),
  );
  return val;
});

Map<String, dynamic> _$AdminHomeModerationToJson(
  AdminHomeModeration instance,
) => <String, dynamic>{
  'creatorsPending': ?instance.creatorsPending,
  'reportsOpen': ?instance.reportsOpen,
  'usersSuspendedLast7Days': ?instance.usersSuspendedLast7Days,
  'disputesOpen': ?instance.disputesOpen,
};
