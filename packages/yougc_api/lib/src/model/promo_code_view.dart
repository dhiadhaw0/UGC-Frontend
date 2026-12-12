//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'promo_code_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PromoCodeView {
  /// Returns a new [PromoCodeView] instance.
  PromoCodeView({

     this.id,

     this.code,

     this.name,

     this.commissionPercent,

     this.durationDays,

     this.validFrom,

     this.validUntil,

     this.maxRedemptions,

     this.redemptions,

     this.active,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'code',
    required: false,
    includeIfNull: false,
  )


  final String? code;



  @JsonKey(
    
    name: r'name',
    required: false,
    includeIfNull: false,
  )


  final String? name;



  @JsonKey(
    
    name: r'commissionPercent',
    required: false,
    includeIfNull: false,
  )


  final num? commissionPercent;



  @JsonKey(
    
    name: r'durationDays',
    required: false,
    includeIfNull: false,
  )


  final int? durationDays;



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



  @JsonKey(
    
    name: r'maxRedemptions',
    required: false,
    includeIfNull: false,
  )


  final int? maxRedemptions;



  @JsonKey(
    
    name: r'redemptions',
    required: false,
    includeIfNull: false,
  )


  final int? redemptions;



  @JsonKey(
    
    name: r'active',
    required: false,
    includeIfNull: false,
  )


  final bool? active;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PromoCodeView &&
      other.id == id &&
      other.code == code &&
      other.name == name &&
      other.commissionPercent == commissionPercent &&
      other.durationDays == durationDays &&
      other.validFrom == validFrom &&
      other.validUntil == validUntil &&
      other.maxRedemptions == maxRedemptions &&
      other.redemptions == redemptions &&
      other.active == active;

    @override
    int get hashCode =>
        id.hashCode +
        code.hashCode +
        name.hashCode +
        commissionPercent.hashCode +
        durationDays.hashCode +
        validFrom.hashCode +
        validUntil.hashCode +
        maxRedemptions.hashCode +
        redemptions.hashCode +
        active.hashCode;

  factory PromoCodeView.fromJson(Map<String, dynamic> json) => _$PromoCodeViewFromJson(json);

  Map<String, dynamic> toJson() => _$PromoCodeViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

