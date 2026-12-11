//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/message_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'send_message_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SendMessageRequest {
  /// Returns a new [SendMessageRequest] instance.
  SendMessageRequest({

    required  this.messageType,

     this.content,

     this.storageKey,
  });

  @JsonKey(
    
    name: r'messageType',
    required: true,
    includeIfNull: false,
  unknownEnumValue: MessageType.unknownDefaultOpenApi,
  )


  final MessageType messageType;



  @JsonKey(
    
    name: r'content',
    required: false,
    includeIfNull: false,
  )


  final String? content;



  @JsonKey(
    
    name: r'storageKey',
    required: false,
    includeIfNull: false,
  )


  final String? storageKey;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SendMessageRequest &&
      other.messageType == messageType &&
      other.content == content &&
      other.storageKey == storageKey;

    @override
    int get hashCode =>
        messageType.hashCode +
        content.hashCode +
        storageKey.hashCode;

  factory SendMessageRequest.fromJson(Map<String, dynamic> json) => _$SendMessageRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SendMessageRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

