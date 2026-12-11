//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'open_dispute_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class OpenDisputeRequest {
  /// Returns a new [OpenDisputeRequest] instance.
  OpenDisputeRequest({

    required  this.reason,
  });

  @JsonKey(
    
    name: r'reason',
    required: true,
    includeIfNull: false,
  )


  final String reason;





    @override
    bool operator ==(Object other) => identical(this, other) || other is OpenDisputeRequest &&
      other.reason == reason;

    @override
    int get hashCode =>
        reason.hashCode;

  factory OpenDisputeRequest.fromJson(Map<String, dynamic> json) => _$OpenDisputeRequestFromJson(json);

  Map<String, dynamic> toJson() => _$OpenDisputeRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

