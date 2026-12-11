//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/booking_mode.dart';
import 'package:yougc_api/src/model/budget_tier.dart';
import 'package:yougc_api/src/model/brief_status.dart';
import 'package:yougc_api/src/model/campaign_size.dart';
import 'package:json_annotation/json_annotation.dart';

part 'brief_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BriefView {
  /// Returns a new [BriefView] instance.
  BriefView({

     this.id,

     this.brandId,

     this.productionTypeId,

     this.objective,

     this.style,

     this.location,

     this.timelineStart,

     this.timelineEnd,

     this.budgetTier,

     this.budgetAmount,

     this.currency,

     this.campaignSize,

     this.bookingMode,

     this.status,

     this.createdAt,

     this.updatedAt,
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
    
    name: r'productionTypeId',
    required: false,
    includeIfNull: false,
  )


  final String? productionTypeId;



  @JsonKey(
    
    name: r'objective',
    required: false,
    includeIfNull: false,
  )


  final String? objective;



  @JsonKey(
    
    name: r'style',
    required: false,
    includeIfNull: false,
  )


  final String? style;



  @JsonKey(
    
    name: r'location',
    required: false,
    includeIfNull: false,
  )


  final String? location;



  @JsonKey(
    
    name: r'timelineStart',
    required: false,
    includeIfNull: false,
  )


  final DateTime? timelineStart;



  @JsonKey(
    
    name: r'timelineEnd',
    required: false,
    includeIfNull: false,
  )


  final DateTime? timelineEnd;



  @JsonKey(
    
    name: r'budgetTier',
    required: false,
    includeIfNull: false,
  unknownEnumValue: BudgetTier.unknownDefaultOpenApi,
  )


  final BudgetTier? budgetTier;



  @JsonKey(
    
    name: r'budgetAmount',
    required: false,
    includeIfNull: false,
  )


  final num? budgetAmount;



  @JsonKey(
    
    name: r'currency',
    required: false,
    includeIfNull: false,
  )


  final String? currency;



  @JsonKey(
    
    name: r'campaignSize',
    required: false,
    includeIfNull: false,
  unknownEnumValue: CampaignSize.unknownDefaultOpenApi,
  )


  final CampaignSize? campaignSize;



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
  unknownEnumValue: BriefStatus.unknownDefaultOpenApi,
  )


  final BriefStatus? status;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;



  @JsonKey(
    
    name: r'updatedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? updatedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is BriefView &&
      other.id == id &&
      other.brandId == brandId &&
      other.productionTypeId == productionTypeId &&
      other.objective == objective &&
      other.style == style &&
      other.location == location &&
      other.timelineStart == timelineStart &&
      other.timelineEnd == timelineEnd &&
      other.budgetTier == budgetTier &&
      other.budgetAmount == budgetAmount &&
      other.currency == currency &&
      other.campaignSize == campaignSize &&
      other.bookingMode == bookingMode &&
      other.status == status &&
      other.createdAt == createdAt &&
      other.updatedAt == updatedAt;

    @override
    int get hashCode =>
        id.hashCode +
        brandId.hashCode +
        productionTypeId.hashCode +
        objective.hashCode +
        style.hashCode +
        location.hashCode +
        timelineStart.hashCode +
        timelineEnd.hashCode +
        budgetTier.hashCode +
        budgetAmount.hashCode +
        currency.hashCode +
        campaignSize.hashCode +
        bookingMode.hashCode +
        status.hashCode +
        createdAt.hashCode +
        updatedAt.hashCode;

  factory BriefView.fromJson(Map<String, dynamic> json) => _$BriefViewFromJson(json);

  Map<String, dynamic> toJson() => _$BriefViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

