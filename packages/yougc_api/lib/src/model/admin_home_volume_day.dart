//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'admin_home_volume_day.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminHomeVolumeDay {
  /// Returns a new [AdminHomeVolumeDay] instance.
  AdminHomeVolumeDay({

     this.date,

     this.amount,

     this.count,
  });

  @JsonKey(
    
    name: r'date',
    required: false,
    includeIfNull: false,
  )


  final DateTime? date;



  @JsonKey(
    
    name: r'amount',
    required: false,
    includeIfNull: false,
  )


  final num? amount;



  @JsonKey(
    
    name: r'count',
    required: false,
    includeIfNull: false,
  )


  final int? count;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminHomeVolumeDay &&
      other.date == date &&
      other.amount == amount &&
      other.count == count;

    @override
    int get hashCode =>
        date.hashCode +
        amount.hashCode +
        count.hashCode;

  factory AdminHomeVolumeDay.fromJson(Map<String, dynamic> json) => _$AdminHomeVolumeDayFromJson(json);

  Map<String, dynamic> toJson() => _$AdminHomeVolumeDayToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

