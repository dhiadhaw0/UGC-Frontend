//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum FilePurpose {
      @JsonValue(r'PORTFOLIO')
      PORTFOLIO(r'PORTFOLIO'),
      @JsonValue(r'DELIVERY')
      DELIVERY(r'DELIVERY'),
      @JsonValue(r'UGC_DELIVERABLE')
      UGC_DELIVERABLE(r'UGC_DELIVERABLE'),
      @JsonValue(r'CHAT')
      CHAT(r'CHAT'),
      @JsonValue(r'PROJECT')
      PROJECT(r'PROJECT'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const FilePurpose(this.value);

  final String value;

  @override
  String toString() => value;
}
