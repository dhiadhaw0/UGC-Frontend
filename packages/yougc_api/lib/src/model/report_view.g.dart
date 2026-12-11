// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReportView _$ReportViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ReportView', json, ($checkedConvert) {
      final val = ReportView(
        id: $checkedConvert('id', (v) => v as String?),
        targetType: $checkedConvert(
          'targetType',
          (v) => $enumDecodeNullable(
            _$ReportTargetTypeEnumMap,
            v,
            unknownValue: ReportTargetType.unknownDefaultOpenApi,
          ),
        ),
        targetId: $checkedConvert('targetId', (v) => v as String?),
        reason: $checkedConvert(
          'reason',
          (v) => $enumDecodeNullable(
            _$ReportReasonEnumMap,
            v,
            unknownValue: ReportReason.unknownDefaultOpenApi,
          ),
        ),
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(
            _$ReportStatusEnumMap,
            v,
            unknownValue: ReportStatus.unknownDefaultOpenApi,
          ),
        ),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$ReportViewToJson(ReportView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'targetType': ?_$ReportTargetTypeEnumMap[instance.targetType],
      'targetId': ?instance.targetId,
      'reason': ?_$ReportReasonEnumMap[instance.reason],
      'status': ?_$ReportStatusEnumMap[instance.status],
      'createdAt': ?instance.createdAt?.toIso8601String(),
    };

const _$ReportTargetTypeEnumMap = {
  ReportTargetType.MESSAGE: 'MESSAGE',
  ReportTargetType.PORTFOLIO_ITEM: 'PORTFOLIO_ITEM',
  ReportTargetType.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$ReportReasonEnumMap = {
  ReportReason.SPAM: 'SPAM',
  ReportReason.HARASSMENT: 'HARASSMENT',
  ReportReason.INAPPROPRIATE: 'INAPPROPRIATE',
  ReportReason.ILLEGAL: 'ILLEGAL',
  ReportReason.OTHER: 'OTHER',
  ReportReason.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$ReportStatusEnumMap = {
  ReportStatus.OPEN: 'OPEN',
  ReportStatus.ACTIONED: 'ACTIONED',
  ReportStatus.DISMISSED: 'DISMISSED',
  ReportStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
