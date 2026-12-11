//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/package_request.dart';
import 'package:yougc_api/src/model/production_category.dart';
import 'package:yougc_api/src/model/creative_role.dart';
import 'package:json_annotation/json_annotation.dart';

part 'gig_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class GigRequest {
  /// Returns a new [GigRequest] instance.
  GigRequest({

    required  this.title,

    required  this.description,

    required  this.role,

     this.category,

    required  this.packages,
  });

  @JsonKey(
    
    name: r'title',
    required: true,
    includeIfNull: false,
  )


  final String title;



  @JsonKey(
    
    name: r'description',
    required: true,
    includeIfNull: false,
  )


  final String description;



  @JsonKey(
    
    name: r'role',
    required: true,
    includeIfNull: false,
  unknownEnumValue: CreativeRole.unknownDefaultOpenApi,
  )


  final CreativeRole role;



  @JsonKey(
    
    name: r'category',
    required: false,
    includeIfNull: false,
  unknownEnumValue: ProductionCategory.unknownDefaultOpenApi,
  )


  final ProductionCategory? category;



  @JsonKey(
    
    name: r'packages',
    required: true,
    includeIfNull: false,
  )


  final List<PackageRequest> packages;





    @override
    bool operator ==(Object other) => identical(this, other) || other is GigRequest &&
      other.title == title &&
      other.description == description &&
      other.role == role &&
      other.category == category &&
      other.packages == packages;

    @override
    int get hashCode =>
        title.hashCode +
        description.hashCode +
        role.hashCode +
        category.hashCode +
        packages.hashCode;

  factory GigRequest.fromJson(Map<String, dynamic> json) => _$GigRequestFromJson(json);

  Map<String, dynamic> toJson() => _$GigRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

