//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'order_gig_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class OrderGigRequest {
  /// Returns a new [OrderGigRequest] instance.
  OrderGigRequest({

    required  this.packageId,

     this.requirements,
  });

  @JsonKey(
    
    name: r'packageId',
    required: true,
    includeIfNull: false,
  )


  final String packageId;



  @JsonKey(
    
    name: r'requirements',
    required: false,
    includeIfNull: false,
  )


  final String? requirements;





    @override
    bool operator ==(Object other) => identical(this, other) || other is OrderGigRequest &&
      other.packageId == packageId &&
      other.requirements == requirements;

    @override
    int get hashCode =>
        packageId.hashCode +
        requirements.hashCode;

  factory OrderGigRequest.fromJson(Map<String, dynamic> json) => _$OrderGigRequestFromJson(json);

  Map<String, dynamic> toJson() => _$OrderGigRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

