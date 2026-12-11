//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum MemberInviteStatus {
      @JsonValue(r'INVITED')
      INVITED(r'INVITED'),
      @JsonValue(r'ACCEPTED')
      ACCEPTED(r'ACCEPTED'),
      @JsonValue(r'DECLINED')
      DECLINED(r'DECLINED'),
      @JsonValue(r'EXPIRED')
      EXPIRED(r'EXPIRED'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const MemberInviteStatus(this.value);

  final String value;

  @override
  String toString() => value;
}
