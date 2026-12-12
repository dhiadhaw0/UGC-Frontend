// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_reply_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReviewReplyRequest _$ReviewReplyRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ReviewReplyRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['reply']);
      final val = ReviewReplyRequest(
        reply: $checkedConvert('reply', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$ReviewReplyRequestToJson(ReviewReplyRequest instance) =>
    <String, dynamic>{'reply': instance.reply};
