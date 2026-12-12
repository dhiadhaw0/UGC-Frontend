//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum Sector {
      @JsonValue(r'FASHION')
      FASHION(r'FASHION'),
      @JsonValue(r'BEAUTY')
      BEAUTY(r'BEAUTY'),
      @JsonValue(r'FOOD')
      FOOD(r'FOOD'),
      @JsonValue(r'TECH')
      TECH(r'TECH'),
      @JsonValue(r'TRAVEL')
      TRAVEL(r'TRAVEL'),
      @JsonValue(r'SPORT')
      SPORT(r'SPORT'),
      @JsonValue(r'HEALTH')
      HEALTH(r'HEALTH'),
      @JsonValue(r'HOME')
      HOME(r'HOME'),
      @JsonValue(r'AUTOMOTIVE')
      AUTOMOTIVE(r'AUTOMOTIVE'),
      @JsonValue(r'FINANCE')
      FINANCE(r'FINANCE'),
      @JsonValue(r'EDUCATION')
      EDUCATION(r'EDUCATION'),
      @JsonValue(r'ENTERTAINMENT')
      ENTERTAINMENT(r'ENTERTAINMENT'),
      @JsonValue(r'REAL_ESTATE')
      REAL_ESTATE(r'REAL_ESTATE'),
      @JsonValue(r'NONPROFIT')
      NONPROFIT(r'NONPROFIT'),
      @JsonValue(r'OTHER')
      OTHER(r'OTHER'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const Sector(this.value);

  final String value;

  @override
  String toString() => value;
}
