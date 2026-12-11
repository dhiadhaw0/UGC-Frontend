// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resolve_report_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResolveReportRequest _$ResolveReportRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ResolveReportRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['action']);
  final val = ResolveReportRequest(
    action: $checkedConvert(
      'action',
      (v) => $enumDecode(
        _$ModerationActionEnumMap,
        v,
        unknownValue: ModerationAction.unknownDefaultOpenApi,
      ),
    ),
    note: $checkedConvert('note', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$ResolveReportRequestToJson(
  ResolveReportRequest instance,
) => <String, dynamic>{
  'action': _$ModerationActionEnumMap[instance.action]!,
  'note': ?instance.note,
};

const _$ModerationActionEnumMap = {
  ModerationAction.DISMISS: 'DISMISS',
  ModerationAction.REMOVE_CONTENT: 'REMOVE_CONTENT',
  ModerationAction.unknownDefaultOpenApi: 'unknown_default_open_api',
};
