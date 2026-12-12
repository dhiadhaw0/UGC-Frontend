//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'subscribe_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SubscribeRequest {
  /// Returns a new [SubscribeRequest] instance.
  SubscribeRequest({

    required  this.planId,
  });

  @JsonKey(
    
    name: r'planId',
    required: true,
    includeIfNull: false,
  )


  final String planId;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SubscribeRequest &&
      other.planId == planId;

    @override
    int get hashCode =>
        planId.hashCode;

  factory SubscribeRequest.fromJson(Map<String, dynamic> json) => _$SubscribeRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SubscribeRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

