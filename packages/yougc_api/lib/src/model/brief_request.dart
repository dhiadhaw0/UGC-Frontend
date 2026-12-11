//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/booking_mode.dart';
import 'package:yougc_api/src/model/budget_tier.dart';
import 'package:yougc_api/src/model/campaign_size.dart';
import 'package:json_annotation/json_annotation.dart';

part 'brief_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BriefRequest {
  /// Returns a new [BriefRequest] instance.
  BriefRequest({

     this.productionTypeId,

     this.objective,

     this.style,

     this.location,

     this.timelineStart,

     this.timelineEnd,

     this.budgetTier,

     this.budgetAmount,

     this.campaignSize,

     this.bookingMode,
  });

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





    @override
    bool operator ==(Object other) => identical(this, other) || other is BriefRequest &&
      other.productionTypeId == productionTypeId &&
      other.objective == objective &&
      other.style == style &&
      other.location == location &&
      other.timelineStart == timelineStart &&
      other.timelineEnd == timelineEnd &&
      other.budgetTier == budgetTier &&
      other.budgetAmount == budgetAmount &&
      other.campaignSize == campaignSize &&
      other.bookingMode == bookingMode;

    @override
    int get hashCode =>
        productionTypeId.hashCode +
        objective.hashCode +
        style.hashCode +
        location.hashCode +
        timelineStart.hashCode +
        timelineEnd.hashCode +
        budgetTier.hashCode +
        budgetAmount.hashCode +
        campaignSize.hashCode +
        bookingMode.hashCode;

  factory BriefRequest.fromJson(Map<String, dynamic> json) => _$BriefRequestFromJson(json);

  Map<String, dynamic> toJson() => _$BriefRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

