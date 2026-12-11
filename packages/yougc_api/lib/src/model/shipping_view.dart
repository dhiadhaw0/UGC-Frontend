//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/shipping_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'shipping_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ShippingView {
  /// Returns a new [ShippingView] instance.
  ShippingView({

     this.campaignCreatorId,

     this.status,

     this.address,

     this.carrier,

     this.trackingNumber,

     this.shippedAt,

     this.receivedAt,
  });

  @JsonKey(
    
    name: r'campaignCreatorId',
    required: false,
    includeIfNull: false,
  )


  final String? campaignCreatorId;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: ShippingStatus.unknownDefaultOpenApi,
  )


  final ShippingStatus? status;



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
    
    name: r'shippedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? shippedAt;



  @JsonKey(
    
    name: r'receivedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? receivedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ShippingView &&
      other.campaignCreatorId == campaignCreatorId &&
      other.status == status &&
      other.address == address &&
      other.carrier == carrier &&
      other.trackingNumber == trackingNumber &&
      other.shippedAt == shippedAt &&
      other.receivedAt == receivedAt;

    @override
    int get hashCode =>
        campaignCreatorId.hashCode +
        status.hashCode +
        address.hashCode +
        carrier.hashCode +
        trackingNumber.hashCode +
        shippedAt.hashCode +
        receivedAt.hashCode;

  factory ShippingView.fromJson(Map<String, dynamic> json) => _$ShippingViewFromJson(json);

  Map<String, dynamic> toJson() => _$ShippingViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

