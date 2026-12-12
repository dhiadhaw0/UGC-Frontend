//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'billing_profile_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BillingProfileRequest {
  /// Returns a new [BillingProfileRequest] instance.
  BillingProfileRequest({

    required  this.legalName,

     this.taxId,

    required  this.address,

    required  this.country,
  });

  @JsonKey(
    
    name: r'legalName',
    required: true,
    includeIfNull: false,
  )


  final String legalName;



  @JsonKey(
    
    name: r'taxId',
    required: false,
    includeIfNull: false,
  )


  final String? taxId;



  @JsonKey(
    
    name: r'address',
    required: true,
    includeIfNull: false,
  )


  final String address;



  @JsonKey(
    
    name: r'country',
    required: true,
    includeIfNull: false,
  )


  final String country;





    @override
    bool operator ==(Object other) => identical(this, other) || other is BillingProfileRequest &&
      other.legalName == legalName &&
      other.taxId == taxId &&
      other.address == address &&
      other.country == country;

    @override
    int get hashCode =>
        legalName.hashCode +
        taxId.hashCode +
        address.hashCode +
        country.hashCode;

  factory BillingProfileRequest.fromJson(Map<String, dynamic> json) => _$BillingProfileRequestFromJson(json);

  Map<String, dynamic> toJson() => _$BillingProfileRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

