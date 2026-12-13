// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_home_finance.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminHomeFinance _$AdminHomeFinanceFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminHomeFinance', json, ($checkedConvert) {
      final val = AdminHomeFinance(
        escrow: $checkedConvert(
          'escrow',
          (v) => (v as List<dynamic>?)
              ?.map((e) => PerformanceMoney.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        withdrawalsToPay: $checkedConvert(
          'withdrawalsToPay',
          (v) => (v as num?)?.toInt(),
        ),
        withdrawalsToPayTotals: $checkedConvert(
          'withdrawalsToPayTotals',
          (v) => (v as List<dynamic>?)
              ?.map((e) => PerformanceMoney.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        documentsThisMonth: $checkedConvert(
          'documentsThisMonth',
          (v) => v == null
              ? null
              : AdminHomeDocuments.fromJson(v as Map<String, dynamic>),
        ),
        refundsLast30Days: $checkedConvert(
          'refundsLast30Days',
          (v) => (v as num?)?.toInt(),
        ),
        refundsLast30DaysTotals: $checkedConvert(
          'refundsLast30DaysTotals',
          (v) => (v as List<dynamic>?)
              ?.map((e) => PerformanceMoney.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        reconciliation: $checkedConvert(
          'reconciliation',
          (v) => v == null
              ? null
              : AdminHomeReconciliation.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AdminHomeFinanceToJson(AdminHomeFinance instance) =>
    <String, dynamic>{
      'escrow': ?instance.escrow?.map((e) => e.toJson()).toList(),
      'withdrawalsToPay': ?instance.withdrawalsToPay,
      'withdrawalsToPayTotals': ?instance.withdrawalsToPayTotals
          ?.map((e) => e.toJson())
          .toList(),
      'documentsThisMonth': ?instance.documentsThisMonth?.toJson(),
      'refundsLast30Days': ?instance.refundsLast30Days,
      'refundsLast30DaysTotals': ?instance.refundsLast30DaysTotals
          ?.map((e) => e.toJson())
          .toList(),
      'reconciliation': ?instance.reconciliation?.toJson(),
    };
