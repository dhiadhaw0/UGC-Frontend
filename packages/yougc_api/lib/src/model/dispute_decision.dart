//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum DisputeDecision {
      @JsonValue(r'BRAND')
      BRAND(r'BRAND'),
      @JsonValue(r'CREATOR')
      CREATOR(r'CREATOR'),
      @JsonValue(r'SPLIT')
      SPLIT(r'SPLIT'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const DisputeDecision(this.value);

  final String value;

  @override
  String toString() => value;
}
