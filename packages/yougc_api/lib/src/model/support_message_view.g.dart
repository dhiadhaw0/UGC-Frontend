// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'support_message_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupportMessageView _$SupportMessageViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('SupportMessageView', json, ($checkedConvert) {
      final val = SupportMessageView(
        id: $checkedConvert('id', (v) => v as String?),
        body: $checkedConvert('body', (v) => v as String?),
        staff: $checkedConvert('staff', (v) => v as bool?),
        mine: $checkedConvert('mine', (v) => v as bool?),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$SupportMessageViewToJson(SupportMessageView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'body': ?instance.body,
      'staff': ?instance.staff,
      'mine': ?instance.mine,
      'createdAt': ?instance.createdAt?.toIso8601String(),
    };
