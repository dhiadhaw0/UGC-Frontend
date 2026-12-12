// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agency_payout_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AgencyPayoutView _$AgencyPayoutViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AgencyPayoutView', json, ($checkedConvert) {
      final val = AgencyPayoutView(
        id: $checkedConvert('id', (v) => v as String?),
        bookingId: $checkedConvert('bookingId', (v) => v as String?),
        gross: $checkedConvert('gross', (v) => v as num?),
        platformFee: $checkedConvert('platformFee', (v) => v as num?),
        withholdingAmount: $checkedConvert(
          'withholdingAmount',
          (v) => v as num?,
        ),
        net: $checkedConvert('net', (v) => v as num?),
        currency: $checkedConvert('currency', (v) => v as String?),
        releasedAt: $checkedConvert(
          'releasedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AgencyPayoutViewToJson(AgencyPayoutView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'bookingId': ?instance.bookingId,
      'gross': ?instance.gross,
      'platformFee': ?instance.platformFee,
      'withholdingAmount': ?instance.withholdingAmount,
      'net': ?instance.net,
      'currency': ?instance.currency,
      'releasedAt': ?instance.releasedAt?.toIso8601String(),
      'createdAt': ?instance.createdAt?.toIso8601String(),
    };
