//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'billing_profile_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BillingProfileView {
  /// Returns a new [BillingProfileView] instance.
  BillingProfileView({

     this.legalName,

     this.taxId,

     this.address,

     this.country,
  });

  @JsonKey(
    
    name: r'legalName',
    required: false,
    includeIfNull: false,
  )


  final String? legalName;



  @JsonKey(
    
    name: r'taxId',
    required: false,
    includeIfNull: false,
  )


  final String? taxId;



  @JsonKey(
    
    name: r'address',
    required: false,
    includeIfNull: false,
  )


  final String? address;



  @JsonKey(
    
    name: r'country',
    required: false,
    includeIfNull: false,
  )


  final String? country;





    @override
    bool operator ==(Object other) => identical(this, other) || other is BillingProfileView &&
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

  factory BillingProfileView.fromJson(Map<String, dynamic> json) => _$BillingProfileViewFromJson(json);

  Map<String, dynamic> toJson() => _$BillingProfileViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

