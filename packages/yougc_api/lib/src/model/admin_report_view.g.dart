// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_report_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminReportView _$AdminReportViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminReportView', json, ($checkedConvert) {
      final val = AdminReportView(
        id: $checkedConvert('id', (v) => v as String?),
        reporterId: $checkedConvert('reporterId', (v) => v as String?),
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
        details: $checkedConvert('details', (v) => v as String?),
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(
            _$ReportStatusEnumMap,
            v,
            unknownValue: ReportStatus.unknownDefaultOpenApi,
          ),
        ),
        contentPreview: $checkedConvert('contentPreview', (v) => v as String?),
        resolvedBy: $checkedConvert('resolvedBy', (v) => v as String?),
        resolutionNote: $checkedConvert('resolutionNote', (v) => v as String?),
        resolvedAt: $checkedConvert(
          'resolvedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AdminReportViewToJson(AdminReportView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'reporterId': ?instance.reporterId,
      'targetType': ?_$ReportTargetTypeEnumMap[instance.targetType],
      'targetId': ?instance.targetId,
      'reason': ?_$ReportReasonEnumMap[instance.reason],
      'details': ?instance.details,
      'status': ?_$ReportStatusEnumMap[instance.status],
      'contentPreview': ?instance.contentPreview,
      'resolvedBy': ?instance.resolvedBy,
      'resolutionNote': ?instance.resolutionNote,
      'resolvedAt': ?instance.resolvedAt?.toIso8601String(),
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
