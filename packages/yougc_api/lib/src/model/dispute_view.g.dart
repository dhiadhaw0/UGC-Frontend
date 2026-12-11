// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dispute_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DisputeView _$DisputeViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('DisputeView', json, ($checkedConvert) {
      final val = DisputeView(
        id: $checkedConvert('id', (v) => v as String?),
        bookingId: $checkedConvert('bookingId', (v) => v as String?),
        openedBy: $checkedConvert('openedBy', (v) => v as String?),
        reason: $checkedConvert('reason', (v) => v as String?),
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(
            _$DisputeStatusEnumMap,
            v,
            unknownValue: DisputeStatus.unknownDefaultOpenApi,
          ),
        ),
        resolution: $checkedConvert('resolution', (v) => v as String?),
        resolvedAt: $checkedConvert(
          'resolvedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        campaignCreatorId: $checkedConvert(
          'campaignCreatorId',
          (v) => v as String?,
        ),
      );
      return val;
    });

Map<String, dynamic> _$DisputeViewToJson(DisputeView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'bookingId': ?instance.bookingId,
      'openedBy': ?instance.openedBy,
      'reason': ?instance.reason,
      'status': ?_$DisputeStatusEnumMap[instance.status],
      'resolution': ?instance.resolution,
      'resolvedAt': ?instance.resolvedAt?.toIso8601String(),
      'createdAt': ?instance.createdAt?.toIso8601String(),
      'campaignCreatorId': ?instance.campaignCreatorId,
    };

const _$DisputeStatusEnumMap = {
  DisputeStatus.OPEN: 'OPEN',
  DisputeStatus.UNDER_REVIEW: 'UNDER_REVIEW',
  DisputeStatus.RESOLVED_BRAND: 'RESOLVED_BRAND',
  DisputeStatus.RESOLVED_CREATOR: 'RESOLVED_CREATOR',
  DisputeStatus.SPLIT: 'SPLIT',
  DisputeStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
