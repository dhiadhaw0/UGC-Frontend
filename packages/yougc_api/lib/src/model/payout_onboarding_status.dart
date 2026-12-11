//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum PayoutOnboardingStatus {
      @JsonValue(r'NOT_STARTED')
      NOT_STARTED(r'NOT_STARTED'),
      @JsonValue(r'PENDING')
      PENDING(r'PENDING'),
      @JsonValue(r'COMPLETE')
      COMPLETE(r'COMPLETE'),
      @JsonValue(r'RESTRICTED')
      RESTRICTED(r'RESTRICTED'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const PayoutOnboardingStatus(this.value);

  final String value;

  @override
  String toString() => value;
}
