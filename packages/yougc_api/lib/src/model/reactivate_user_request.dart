//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'reactivate_user_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ReactivateUserRequest {
  /// Returns a new [ReactivateUserRequest] instance.
  ReactivateUserRequest({

     this.reason,
  });

  @JsonKey(
    
    name: r'reason',
    required: false,
    includeIfNull: false,
  )


  final String? reason;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ReactivateUserRequest &&
      other.reason == reason;

    @override
    int get hashCode =>
        reason.hashCode;

  factory ReactivateUserRequest.fromJson(Map<String, dynamic> json) => _$ReactivateUserRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ReactivateUserRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

