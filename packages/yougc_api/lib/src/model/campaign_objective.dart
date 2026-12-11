//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum CampaignObjective {
      @JsonValue(r'AWARENESS')
      AWARENESS(r'AWARENESS'),
      @JsonValue(r'UGC_CREATION')
      UGC_CREATION(r'UGC_CREATION'),
      @JsonValue(r'CONVERSIONS')
      CONVERSIONS(r'CONVERSIONS'),
      @JsonValue(r'EVENT')
      EVENT(r'EVENT'),
      @JsonValue(r'PRODUCT_SEEDING')
      PRODUCT_SEEDING(r'PRODUCT_SEEDING'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const CampaignObjective(this.value);

  final String value;

  @override
  String toString() => value;
}
