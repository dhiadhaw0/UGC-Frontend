//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'retainer_end_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RetainerEndRequest {
  /// Returns a new [RetainerEndRequest] instance.
  RetainerEndRequest({

     this.reason,
  });

  @JsonKey(
    
    name: r'reason',
    required: false,
    includeIfNull: false,
  )


  final String? reason;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RetainerEndRequest &&
      other.reason == reason;

    @override
    int get hashCode =>
        reason.hashCode;

  factory RetainerEndRequest.fromJson(Map<String, dynamic> json) => _$RetainerEndRequestFromJson(json);

  Map<String, dynamic> toJson() => _$RetainerEndRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

