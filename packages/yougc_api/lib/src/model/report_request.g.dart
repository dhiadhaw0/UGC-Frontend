// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReportRequest _$ReportRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ReportRequest', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['targetType', 'targetId', 'reason'],
      );
      final val = ReportRequest(
        targetType: $checkedConvert(
          'targetType',
          (v) => $enumDecode(
            _$ReportTargetTypeEnumMap,
            v,
            unknownValue: ReportTargetType.unknownDefaultOpenApi,
          ),
        ),
        targetId: $checkedConvert('targetId', (v) => v as String),
        reason: $checkedConvert(
          'reason',
          (v) => $enumDecode(
            _$ReportReasonEnumMap,
            v,
            unknownValue: ReportReason.unknownDefaultOpenApi,
          ),
        ),
        details: $checkedConvert('details', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$ReportRequestToJson(ReportRequest instance) =>
    <String, dynamic>{
      'targetType': _$ReportTargetTypeEnumMap[instance.targetType]!,
      'targetId': instance.targetId,
      'reason': _$ReportReasonEnumMap[instance.reason]!,
      'details': ?instance.details,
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
