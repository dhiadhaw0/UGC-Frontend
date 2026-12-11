// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audit_log_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuditLogView _$AuditLogViewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AuditLogView', json, ($checkedConvert) {
  final val = AuditLogView(
    id: $checkedConvert('id', (v) => v as String?),
    actorId: $checkedConvert('actorId', (v) => v as String?),
    action: $checkedConvert('action', (v) => v as String?),
    entityType: $checkedConvert('entityType', (v) => v as String?),
    entityId: $checkedConvert('entityId', (v) => v as String?),
    before: $checkedConvert(
      'before',
      (v) =>
          (v as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as Object)),
    ),
    after: $checkedConvert(
      'after',
      (v) =>
          (v as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as Object)),
    ),
    createdAt: $checkedConvert(
      'createdAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
  );
  return val;
});

Map<String, dynamic> _$AuditLogViewToJson(AuditLogView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'actorId': ?instance.actorId,
      'action': ?instance.action,
      'entityType': ?instance.entityType,
      'entityId': ?instance.entityId,
      'before': ?instance.before,
      'after': ?instance.after,
      'createdAt': ?instance.createdAt?.toIso8601String(),
    };
