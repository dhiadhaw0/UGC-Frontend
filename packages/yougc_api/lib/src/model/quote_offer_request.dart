//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'quote_offer_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class QuoteOfferRequest {
  /// Returns a new [QuoteOfferRequest] instance.
  QuoteOfferRequest({

    required  this.price,

    required  this.deliveryDays,

     this.message,

     this.validDays,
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
    required: false,
    includeIfNull: false,
  )


  final String? message;



          // minimum: 1
          // maximum: 30
  @JsonKey(
    
    name: r'validDays',
    required: false,
    includeIfNull: false,
  )


  final int? validDays;





    @override
    bool operator ==(Object other) => identical(this, other) || other is QuoteOfferRequest &&
      other.price == price &&
      other.deliveryDays == deliveryDays &&
      other.message == message &&
      other.validDays == validDays;

    @override
    int get hashCode =>
        price.hashCode +
        deliveryDays.hashCode +
        message.hashCode +
        validDays.hashCode;

  factory QuoteOfferRequest.fromJson(Map<String, dynamic> json) => _$QuoteOfferRequestFromJson(json);

  Map<String, dynamic> toJson() => _$QuoteOfferRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

