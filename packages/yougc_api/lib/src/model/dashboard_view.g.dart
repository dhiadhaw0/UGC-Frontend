// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DashboardView _$DashboardViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('DashboardView', json, ($checkedConvert) {
      final val = DashboardView(
        usersByType: $checkedConvert(
          'usersByType',
          (v) => (v as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toInt()),
          ),
        ),
        creatorsPendingVerification: $checkedConvert(
          'creatorsPendingVerification',
          (v) => (v as num?)?.toInt(),
        ),
        bookingsByStatus: $checkedConvert(
          'bookingsByStatus',
          (v) => (v as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toInt()),
          ),
        ),
        paymentsByStatus: $checkedConvert(
          'paymentsByStatus',
          (v) => (v as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toInt()),
          ),
        ),
        escrowedAmount: $checkedConvert('escrowedAmount', (v) => v as num?),
        releasedAmount: $checkedConvert('releasedAmount', (v) => v as num?),
        platformRevenue: $checkedConvert('platformRevenue', (v) => v as num?),
        refundedAmount: $checkedConvert('refundedAmount', (v) => v as num?),
        openDisputes: $checkedConvert(
          'openDisputes',
          (v) => (v as num?)?.toInt(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$DashboardViewToJson(DashboardView instance) =>
    <String, dynamic>{
      'usersByType': ?instance.usersByType,
      'creatorsPendingVerification': ?instance.creatorsPendingVerification,
      'bookingsByStatus': ?instance.bookingsByStatus,
      'paymentsByStatus': ?instance.paymentsByStatus,
      'escrowedAmount': ?instance.escrowedAmount,
      'releasedAmount': ?instance.releasedAmount,
      'platformRevenue': ?instance.platformRevenue,
      'refundedAmount': ?instance.refundedAmount,
      'openDisputes': ?instance.openDisputes,
    };
