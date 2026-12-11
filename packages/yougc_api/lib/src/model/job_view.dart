//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/job_status.dart';
import 'package:yougc_api/src/model/production_category.dart';
import 'package:yougc_api/src/model/application_view.dart';
import 'package:yougc_api/src/model/creative_role.dart';
import 'package:json_annotation/json_annotation.dart';

part 'job_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class JobView {
  /// Returns a new [JobView] instance.
  JobView({

     this.id,

     this.brandId,

     this.brandName,

     this.title,

     this.description,

     this.requiredRole,

     this.category,

     this.budgetMin,

     this.budgetMax,

     this.currency,

     this.location,

     this.remote,

     this.applyUntil,

     this.dueDate,

     this.status,

     this.applicationCount,

     this.myApplication,

     this.bookingId,

     this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'brandId',
    required: false,
    includeIfNull: false,
  )


  final String? brandId;



  @JsonKey(
    
    name: r'brandName',
    required: false,
    includeIfNull: false,
  )


  final String? brandName;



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



  @JsonKey(
    
    name: r'budgetMin',
    required: false,
    includeIfNull: false,
  )


  final num? budgetMin;



  @JsonKey(
    
    name: r'budgetMax',
    required: false,
    includeIfNull: false,
  )


  final num? budgetMax;



  @JsonKey(
    
    name: r'currency',
    required: false,
    includeIfNull: false,
  )


  final String? currency;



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



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: JobStatus.unknownDefaultOpenApi,
  )


  final JobStatus? status;



  @JsonKey(
    
    name: r'applicationCount',
    required: false,
    includeIfNull: false,
  )


  final int? applicationCount;



  @JsonKey(
    
    name: r'myApplication',
    required: false,
    includeIfNull: false,
  )


  final ApplicationView? myApplication;



  @JsonKey(
    
    name: r'bookingId',
    required: false,
    includeIfNull: false,
  )


  final String? bookingId;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is JobView &&
      other.id == id &&
      other.brandId == brandId &&
      other.brandName == brandName &&
      other.title == title &&
      other.description == description &&
      other.requiredRole == requiredRole &&
      other.category == category &&
      other.budgetMin == budgetMin &&
      other.budgetMax == budgetMax &&
      other.currency == currency &&
      other.location == location &&
      other.remote == remote &&
      other.applyUntil == applyUntil &&
      other.dueDate == dueDate &&
      other.status == status &&
      other.applicationCount == applicationCount &&
      other.myApplication == myApplication &&
      other.bookingId == bookingId &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        brandId.hashCode +
        brandName.hashCode +
        title.hashCode +
        description.hashCode +
        requiredRole.hashCode +
        category.hashCode +
        budgetMin.hashCode +
        budgetMax.hashCode +
        currency.hashCode +
        location.hashCode +
        remote.hashCode +
        applyUntil.hashCode +
        dueDate.hashCode +
        status.hashCode +
        applicationCount.hashCode +
        myApplication.hashCode +
        bookingId.hashCode +
        createdAt.hashCode;

  factory JobView.fromJson(Map<String, dynamic> json) => _$JobViewFromJson(json);

  Map<String, dynamic> toJson() => _$JobViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

