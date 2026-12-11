// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationView _$NotificationViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('NotificationView', json, ($checkedConvert) {
      final val = NotificationView(
        id: $checkedConvert('id', (v) => v as String?),
        type: $checkedConvert('type', (v) => v as String?),
        title: $checkedConvert('title', (v) => v as String?),
        body: $checkedConvert('body', (v) => v as String?),
        data: $checkedConvert(
          'data',
          (v) => (v as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as Object),
          ),
        ),
        readAt: $checkedConvert(
          'readAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$NotificationViewToJson(NotificationView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'type': ?instance.type,
      'title': ?instance.title,
      'body': ?instance.body,
      'data': ?instance.data,
      'readAt': ?instance.readAt?.toIso8601String(),
      'createdAt': ?instance.createdAt?.toIso8601String(),
    };
