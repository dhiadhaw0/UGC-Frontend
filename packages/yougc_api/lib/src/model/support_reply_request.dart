//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'support_reply_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SupportReplyRequest {
  /// Returns a new [SupportReplyRequest] instance.
  SupportReplyRequest({

    required  this.body,
  });

  @JsonKey(
    
    name: r'body',
    required: true,
    includeIfNull: false,
  )


  final String body;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SupportReplyRequest &&
      other.body == body;

    @override
    int get hashCode =>
        body.hashCode;

  factory SupportReplyRequest.fromJson(Map<String, dynamic> json) => _$SupportReplyRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SupportReplyRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

