//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/gig_package_tier.dart';
import 'package:json_annotation/json_annotation.dart';

part 'package_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PackageRequest {
  /// Returns a new [PackageRequest] instance.
  PackageRequest({

    required  this.tier,

    required  this.name,

    required  this.description,

    required  this.price,

    required  this.deliveryDays,

    required  this.revisions,
  });

  @JsonKey(
    
    name: r'tier',
    required: true,
    includeIfNull: false,
  unknownEnumValue: GigPackageTier.unknownDefaultOpenApi,
  )


  final GigPackageTier tier;



  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: false,
  )


  final String name;



  @JsonKey(
    
    name: r'description',
    required: true,
    includeIfNull: false,
  )


  final String description;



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



          // minimum: 0
          // maximum: 10
  @JsonKey(
    
    name: r'revisions',
    required: true,
    includeIfNull: false,
  )


  final int revisions;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PackageRequest &&
      other.tier == tier &&
      other.name == name &&
      other.description == description &&
      other.price == price &&
      other.deliveryDays == deliveryDays &&
      other.revisions == revisions;

    @override
    int get hashCode =>
        tier.hashCode +
        name.hashCode +
        description.hashCode +
        price.hashCode +
        deliveryDays.hashCode +
        revisions.hashCode;

  factory PackageRequest.fromJson(Map<String, dynamic> json) => _$PackageRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PackageRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

