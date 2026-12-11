//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/production_category.dart';
import 'package:yougc_api/src/model/creative_role.dart';
import 'package:json_annotation/json_annotation.dart';

part 'job_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class JobRequest {
  /// Returns a new [JobRequest] instance.
  JobRequest({

    required  this.title,

    required  this.description,

     this.requiredRole,

     this.category,

     this.budgetMin,

     this.budgetMax,

     this.location,

     this.remote,

     this.applyUntil,

     this.dueDate,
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
    
    name: r'requiredRole',
    required: false,
    includeIfNull: false,
  unknownEnumValue: CreativeRole.unknownDefaultOpenApi,
  )


  final CreativeRole? requiredRole;



  @JsonKey(
    
    name: r'category',
    required: false,
    includeIfNull: false,
  unknownEnumValue: ProductionCategory.unknownDefaultOpenApi,
  )


  final ProductionCategory? category;



          // minimum: 0.01
          // maximum: 9999999.99
  @JsonKey(
    
    name: r'budgetMin',
    required: false,
    includeIfNull: false,
  )


  final num? budgetMin;



          // minimum: 0.01
          // maximum: 9999999.99
  @JsonKey(
    
    name: r'budgetMax',
    required: false,
    includeIfNull: false,
  )


  final num? budgetMax;



  @JsonKey(
    
    name: r'location',
    required: false,
    includeIfNull: false,
  )


  final String? location;



  @JsonKey(
    
    name: r'remote',
    required: false,
    includeIfNull: false,
  )


  final bool? remote;



  @JsonKey(
    
    name: r'applyUntil',
    required: false,
    includeIfNull: false,
  )


  final DateTime? applyUntil;



  @JsonKey(
    
    name: r'dueDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? dueDate;





    @override
    bool operator ==(Object other) => identical(this, other) || other is JobRequest &&
      other.title == title &&
      other.description == description &&
      other.requiredRole == requiredRole &&
      other.category == category &&
      other.budgetMin == budgetMin &&
      other.budgetMax == budgetMax &&
      other.location == location &&
      other.remote == remote &&
      other.applyUntil == applyUntil &&
      other.dueDate == dueDate;

    @override
    int get hashCode =>
        title.hashCode +
        description.hashCode +
        requiredRole.hashCode +
        category.hashCode +
        budgetMin.hashCode +
        budgetMax.hashCode +
        location.hashCode +
        remote.hashCode +
        applyUntil.hashCode +
        dueDate.hashCode;

  factory JobRequest.fromJson(Map<String, dynamic> json) => _$JobRequestFromJson(json);

  Map<String, dynamic> toJson() => _$JobRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

