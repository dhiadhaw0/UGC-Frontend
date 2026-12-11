// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_message_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendMessageRequest _$SendMessageRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('SendMessageRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['messageType']);
      final val = SendMessageRequest(
        messageType: $checkedConvert(
          'messageType',
          (v) => $enumDecode(
            _$MessageTypeEnumMap,
            v,
            unknownValue: MessageType.unknownDefaultOpenApi,
          ),
        ),
        content: $checkedConvert('content', (v) => v as String?),
        storageKey: $checkedConvert('storageKey', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$SendMessageRequestToJson(SendMessageRequest instance) =>
    <String, dynamic>{
      'messageType': _$MessageTypeEnumMap[instance.messageType]!,
      'content': ?instance.content,
      'storageKey': ?instance.storageKey,
    };

const _$MessageTypeEnumMap = {
  MessageType.TEXT: 'TEXT',
  MessageType.FILE: 'FILE',
  MessageType.SYSTEM: 'SYSTEM',
  MessageType.unknownDefaultOpenApi: 'unknown_default_open_api',
};
