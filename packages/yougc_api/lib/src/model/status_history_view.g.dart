// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'status_history_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StatusHistoryView _$StatusHistoryViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('StatusHistoryView', json, ($checkedConvert) {
      final val = StatusHistoryView(
        fromStatus: $checkedConvert(
          'fromStatus',
          (v) => $enumDecodeNullable(
            _$BookingStatusEnumMap,
            v,
            unknownValue: BookingStatus.unknownDefaultOpenApi,
          ),
        ),
        toStatus: $checkedConvert(
          'toStatus',
          (v) => $enumDecodeNullable(
            _$BookingStatusEnumMap,
            v,
            unknownValue: BookingStatus.unknownDefaultOpenApi,
          ),
        ),
        changedBy: $checkedConvert('changedBy', (v) => v as String?),
        reason: $checkedConvert('reason', (v) => v as String?),
        changedAt: $checkedConvert(
          'changedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$StatusHistoryViewToJson(StatusHistoryView instance) =>
    <String, dynamic>{
      'fromStatus': ?_$BookingStatusEnumMap[instance.fromStatus],
      'toStatus': ?_$BookingStatusEnumMap[instance.toStatus],
      'changedBy': ?instance.changedBy,
      'reason': ?instance.reason,
      'changedAt': ?instance.changedAt?.toIso8601String(),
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
