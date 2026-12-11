//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum BriefStatus {
      @JsonValue(r'DRAFT')
      DRAFT(r'DRAFT'),
      @JsonValue(r'SUBMITTED')
      SUBMITTED(r'SUBMITTED'),
      @JsonValue(r'MATCHED')
      MATCHED(r'MATCHED'),
      @JsonValue(r'BOOKED')
      BOOKED(r'BOOKED'),
      @JsonValue(r'CANCELLED')
      CANCELLED(r'CANCELLED'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const BriefStatus(this.value);

  final String value;

  @override
  String toString() => value;
}
