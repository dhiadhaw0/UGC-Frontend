//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'cancel_booking_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CancelBookingRequest {
  /// Returns a new [CancelBookingRequest] instance.
  CancelBookingRequest({

     this.reason,
  });

  @JsonKey(
    
    name: r'reason',
    required: false,
    includeIfNull: false,
  )


  final String? reason;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CancelBookingRequest &&
      other.reason == reason;

    @override
    int get hashCode =>
        reason.hashCode;

  factory CancelBookingRequest.fromJson(Map<String, dynamic> json) => _$CancelBookingRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CancelBookingRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

