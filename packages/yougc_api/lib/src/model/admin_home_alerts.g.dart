// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_home_alerts.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminHomeAlerts _$AdminHomeAlertsFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminHomeAlerts', json, ($checkedConvert) {
      final val = AdminHomeAlerts(
        withdrawalsPending: $checkedConvert(
          'withdrawalsPending',
          (v) => (v as num?)?.toInt(),
        ),
        disputesOver48h: $checkedConvert(
          'disputesOver48h',
          (v) => (v as num?)?.toInt(),
        ),
        filesScanStuck: $checkedConvert(
          'filesScanStuck',
          (v) => (v as num?)?.toInt(),
        ),
        filesScanError: $checkedConvert(
          'filesScanError',
          (v) => (v as num?)?.toInt(),
        ),
        ledgerUnbalanced: $checkedConvert(
          'ledgerUnbalanced',
          (v) => (v as num?)?.toInt(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AdminHomeAlertsToJson(AdminHomeAlerts instance) =>
    <String, dynamic>{
      'withdrawalsPending': ?instance.withdrawalsPending,
      'disputesOver48h': ?instance.disputesOver48h,
      'filesScanStuck': ?instance.filesScanStuck,
      'filesScanError': ?instance.filesScanError,
      'ledgerUnbalanced': ?instance.ledgerUnbalanced,
    };
