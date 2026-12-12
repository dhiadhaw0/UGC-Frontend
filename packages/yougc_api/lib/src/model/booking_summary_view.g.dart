// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_summary_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BookingSummaryView _$BookingSummaryViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('BookingSummaryView', json, ($checkedConvert) {
      final val = BookingSummaryView(
        id: $checkedConvert('id', (v) => v as String?),
        briefId: $checkedConvert('briefId', (v) => v as String?),
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(
            _$BookingStatusEnumMap,
            v,
            unknownValue: BookingStatus.unknownDefaultOpenApi,
          ),
        ),
        totalCost: $checkedConvert('totalCost', (v) => v as num?),
        currency: $checkedConvert('currency', (v) => v as String?),
        shootDate: $checkedConvert(
          'shootDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        shootLocation: $checkedConvert('shootLocation', (v) => v as String?),
        memberCount: $checkedConvert(
          'memberCount',
          (v) => (v as num?)?.toInt(),
        ),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        title: $checkedConvert('title', (v) => v as String?),
        sourceType: $checkedConvert(
          'sourceType',
          (v) => $enumDecodeNullable(
            _$BookingSourceEnumMap,
            v,
            unknownValue: BookingSource.unknownDefaultOpenApi,
          ),
        ),
      );
      return val;
    });

Map<String, dynamic> _$BookingSummaryViewToJson(BookingSummaryView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'briefId': ?instance.briefId,
      'status': ?_$BookingStatusEnumMap[instance.status],
      'totalCost': ?instance.totalCost,
      'currency': ?instance.currency,
      'shootDate': ?instance.shootDate?.toIso8601String(),
      'shootLocation': ?instance.shootLocation,
      'memberCount': ?instance.memberCount,
      'createdAt': ?instance.createdAt?.toIso8601String(),
      'title': ?instance.title,
      'sourceType': ?_$BookingSourceEnumMap[instance.sourceType],
    };

const _$BookingStatusEnumMap = {
  BookingStatus.PENDING: 'PENDING',
  BookingStatus.CONFIRMED: 'CONFIRMED',
  BookingStatus.IN_PROGRESS: 'IN_PROGRESS',
  BookingStatus.DELIVERED: 'DELIVERED',
  BookingStatus.COMPLETED: 'COMPLETED',
  BookingStatus.CANCELLED: 'CANCELLED',
  BookingStatus.DISPUTED: 'DISPUTED',
  BookingStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$BookingSourceEnumMap = {
  BookingSource.BRIEF: 'BRIEF',
  BookingSource.JOB: 'JOB',
  BookingSource.GIG: 'GIG',
  BookingSource.QUOTE: 'QUOTE',
  BookingSource.RETAINER: 'RETAINER',
  BookingSource.unknownDefaultOpenApi: 'unknown_default_open_api',
};
