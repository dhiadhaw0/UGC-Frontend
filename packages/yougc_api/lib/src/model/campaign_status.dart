//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum CampaignStatus {
      @JsonValue(r'SETUP')
      SETUP(r'SETUP'),
      @JsonValue(r'MATCHING')
      MATCHING(r'MATCHING'),
      @JsonValue(r'ACTIVE')
      ACTIVE(r'ACTIVE'),
      @JsonValue(r'REVIEWING')
      REVIEWING(r'REVIEWING'),
      @JsonValue(r'COMPLETED')
      COMPLETED(r'COMPLETED'),
      @JsonValue(r'CANCELLED')
      CANCELLED(r'CANCELLED'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const CampaignStatus(this.value);

  final String value;

  @override
  String toString() => value;
}
