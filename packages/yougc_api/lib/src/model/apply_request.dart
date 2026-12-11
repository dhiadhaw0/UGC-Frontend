//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'apply_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ApplyRequest {
  /// Returns a new [ApplyRequest] instance.
  ApplyRequest({

    required  this.price,

    required  this.deliveryDays,

    required  this.message,
  });

          // minimum: 0.01
          // maximum: 9999999.99
  @JsonKey(
    
    name: r'price',
    required: true,
    includeIfNull: false,
  )


  final num price;



          // minimum: 1
          // maximum: 365
  @JsonKey(
    
    name: r'deliveryDays',
    required: true,
    includeIfNull: false,
  )


  final int deliveryDays;



  @JsonKey(
    
    name: r'message',
    required: true,
    includeIfNull: false,
  )


  final String message;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ApplyRequest &&
      other.price == price &&
      other.deliveryDays == deliveryDays &&
      other.message == message;

    @override
    int get hashCode =>
        price.hashCode +
        deliveryDays.hashCode +
        message.hashCode;

  factory ApplyRequest.fromJson(Map<String, dynamic> json) => _$ApplyRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ApplyRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

