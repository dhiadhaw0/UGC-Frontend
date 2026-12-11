//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'remove_creator_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RemoveCreatorRequest {
  /// Returns a new [RemoveCreatorRequest] instance.
  RemoveCreatorRequest({

    required  this.reason,
  });

  @JsonKey(
    
    name: r'reason',
    required: true,
    includeIfNull: false,
  )


  final String reason;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RemoveCreatorRequest &&
      other.reason == reason;

    @override
    int get hashCode =>
        reason.hashCode;

  factory RemoveCreatorRequest.fromJson(Map<String, dynamic> json) => _$RemoveCreatorRequestFromJson(json);

  Map<String, dynamic> toJson() => _$RemoveCreatorRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

