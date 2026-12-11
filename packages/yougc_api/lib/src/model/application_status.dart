//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum ApplicationStatus {
      @JsonValue(r'SUBMITTED')
      SUBMITTED(r'SUBMITTED'),
      @JsonValue(r'SHORTLISTED')
      SHORTLISTED(r'SHORTLISTED'),
      @JsonValue(r'ACCEPTED')
      ACCEPTED(r'ACCEPTED'),
      @JsonValue(r'REJECTED')
      REJECTED(r'REJECTED'),
      @JsonValue(r'WITHDRAWN')
      WITHDRAWN(r'WITHDRAWN'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const ApplicationStatus(this.value);

  final String value;

  @override
  String toString() => value;
}
