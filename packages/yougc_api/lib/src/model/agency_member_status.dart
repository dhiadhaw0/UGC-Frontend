//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum AgencyMemberStatus {
      @JsonValue(r'INVITED')
      INVITED(r'INVITED'),
      @JsonValue(r'ACTIVE')
      ACTIVE(r'ACTIVE'),
      @JsonValue(r'DECLINED')
      DECLINED(r'DECLINED'),
      @JsonValue(r'LEFT')
      LEFT(r'LEFT'),
      @JsonValue(r'REMOVED')
      REMOVED(r'REMOVED'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const AgencyMemberStatus(this.value);

  final String value;

  @override
  String toString() => value;
}
