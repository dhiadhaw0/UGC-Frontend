//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum MilestoneStatus {
      @JsonValue(r'PLANNED')
      PLANNED(r'PLANNED'),
      @JsonValue(r'IN_PROGRESS')
      IN_PROGRESS(r'IN_PROGRESS'),
      @JsonValue(r'SUBMITTED')
      SUBMITTED(r'SUBMITTED'),
      @JsonValue(r'CHANGES_REQUESTED')
      CHANGES_REQUESTED(r'CHANGES_REQUESTED'),
      @JsonValue(r'APPROVED')
      APPROVED(r'APPROVED'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const MilestoneStatus(this.value);

  final String value;

  @override
  String toString() => value;
}
