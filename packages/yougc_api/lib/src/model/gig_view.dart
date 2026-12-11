//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/production_category.dart';
import 'package:yougc_api/src/model/gig_status.dart';
import 'package:yougc_api/src/model/creative_role.dart';
import 'package:yougc_api/src/model/marketplace_creator_view.dart';
import 'package:yougc_api/src/model/package_view.dart';
import 'package:json_annotation/json_annotation.dart';

part 'gig_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class GigView {
  /// Returns a new [GigView] instance.
  GigView({

     this.id,

     this.creator,

     this.title,

     this.description,

     this.role,

     this.category,

     this.status,

     this.packages,

     this.fromPrice,

     this.currency,

     this.ordersCount,

     this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'creator',
    required: false,
    includeIfNull: false,
  )


  final MarketplaceCreatorView? creator;



  @JsonKey(
    
    name: r'title',
    required: false,
    includeIfNull: false,
  )


  final String? title;



  @JsonKey(
    
    name: r'description',
    required: false,
    includeIfNull: false,
  )


  final String? description;



  @JsonKey(
    
    name: r'role',
    required: false,
    includeIfNull: false,
  unknownEnumValue: CreativeRole.unknownDefaultOpenApi,
  )


  final CreativeRole? role;



  @JsonKey(
    
    name: r'category',
    required: false,
    includeIfNull: false,
  unknownEnumValue: ProductionCategory.unknownDefaultOpenApi,
  )


  final ProductionCategory? category;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: GigStatus.unknownDefaultOpenApi,
  )


  final GigStatus? status;



  @JsonKey(
    
    name: r'packages',
    required: false,
    includeIfNull: false,
  )


  final List<PackageView>? packages;



  @JsonKey(
    
    name: r'fromPrice',
    required: false,
    includeIfNull: false,
  )


  final num? fromPrice;



  @JsonKey(
    
    name: r'currency',
    required: false,
    includeIfNull: false,
  )


  final String? currency;



  @JsonKey(
    
    name: r'ordersCount',
    required: false,
    includeIfNull: false,
  )


  final int? ordersCount;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is GigView &&
      other.id == id &&
      other.creator == creator &&
      other.title == title &&
      other.description == description &&
      other.role == role &&
      other.category == category &&
      other.status == status &&
      other.packages == packages &&
      other.fromPrice == fromPrice &&
      other.currency == currency &&
      other.ordersCount == ordersCount &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        creator.hashCode +
        title.hashCode +
        description.hashCode +
        role.hashCode +
        category.hashCode +
        status.hashCode +
        packages.hashCode +
        fromPrice.hashCode +
        currency.hashCode +
        ordersCount.hashCode +
        createdAt.hashCode;

  factory GigView.fromJson(Map<String, dynamic> json) => _$GigViewFromJson(json);

  Map<String, dynamic> toJson() => _$GigViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

