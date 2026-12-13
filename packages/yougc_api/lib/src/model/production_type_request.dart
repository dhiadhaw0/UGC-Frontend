//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/booking_mode.dart';
import 'package:yougc_api/src/model/production_category.dart';
import 'package:yougc_api/src/model/production_complexity.dart';
import 'package:yougc_api/src/model/default_role_request.dart';
import 'package:json_annotation/json_annotation.dart';

part 'production_type_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ProductionTypeRequest {
  /// Returns a new [ProductionTypeRequest] instance.
  ProductionTypeRequest({

    required  this.name,

    required  this.category,

    required  this.complexity,

     this.description,

    required  this.active,

    required  this.bookingModes,

    required  this.defaultRoles,
  });

  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: false,
  )


  final String name;



  @JsonKey(
    
    name: r'category',
    required: true,
    includeIfNull: false,
  unknownEnumValue: ProductionCategory.unknownDefaultOpenApi,
  )


  final ProductionCategory category;



  @JsonKey(
    
    name: r'complexity',
    required: true,
    includeIfNull: false,
  unknownEnumValue: ProductionComplexity.unknownDefaultOpenApi,
  )


  final ProductionComplexity complexity;



  @JsonKey(
    
    name: r'description',
    required: false,
    includeIfNull: false,
  )


  final String? description;



  @JsonKey(
    
    name: r'active',
    required: true,
    includeIfNull: false,
  )


  final bool active;



  @JsonKey(
    
    name: r'bookingModes',
    required: true,
    includeIfNull: false,
  )


  final List<BookingMode> bookingModes;



  @JsonKey(
    
    name: r'defaultRoles',
    required: true,
    includeIfNull: false,
  )


  final List<DefaultRoleRequest> defaultRoles;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ProductionTypeRequest &&
      other.name == name &&
      other.category == category &&
      other.complexity == complexity &&
      other.description == description &&
      other.active == active &&
      other.bookingModes == bookingModes &&
      other.defaultRoles == defaultRoles;

    @override
    int get hashCode =>
        name.hashCode +
        category.hashCode +
        complexity.hashCode +
        description.hashCode +
        active.hashCode +
        bookingModes.hashCode +
        defaultRoles.hashCode;

  factory ProductionTypeRequest.fromJson(Map<String, dynamic> json) => _$ProductionTypeRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ProductionTypeRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

