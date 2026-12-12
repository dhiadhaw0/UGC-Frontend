//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'promo_code_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PromoCodeRequest {
  /// Returns a new [PromoCodeRequest] instance.
  PromoCodeRequest({

    required  this.code,

    required  this.name,

    required  this.commissionPercent,

    required  this.durationDays,

     this.validFrom,

     this.validUntil,

     this.maxRedemptions,

     this.active,
  });

  @JsonKey(
    
    name: r'code',
    required: true,
    includeIfNull: false,
  )


  final String code;



  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: false,
  )


  final String name;



          // minimum: 0
          // maximum: 100
  @JsonKey(
    
    name: r'commissionPercent',
    required: true,
    includeIfNull: false,
  )


  final num commissionPercent;



          // minimum: 1
          // maximum: 365
  @JsonKey(
    
    name: r'durationDays',
    required: true,
    includeIfNull: false,
  )


  final int durationDays;



  @JsonKey(
    
    name: r'validFrom',
    required: false,
    includeIfNull: false,
  )


  final DateTime? validFrom;



  @JsonKey(
    
    name: r'validUntil',
    required: false,
    includeIfNull: false,
  )


  final DateTime? validUntil;



          // minimum: 1
  @JsonKey(
    
    name: r'maxRedemptions',
    required: false,
    includeIfNull: false,
  )


  final int? maxRedemptions;



  @JsonKey(
    
    name: r'active',
    required: false,
    includeIfNull: false,
  )


  final bool? active;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PromoCodeRequest &&
      other.code == code &&
      other.name == name &&
      other.commissionPercent == commissionPercent &&
      other.durationDays == durationDays &&
      other.validFrom == validFrom &&
      other.validUntil == validUntil &&
      other.maxRedemptions == maxRedemptions &&
      other.active == active;

    @override
    int get hashCode =>
        code.hashCode +
        name.hashCode +
        commissionPercent.hashCode +
        durationDays.hashCode +
        validFrom.hashCode +
        validUntil.hashCode +
        maxRedemptions.hashCode +
        active.hashCode;

  factory PromoCodeRequest.fromJson(Map<String, dynamic> json) => _$PromoCodeRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PromoCodeRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

