//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/shipping_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'shipping_update.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ShippingUpdate {
  /// Returns a new [ShippingUpdate] instance.
  ShippingUpdate({

     this.address,

     this.carrier,

     this.trackingNumber,

     this.status,
  });

  @JsonKey(
    
    name: r'address',
    required: false,
    includeIfNull: false,
  )


  final String? address;



  @JsonKey(
    
    name: r'carrier',
    required: false,
    includeIfNull: false,
  )


  final String? carrier;



  @JsonKey(
    
    name: r'trackingNumber',
    required: false,
    includeIfNull: false,
  )


  final String? trackingNumber;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: ShippingStatus.unknownDefaultOpenApi,
  )


  final ShippingStatus? status;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ShippingUpdate &&
      other.address == address &&
      other.carrier == carrier &&
      other.trackingNumber == trackingNumber &&
      other.status == status;

    @override
    int get hashCode =>
        address.hashCode +
        carrier.hashCode +
        trackingNumber.hashCode +
        status.hashCode;

  factory ShippingUpdate.fromJson(Map<String, dynamic> json) => _$ShippingUpdateFromJson(json);

  Map<String, dynamic> toJson() => _$ShippingUpdateToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

