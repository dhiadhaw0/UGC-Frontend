//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'promo_redeem_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PromoRedeemRequest {
  /// Returns a new [PromoRedeemRequest] instance.
  PromoRedeemRequest({

    required  this.code,
  });

  @JsonKey(
    
    name: r'code',
    required: true,
    includeIfNull: false,
  )


  final String code;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PromoRedeemRequest &&
      other.code == code;

    @override
    int get hashCode =>
        code.hashCode;

  factory PromoRedeemRequest.fromJson(Map<String, dynamic> json) => _$PromoRedeemRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PromoRedeemRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

