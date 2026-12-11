//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum QuoteStatus {
      @JsonValue(r'REQUESTED')
      REQUESTED(r'REQUESTED'),
      @JsonValue(r'OFFERED')
      OFFERED(r'OFFERED'),
      @JsonValue(r'ACCEPTED')
      ACCEPTED(r'ACCEPTED'),
      @JsonValue(r'DECLINED')
      DECLINED(r'DECLINED'),
      @JsonValue(r'WITHDRAWN')
      WITHDRAWN(r'WITHDRAWN'),
      @JsonValue(r'EXPIRED')
      EXPIRED(r'EXPIRED'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const QuoteStatus(this.value);

  final String value;

  @override
  String toString() => value;
}
