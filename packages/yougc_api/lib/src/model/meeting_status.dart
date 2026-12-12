//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum MeetingStatus {
      @JsonValue(r'SCHEDULED')
      SCHEDULED(r'SCHEDULED'),
      @JsonValue(r'CANCELLED')
      CANCELLED(r'CANCELLED'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const MeetingStatus(this.value);

  final String value;

  @override
  String toString() => value;
}
