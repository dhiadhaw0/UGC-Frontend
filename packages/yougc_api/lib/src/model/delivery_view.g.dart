// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delivery_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeliveryView _$DeliveryViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('DeliveryView', json, ($checkedConvert) {
      final val = DeliveryView(
        id: $checkedConvert('id', (v) => v as String?),
        bookingId: $checkedConvert('bookingId', (v) => v as String?),
        creatorId: $checkedConvert('creatorId', (v) => v as String?),
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(
            _$DeliveryStatusEnumMap,
            v,
            unknownValue: DeliveryStatus.unknownDefaultOpenApi,
          ),
        ),
        submittedAt: $checkedConvert(
          'submittedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        reviewedAt: $checkedConvert(
          'reviewedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        reviewComment: $checkedConvert('reviewComment', (v) => v as String?),
        revisionCount: $checkedConvert(
          'revisionCount',
          (v) => (v as num?)?.toInt(),
        ),
        maxRevisions: $checkedConvert(
          'maxRevisions',
          (v) => (v as num?)?.toInt(),
        ),
        files: $checkedConvert(
          'files',
          (v) => (v as List<dynamic>?)
              ?.map((e) => DeliveryFileView.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$DeliveryViewToJson(DeliveryView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'bookingId': ?instance.bookingId,
      'creatorId': ?instance.creatorId,
      'status': ?_$DeliveryStatusEnumMap[instance.status],
      'submittedAt': ?instance.submittedAt?.toIso8601String(),
      'reviewedAt': ?instance.reviewedAt?.toIso8601String(),
      'reviewComment': ?instance.reviewComment,
      'revisionCount': ?instance.revisionCount,
      'maxRevisions': ?instance.maxRevisions,
      'files': ?instance.files?.map((e) => e.toJson()).toList(),
    };

const _$DeliveryStatusEnumMap = {
  DeliveryStatus.PENDING: 'PENDING',
  DeliveryStatus.UPLOADED: 'UPLOADED',
  DeliveryStatus.UNDER_REVIEW: 'UNDER_REVIEW',
  DeliveryStatus.APPROVED: 'APPROVED',
  DeliveryStatus.REVISION_REQUESTED: 'REVISION_REQUESTED',
  DeliveryStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
