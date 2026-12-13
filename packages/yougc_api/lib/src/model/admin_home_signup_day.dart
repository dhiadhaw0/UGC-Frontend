//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'admin_home_signup_day.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminHomeSignupDay {
  /// Returns a new [AdminHomeSignupDay] instance.
  AdminHomeSignupDay({

     this.date,

     this.brands,

     this.creators,
  });

  @JsonKey(
    
    name: r'date',
    required: false,
    includeIfNull: false,
  )


  final DateTime? date;



  @JsonKey(
    
    name: r'brands',
    required: false,
    includeIfNull: false,
  )


  final int? brands;



  @JsonKey(
    
    name: r'creators',
    required: false,
    includeIfNull: false,
  )


  final int? creators;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminHomeSignupDay &&
      other.date == date &&
      other.brands == brands &&
      other.creators == creators;

    @override
    int get hashCode =>
        date.hashCode +
        brands.hashCode +
        creators.hashCode;

  factory AdminHomeSignupDay.fromJson(Map<String, dynamic> json) => _$AdminHomeSignupDayFromJson(json);

  Map<String, dynamic> toJson() => _$AdminHomeSignupDayToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

