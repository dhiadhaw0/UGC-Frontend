//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum OnboardingStep {
      @JsonValue(r'PROFILE')
      PROFILE(r'PROFILE'),
      @JsonValue(r'PORTFOLIO')
      PORTFOLIO(r'PORTFOLIO'),
      @JsonValue(r'RATES')
      RATES(r'RATES'),
      @JsonValue(r'PAYOUT')
      PAYOUT(r'PAYOUT'),
      @JsonValue(r'VERIFIED')
      VERIFIED(r'VERIFIED'),
      @JsonValue(r'FIRST_PROJECT')
      FIRST_PROJECT(r'FIRST_PROJECT'),
      @JsonValue(r'FIRST_PAYMENT')
      FIRST_PAYMENT(r'FIRST_PAYMENT'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const OnboardingStep(this.value);

  final String value;

  @override
  String toString() => value;
}
