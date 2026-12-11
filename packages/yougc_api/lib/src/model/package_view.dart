//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/gig_package_tier.dart';
import 'package:json_annotation/json_annotation.dart';

part 'package_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PackageView {
  /// Returns a new [PackageView] instance.
  PackageView({

     this.id,

     this.tier,

     this.name,

     this.description,

     this.price,

     this.currency,

     this.deliveryDays,

     this.revisions,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'tier',
    required: false,
    includeIfNull: false,
  unknownEnumValue: GigPackageTier.unknownDefaultOpenApi,
  )


  final GigPackageTier? tier;



  @JsonKey(
    
    name: r'name',
    required: false,
    includeIfNull: false,
  )


  final String? name;



  @JsonKey(
    
    name: r'description',
    required: false,
    includeIfNull: false,
  )


  final String? description;



  @JsonKey(
    
    name: r'price',
    required: false,
    includeIfNull: false,
  )


  final num? price;



  @JsonKey(
    
    name: r'currency',
    required: false,
    includeIfNull: false,
  )


  final String? currency;



  @JsonKey(
    
    name: r'deliveryDays',
    required: false,
    includeIfNull: false,
  )


  final int? deliveryDays;



  @JsonKey(
    
    name: r'revisions',
    required: false,
    includeIfNull: false,
  )


  final int? revisions;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PackageView &&
      other.id == id &&
      other.tier == tier &&
      other.name == name &&
      other.description == description &&
      other.price == price &&
      other.currency == currency &&
      other.deliveryDays == deliveryDays &&
      other.revisions == revisions;

    @override
    int get hashCode =>
        id.hashCode +
        tier.hashCode +
        name.hashCode +
        description.hashCode +
        price.hashCode +
        currency.hashCode +
        deliveryDays.hashCode +
        revisions.hashCode;

  factory PackageView.fromJson(Map<String, dynamic> json) => _$PackageViewFromJson(json);

  Map<String, dynamic> toJson() => _$PackageViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

