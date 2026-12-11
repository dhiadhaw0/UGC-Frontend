//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum DeliverableStatus {
      @JsonValue(r'PENDING')
      PENDING(r'PENDING'),
      @JsonValue(r'REVISION')
      REVISION(r'REVISION'),
      @JsonValue(r'APPROVED')
      APPROVED(r'APPROVED'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const DeliverableStatus(this.value);

  final String value;

  @override
  String toString() => value;
}
