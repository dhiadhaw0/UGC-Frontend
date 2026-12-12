//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'brand_stats_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BrandStatsView {
  /// Returns a new [BrandStatsView] instance.
  BrandStatsView({

     this.publishedJobs,

     this.filledJobs,

     this.completedBookings,

     this.paidBookings,

     this.avgPaymentHours,
  });

  @JsonKey(
    
    name: r'publishedJobs',
    required: false,
    includeIfNull: false,
  )


  final int? publishedJobs;



  @JsonKey(
    
    name: r'filledJobs',
    required: false,
    includeIfNull: false,
  )


  final int? filledJobs;



  @JsonKey(
    
    name: r'completedBookings',
    required: false,
    includeIfNull: false,
  )


  final int? completedBookings;



  @JsonKey(
    
    name: r'paidBookings',
    required: false,
    includeIfNull: false,
  )


  final int? paidBookings;



  @JsonKey(
    
    name: r'avgPaymentHours',
    required: false,
    includeIfNull: false,
  )


  final int? avgPaymentHours;





    @override
    bool operator ==(Object other) => identical(this, other) || other is BrandStatsView &&
      other.publishedJobs == publishedJobs &&
      other.filledJobs == filledJobs &&
      other.completedBookings == completedBookings &&
      other.paidBookings == paidBookings &&
      other.avgPaymentHours == avgPaymentHours;

    @override
    int get hashCode =>
        publishedJobs.hashCode +
        filledJobs.hashCode +
        completedBookings.hashCode +
        paidBookings.hashCode +
        avgPaymentHours.hashCode;

  factory BrandStatsView.fromJson(Map<String, dynamic> json) => _$BrandStatsViewFromJson(json);

  Map<String, dynamic> toJson() => _$BrandStatsViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

