//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum ReportReason {
      @JsonValue(r'SPAM')
      SPAM(r'SPAM'),
      @JsonValue(r'HARASSMENT')
      HARASSMENT(r'HARASSMENT'),
      @JsonValue(r'INAPPROPRIATE')
      INAPPROPRIATE(r'INAPPROPRIATE'),
      @JsonValue(r'ILLEGAL')
      ILLEGAL(r'ILLEGAL'),
      @JsonValue(r'OTHER')
      OTHER(r'OTHER'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const ReportReason(this.value);

  final String value;

  @override
  String toString() => value;
}
