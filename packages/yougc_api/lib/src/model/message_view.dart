//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/file_scan_status.dart';
import 'package:yougc_api/src/model/message_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'message_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MessageView {
  /// Returns a new [MessageView] instance.
  MessageView({

     this.id,

     this.conversationId,

     this.senderId,

     this.senderName,

     this.messageType,

     this.content,

     this.fileUrl,

     this.createdAt,

     this.scanStatus,

     this.hidden,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'conversationId',
    required: false,
    includeIfNull: false,
  )


  final String? conversationId;



  @JsonKey(
    
    name: r'senderId',
    required: false,
    includeIfNull: false,
  )


  final String? senderId;



  @JsonKey(
    
    name: r'senderName',
    required: false,
    includeIfNull: false,
  )


  final String? senderName;



  @JsonKey(
    
    name: r'messageType',
    required: false,
    includeIfNull: false,
  unknownEnumValue: MessageType.unknownDefaultOpenApi,
  )


  final MessageType? messageType;



  @JsonKey(
    
    name: r'content',
    required: false,
    includeIfNull: false,
  )


  final String? content;



  @JsonKey(
    
    name: r'fileUrl',
    required: false,
    includeIfNull: false,
  )


  final String? fileUrl;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;



  @JsonKey(
    
    name: r'scanStatus',
    required: false,
    includeIfNull: false,
  unknownEnumValue: FileScanStatus.unknownDefaultOpenApi,
  )


  final FileScanStatus? scanStatus;



  @JsonKey(
    
    name: r'hidden',
    required: false,
    includeIfNull: false,
  )


  final bool? hidden;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MessageView &&
      other.id == id &&
      other.conversationId == conversationId &&
      other.senderId == senderId &&
      other.senderName == senderName &&
      other.messageType == messageType &&
      other.content == content &&
      other.fileUrl == fileUrl &&
      other.createdAt == createdAt &&
      other.scanStatus == scanStatus &&
      other.hidden == hidden;

    @override
    int get hashCode =>
        id.hashCode +
        conversationId.hashCode +
        senderId.hashCode +
        senderName.hashCode +
        messageType.hashCode +
        content.hashCode +
        fileUrl.hashCode +
        createdAt.hashCode +
        scanStatus.hashCode +
        hidden.hashCode;

  factory MessageView.fromJson(Map<String, dynamic> json) => _$MessageViewFromJson(json);

  Map<String, dynamic> toJson() => _$MessageViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

