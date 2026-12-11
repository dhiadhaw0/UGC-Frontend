//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/booking_mode.dart';
import 'package:yougc_api/src/model/booking_source.dart';
import 'package:yougc_api/src/model/booking_member_view.dart';
import 'package:yougc_api/src/model/creative_role.dart';
import 'package:yougc_api/src/model/booking_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'booking_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BookingView {
  /// Returns a new [BookingView] instance.
  BookingView({

     this.id,

     this.briefId,

     this.brandId,

     this.suggestedTeamId,

     this.campaignProposalId,

     this.bookingMode,

     this.status,

     this.totalCost,

     this.currency,

     this.platformFee,

     this.shootDate,

     this.shootLocation,

     this.members,

     this.unfilledRoles,

     this.createdAt,

     this.title,

     this.deliveryDays,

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
    
    name: r'brandId',
    required: false,
    includeIfNull: false,
  )


  final String? brandId;



  @JsonKey(
    
    name: r'suggestedTeamId',
    required: false,
    includeIfNull: false,
  )


  final String? suggestedTeamId;



  @JsonKey(
    
    name: r'campaignProposalId',
    required: false,
    includeIfNull: false,
  )


  final String? campaignProposalId;



  @JsonKey(
    
    name: r'bookingMode',
    required: false,
    includeIfNull: false,
  unknownEnumValue: BookingMode.unknownDefaultOpenApi,
  )


  final BookingMode? bookingMode;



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
    
    name: r'platformFee',
    required: false,
    includeIfNull: false,
  )


  final num? platformFee;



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
    
    name: r'members',
    required: false,
    includeIfNull: false,
  )


  final List<BookingMemberView>? members;



  @JsonKey(
    
    name: r'unfilledRoles',
    required: false,
    includeIfNull: false,
  )


  final List<CreativeRole>? unfilledRoles;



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
    
    name: r'deliveryDays',
    required: false,
    includeIfNull: false,
  )


  final int? deliveryDays;



  @JsonKey(
    
    name: r'sourceType',
    required: false,
    includeIfNull: false,
  unknownEnumValue: BookingSource.unknownDefaultOpenApi,
  )


  final BookingSource? sourceType;





    @override
    bool operator ==(Object other) => identical(this, other) || other is BookingView &&
      other.id == id &&
      other.briefId == briefId &&
      other.brandId == brandId &&
      other.suggestedTeamId == suggestedTeamId &&
      other.campaignProposalId == campaignProposalId &&
      other.bookingMode == bookingMode &&
      other.status == status &&
      other.totalCost == totalCost &&
      other.currency == currency &&
      other.platformFee == platformFee &&
      other.shootDate == shootDate &&
      other.shootLocation == shootLocation &&
      other.members == members &&
      other.unfilledRoles == unfilledRoles &&
      other.createdAt == createdAt &&
      other.title == title &&
      other.deliveryDays == deliveryDays &&
      other.sourceType == sourceType;

    @override
    int get hashCode =>
        id.hashCode +
        briefId.hashCode +
        brandId.hashCode +
        suggestedTeamId.hashCode +
        campaignProposalId.hashCode +
        bookingMode.hashCode +
        status.hashCode +
        totalCost.hashCode +
        currency.hashCode +
        platformFee.hashCode +
        shootDate.hashCode +
        shootLocation.hashCode +
        members.hashCode +
        unfilledRoles.hashCode +
        createdAt.hashCode +
        title.hashCode +
        deliveryDays.hashCode +
        sourceType.hashCode;

  factory BookingView.fromJson(Map<String, dynamic> json) => _$BookingViewFromJson(json);

  Map<String, dynamic> toJson() => _$BookingViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

