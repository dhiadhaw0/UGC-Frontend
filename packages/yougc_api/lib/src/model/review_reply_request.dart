//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'review_reply_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ReviewReplyRequest {
  /// Returns a new [ReviewReplyRequest] instance.
  ReviewReplyRequest({

    required  this.reply,
  });

  @JsonKey(
    
    name: r'reply',
    required: true,
    includeIfNull: false,
  )


  final String reply;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ReviewReplyRequest &&
      other.reply == reply;

    @override
    int get hashCode =>
        reply.hashCode;

  factory ReviewReplyRequest.fromJson(Map<String, dynamic> json) => _$ReviewReplyRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ReviewReplyRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

