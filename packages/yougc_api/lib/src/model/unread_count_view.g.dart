// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'unread_count_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UnreadCountView _$UnreadCountViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('UnreadCountView', json, ($checkedConvert) {
      final val = UnreadCountView(
        unread: $checkedConvert('unread', (v) => (v as num?)?.toInt()),
      );
      return val;
    });

Map<String, dynamic> _$UnreadCountViewToJson(UnreadCountView instance) =>
    <String, dynamic>{'unread': ?instance.unread};
