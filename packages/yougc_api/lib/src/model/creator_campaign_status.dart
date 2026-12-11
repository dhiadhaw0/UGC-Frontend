//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum CreatorCampaignStatus {
      @JsonValue(r'PENDING')
      PENDING(r'PENDING'),
      @JsonValue(r'ACCEPTED')
      ACCEPTED(r'ACCEPTED'),
      @JsonValue(r'DECLINED')
      DECLINED(r'DECLINED'),
      @JsonValue(r'REPLACED')
      REPLACED(r'REPLACED'),
      @JsonValue(r'DELIVERED')
      DELIVERED(r'DELIVERED'),
      @JsonValue(r'PAID')
      PAID(r'PAID'),
      @JsonValue(r'REMOVED')
      REMOVED(r'REMOVED'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const CreatorCampaignStatus(this.value);

  final String value;

  @override
  String toString() => value;
}
