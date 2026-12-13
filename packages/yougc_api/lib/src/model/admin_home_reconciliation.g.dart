// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_home_reconciliation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminHomeReconciliation _$AdminHomeReconciliationFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AdminHomeReconciliation', json, ($checkedConvert) {
  final val = AdminHomeReconciliation(
    consistent: $checkedConvert('consistent', (v) => v as bool?),
    checks: $checkedConvert(
      'checks',
      (v) => (v as List<dynamic>?)
          ?.map((e) => AdminHomeCheck.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$AdminHomeReconciliationToJson(
  AdminHomeReconciliation instance,
) => <String, dynamic>{
  'consistent': ?instance.consistent,
  'checks': ?instance.checks?.map((e) => e.toJson()).toList(),
};
