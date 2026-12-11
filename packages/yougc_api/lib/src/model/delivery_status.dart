//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum DeliveryStatus {
      @JsonValue(r'PENDING')
      PENDING(r'PENDING'),
      @JsonValue(r'UPLOADED')
      UPLOADED(r'UPLOADED'),
      @JsonValue(r'UNDER_REVIEW')
      UNDER_REVIEW(r'UNDER_REVIEW'),
      @JsonValue(r'APPROVED')
      APPROVED(r'APPROVED'),
      @JsonValue(r'REVISION_REQUESTED')
      REVISION_REQUESTED(r'REVISION_REQUESTED'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const DeliveryStatus(this.value);

  final String value;

  @override
  String toString() => value;
}
