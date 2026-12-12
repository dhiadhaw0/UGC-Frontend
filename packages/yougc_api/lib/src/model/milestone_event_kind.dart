//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum MilestoneEventKind {
      @JsonValue(r'SUBMITTED')
      SUBMITTED(r'SUBMITTED'),
      @JsonValue(r'APPROVED')
      APPROVED(r'APPROVED'),
      @JsonValue(r'CHANGES_REQUESTED')
      CHANGES_REQUESTED(r'CHANGES_REQUESTED'),
      @JsonValue(r'COMMENT')
      COMMENT(r'COMMENT'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const MilestoneEventKind(this.value);

  final String value;

  @override
  String toString() => value;
}
