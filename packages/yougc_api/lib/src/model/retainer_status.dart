//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum RetainerStatus {
      @JsonValue(r'PROPOSED')
      PROPOSED(r'PROPOSED'),
      @JsonValue(r'ACTIVE')
      ACTIVE(r'ACTIVE'),
      @JsonValue(r'DECLINED')
      DECLINED(r'DECLINED'),
      @JsonValue(r'ENDED')
      ENDED(r'ENDED'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const RetainerStatus(this.value);

  final String value;

  @override
  String toString() => value;
}
