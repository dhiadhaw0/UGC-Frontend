//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/job_status.dart';
import 'package:yougc_api/src/model/marketplace_creator_view.dart';
import 'package:yougc_api/src/model/application_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'application_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ApplicationView {
  /// Returns a new [ApplicationView] instance.
  ApplicationView({

     this.id,

     this.jobId,

     this.jobTitle,

     this.jobStatus,

     this.brandName,

     this.creator,

     this.price,

     this.currency,

     this.deliveryDays,

     this.message,

     this.status,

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
    
    name: r'jobId',
    required: false,
    includeIfNull: false,
  )


  final String? jobId;



  @JsonKey(
    
    name: r'jobTitle',
    required: false,
    includeIfNull: false,
  )


  final String? jobTitle;



  @JsonKey(
    
    name: r'jobStatus',
    required: false,
    includeIfNull: false,
  unknownEnumValue: JobStatus.unknownDefaultOpenApi,
  )


  final JobStatus? jobStatus;



  @JsonKey(
    
    name: r'brandName',
    required: false,
    includeIfNull: false,
  )


  final String? brandName;



  @JsonKey(
    
    name: r'creator',
    required: false,
    includeIfNull: false,
  )


  final MarketplaceCreatorView? creator;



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
    
    name: r'message',
    required: false,
    includeIfNull: false,
  )


  final String? message;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: ApplicationStatus.unknownDefaultOpenApi,
  )


  final ApplicationStatus? status;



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
    bool operator ==(Object other) => identical(this, other) || other is ApplicationView &&
      other.id == id &&
      other.jobId == jobId &&
      other.jobTitle == jobTitle &&
      other.jobStatus == jobStatus &&
      other.brandName == brandName &&
      other.creator == creator &&
      other.price == price &&
      other.currency == currency &&
      other.deliveryDays == deliveryDays &&
      other.message == message &&
      other.status == status &&
      other.bookingId == bookingId &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        jobId.hashCode +
        jobTitle.hashCode +
        jobStatus.hashCode +
        brandName.hashCode +
        creator.hashCode +
        price.hashCode +
        currency.hashCode +
        deliveryDays.hashCode +
        message.hashCode +
        status.hashCode +
        bookingId.hashCode +
        createdAt.hashCode;

  factory ApplicationView.fromJson(Map<String, dynamic> json) => _$ApplicationViewFromJson(json);

  Map<String, dynamic> toJson() => _$ApplicationViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

