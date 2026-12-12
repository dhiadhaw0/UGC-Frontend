//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum RewardSource {
      @JsonValue(r'PROMO')
      PROMO(r'PROMO'),
      @JsonValue(r'REFERRAL')
      REFERRAL(r'REFERRAL'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const RewardSource(this.value);

  final String value;

  @override
  String toString() => value;
}
