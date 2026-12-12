//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum CalendarItemKind {
      @JsonValue(r'MEETING')
      MEETING(r'MEETING'),
      @JsonValue(r'MILESTONE')
      MILESTONE(r'MILESTONE'),
      @JsonValue(r'TASK')
      TASK(r'TASK'),
      @JsonValue(r'SHOOT')
      SHOOT(r'SHOOT'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const CalendarItemKind(this.value);

  final String value;

  @override
  String toString() => value;
}
