//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/campaign_performance_row.dart';
import 'package:yougc_api/src/model/performance_money.dart';
import 'package:yougc_api/src/model/performance_month.dart';
import 'package:yougc_api/src/model/performance_rating.dart';
import 'package:yougc_api/src/model/booking_counts.dart';
import 'package:json_annotation/json_annotation.dart';

part 'brand_performance_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BrandPerformanceView {
  /// Returns a new [BrandPerformanceView] instance.
  BrandPerformanceView({

     this.bookings,

     this.ugcCampaigns,

     this.spend,

     this.rating,

     this.monthly,

     this.campaigns,

     this.averageRoi,
  });

  @JsonKey(
    
    name: r'bookings',
    required: false,
    includeIfNull: false,
  )


  final BookingCounts? bookings;



  @JsonKey(
    
    name: r'ugcCampaigns',
    required: false,
    includeIfNull: false,
  )


  final int? ugcCampaigns;



  @JsonKey(
    
    name: r'spend',
    required: false,
    includeIfNull: false,
  )


  final List<PerformanceMoney>? spend;



  @JsonKey(
    
    name: r'rating',
    required: false,
    includeIfNull: false,
  )


  final PerformanceRating? rating;



  @JsonKey(
    
    name: r'monthly',
    required: false,
    includeIfNull: false,
  )


  final List<PerformanceMonth>? monthly;



  @JsonKey(
    
    name: r'campaigns',
    required: false,
    includeIfNull: false,
  )


  final List<CampaignPerformanceRow>? campaigns;



  @JsonKey(
    
    name: r'averageRoi',
    required: false,
    includeIfNull: false,
  )


  final num? averageRoi;





    @override
    bool operator ==(Object other) => identical(this, other) || other is BrandPerformanceView &&
      other.bookings == bookings &&
      other.ugcCampaigns == ugcCampaigns &&
      other.spend == spend &&
      other.rating == rating &&
      other.monthly == monthly &&
      other.campaigns == campaigns &&
      other.averageRoi == averageRoi;

    @override
    int get hashCode =>
        bookings.hashCode +
        ugcCampaigns.hashCode +
        spend.hashCode +
        rating.hashCode +
        monthly.hashCode +
        campaigns.hashCode +
        averageRoi.hashCode;

  factory BrandPerformanceView.fromJson(Map<String, dynamic> json) => _$BrandPerformanceViewFromJson(json);

  Map<String, dynamic> toJson() => _$BrandPerformanceViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

