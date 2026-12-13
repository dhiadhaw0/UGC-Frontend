//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/performance_money.dart';
import 'package:yougc_api/src/model/performance_month.dart';
import 'package:yougc_api/src/model/performance_rating.dart';
import 'package:yougc_api/src/model/booking_counts.dart';
import 'package:json_annotation/json_annotation.dart';

part 'creator_performance_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CreatorPerformanceView {
  /// Returns a new [CreatorPerformanceView] instance.
  CreatorPerformanceView({

     this.bookings,

     this.ugcCampaignsDone,

     this.net,

     this.rating,

     this.monthly,

     this.ugcViews,

     this.ugcEngagementRate,
  });

  @JsonKey(
    
    name: r'bookings',
    required: false,
    includeIfNull: false,
  )


  final BookingCounts? bookings;



  @JsonKey(
    
    name: r'ugcCampaignsDone',
    required: false,
    includeIfNull: false,
  )


  final int? ugcCampaignsDone;



  @JsonKey(
    
    name: r'net',
    required: false,
    includeIfNull: false,
  )


  final List<PerformanceMoney>? net;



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
    
    name: r'ugcViews',
    required: false,
    includeIfNull: false,
  )


  final int? ugcViews;



  @JsonKey(
    
    name: r'ugcEngagementRate',
    required: false,
    includeIfNull: false,
  )


  final num? ugcEngagementRate;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CreatorPerformanceView &&
      other.bookings == bookings &&
      other.ugcCampaignsDone == ugcCampaignsDone &&
      other.net == net &&
      other.rating == rating &&
      other.monthly == monthly &&
      other.ugcViews == ugcViews &&
      other.ugcEngagementRate == ugcEngagementRate;

    @override
    int get hashCode =>
        bookings.hashCode +
        ugcCampaignsDone.hashCode +
        net.hashCode +
        rating.hashCode +
        monthly.hashCode +
        ugcViews.hashCode +
        ugcEngagementRate.hashCode;

  factory CreatorPerformanceView.fromJson(Map<String, dynamic> json) => _$CreatorPerformanceViewFromJson(json);

  Map<String, dynamic> toJson() => _$CreatorPerformanceViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

