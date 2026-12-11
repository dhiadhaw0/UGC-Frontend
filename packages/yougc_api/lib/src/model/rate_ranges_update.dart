//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/rate_range_update.dart';
import 'package:json_annotation/json_annotation.dart';

part 'rate_ranges_update.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RateRangesUpdate {
  /// Returns a new [RateRangesUpdate] instance.
  RateRangesUpdate({

    required  this.ranges,
  });

  @JsonKey(
    
    name: r'ranges',
    required: true,
    includeIfNull: false,
  )


  final List<RateRangeUpdate> ranges;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RateRangesUpdate &&
      other.ranges == ranges;

    @override
    int get hashCode =>
        ranges.hashCode;

  factory RateRangesUpdate.fromJson(Map<String, dynamic> json) => _$RateRangesUpdateFromJson(json);

  Map<String, dynamic> toJson() => _$RateRangesUpdateToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

