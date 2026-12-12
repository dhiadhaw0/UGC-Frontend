// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'support_reply_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupportReplyRequest _$SupportReplyRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('SupportReplyRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['body']);
      final val = SupportReplyRequest(
        body: $checkedConvert('body', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$SupportReplyRequestToJson(
  SupportReplyRequest instance,
) => <String, dynamic>{'body': instance.body};
