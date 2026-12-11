//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/booking_mode.dart';
import 'package:yougc_api/src/model/production_category.dart';
import 'package:yougc_api/src/model/production_complexity.dart';
import 'package:yougc_api/src/model/default_role_view.dart';
import 'package:json_annotation/json_annotation.dart';

part 'production_type_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ProductionTypeView {
  /// Returns a new [ProductionTypeView] instance.
  ProductionTypeView({

     this.id,

     this.name,

     this.category,

     this.complexity,

     this.description,

     this.campaign,

     this.active,

     this.bookingModes,

     this.defaultRoles,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'name',
    required: false,
    includeIfNull: false,
  )


  final String? name;



  @JsonKey(
    
    name: r'category',
    required: false,
    includeIfNull: false,
  unknownEnumValue: ProductionCategory.unknownDefaultOpenApi,
  )


  final ProductionCategory? category;



  @JsonKey(
    
    name: r'complexity',
    required: false,
    includeIfNull: false,
  unknownEnumValue: ProductionComplexity.unknownDefaultOpenApi,
  )


  final ProductionComplexity? complexity;



  @JsonKey(
    
    name: r'description',
    required: false,
    includeIfNull: false,
  )


  final String? description;



  @JsonKey(
    
    name: r'campaign',
    required: false,
    includeIfNull: false,
  )


  final bool? campaign;



  @JsonKey(
    
    name: r'active',
    required: false,
    includeIfNull: false,
  )


  final bool? active;



  @JsonKey(
    
    name: r'bookingModes',
    required: false,
    includeIfNull: false,
  )


  final List<BookingMode>? bookingModes;



  @JsonKey(
    
    name: r'defaultRoles',
    required: false,
    includeIfNull: false,
  )


  final List<DefaultRoleView>? defaultRoles;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ProductionTypeView &&
      other.id == id &&
      other.name == name &&
      other.category == category &&
      other.complexity == complexity &&
      other.description == description &&
      other.campaign == campaign &&
      other.active == active &&
      other.bookingModes == bookingModes &&
      other.defaultRoles == defaultRoles;

    @override
    int get hashCode =>
        id.hashCode +
        name.hashCode +
        category.hashCode +
        complexity.hashCode +
        description.hashCode +
        campaign.hashCode +
        active.hashCode +
        bookingModes.hashCode +
        defaultRoles.hashCode;

  factory ProductionTypeView.fromJson(Map<String, dynamic> json) => _$ProductionTypeViewFromJson(json);

  Map<String, dynamic> toJson() => _$ProductionTypeViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

