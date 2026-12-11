//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/booking_source.dart';
import 'package:yougc_api/src/model/booking_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'booking_summary_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BookingSummaryView {
  /// Returns a new [BookingSummaryView] instance.
  BookingSummaryView({

     this.id,

     this.briefId,

     this.status,

     this.totalCost,

     this.currency,

     this.shootDate,

     this.shootLocation,

     this.memberCount,

     this.createdAt,

     this.title,

     this.sourceType,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'briefId',
    required: false,
    includeIfNull: false,
  )


  final String? briefId;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: BookingStatus.unknownDefaultOpenApi,
  )


  final BookingStatus? status;



  @JsonKey(
    
    name: r'totalCost',
    required: false,
    includeIfNull: false,
  )


  final num? totalCost;



  @JsonKey(
    
    name: r'currency',
    required: false,
    includeIfNull: false,
  )


  final String? currency;



  @JsonKey(
    
    name: r'shootDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? shootDate;



  @JsonKey(
    
    name: r'shootLocation',
    required: false,
    includeIfNull: false,
  )


  final String? shootLocation;



  @JsonKey(
    
    name: r'memberCount',
    required: false,
    includeIfNull: false,
  )


  final int? memberCount;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;



  @JsonKey(
    
    name: r'title',
    required: false,
    includeIfNull: false,
  )


  final String? title;



  @JsonKey(
    
    name: r'sourceType',
    required: false,
    includeIfNull: false,
  unknownEnumValue: BookingSource.unknownDefaultOpenApi,
  )


  final BookingSource? sourceType;





    @override
    bool operator ==(Object other) => identical(this, other) || other is BookingSummaryView &&
      other.id == id &&
      other.briefId == briefId &&
      other.status == status &&
      other.totalCost == totalCost &&
      other.currency == currency &&
      other.shootDate == shootDate &&
      other.shootLocation == shootLocation &&
      other.memberCount == memberCount &&
      other.createdAt == createdAt &&
      other.title == title &&
      other.sourceType == sourceType;

    @override
    int get hashCode =>
        id.hashCode +
        briefId.hashCode +
        status.hashCode +
        totalCost.hashCode +
        currency.hashCode +
        shootDate.hashCode +
        shootLocation.hashCode +
        memberCount.hashCode +
        createdAt.hashCode +
        title.hashCode +
        sourceType.hashCode;

  factory BookingSummaryView.fromJson(Map<String, dynamic> json) => _$BookingSummaryViewFromJson(json);

  Map<String, dynamic> toJson() => _$BookingSummaryViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

