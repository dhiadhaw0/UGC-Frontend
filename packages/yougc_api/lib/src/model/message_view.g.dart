// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MessageView _$MessageViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MessageView', json, ($checkedConvert) {
      final val = MessageView(
        id: $checkedConvert('id', (v) => v as String?),
        conversationId: $checkedConvert('conversationId', (v) => v as String?),
        senderId: $checkedConvert('senderId', (v) => v as String?),
        senderName: $checkedConvert('senderName', (v) => v as String?),
        messageType: $checkedConvert(
          'messageType',
          (v) => $enumDecodeNullable(
            _$MessageTypeEnumMap,
            v,
            unknownValue: MessageType.unknownDefaultOpenApi,
          ),
        ),
        content: $checkedConvert('content', (v) => v as String?),
        fileUrl: $checkedConvert('fileUrl', (v) => v as String?),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        scanStatus: $checkedConvert(
          'scanStatus',
          (v) => $enumDecodeNullable(
            _$FileScanStatusEnumMap,
            v,
            unknownValue: FileScanStatus.unknownDefaultOpenApi,
          ),
        ),
        hidden: $checkedConvert('hidden', (v) => v as bool?),
      );
      return val;
    });

Map<String, dynamic> _$MessageViewToJson(MessageView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'conversationId': ?instance.conversationId,
      'senderId': ?instance.senderId,
      'senderName': ?instance.senderName,
      'messageType': ?_$MessageTypeEnumMap[instance.messageType],
      'content': ?instance.content,
      'fileUrl': ?instance.fileUrl,
      'createdAt': ?instance.createdAt?.toIso8601String(),
      'scanStatus': ?_$FileScanStatusEnumMap[instance.scanStatus],
      'hidden': ?instance.hidden,
    };

const _$MessageTypeEnumMap = {
  MessageType.TEXT: 'TEXT',
  MessageType.FILE: 'FILE',
  MessageType.SYSTEM: 'SYSTEM',
  MessageType.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$FileScanStatusEnumMap = {
  FileScanStatus.PENDING: 'PENDING',
  FileScanStatus.CLEAN: 'CLEAN',
  FileScanStatus.INFECTED: 'INFECTED',
  FileScanStatus.ERROR: 'ERROR',
  FileScanStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
