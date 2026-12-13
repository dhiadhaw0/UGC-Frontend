//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'performance_rating.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PerformanceRating {
  /// Returns a new [PerformanceRating] instance.
  PerformanceRating({

     this.average,

     this.count,
  });

  @JsonKey(
    
    name: r'average',
    required: false,
    includeIfNull: false,
  )


  final num? average;



  @JsonKey(
    
    name: r'count',
    required: false,
    includeIfNull: false,
  )


  final int? count;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PerformanceRating &&
      other.average == average &&
      other.count == count;

    @override
    int get hashCode =>
        average.hashCode +
        count.hashCode;

  factory PerformanceRating.fromJson(Map<String, dynamic> json) => _$PerformanceRatingFromJson(json);

  Map<String, dynamic> toJson() => _$PerformanceRatingToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

