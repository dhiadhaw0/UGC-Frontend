//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/admin_home_volume_day.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_home_volume_series.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminHomeVolumeSeries {
  /// Returns a new [AdminHomeVolumeSeries] instance.
  AdminHomeVolumeSeries({

     this.currency,

     this.days,
  });

  @JsonKey(
    
    name: r'currency',
    required: false,
    includeIfNull: false,
  )


  final String? currency;



  @JsonKey(
    
    name: r'days',
    required: false,
    includeIfNull: false,
  )


  final List<AdminHomeVolumeDay>? days;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminHomeVolumeSeries &&
      other.currency == currency &&
      other.days == days;

    @override
    int get hashCode =>
        currency.hashCode +
        days.hashCode;

  factory AdminHomeVolumeSeries.fromJson(Map<String, dynamic> json) => _$AdminHomeVolumeSeriesFromJson(json);

  Map<String, dynamic> toJson() => _$AdminHomeVolumeSeriesToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

