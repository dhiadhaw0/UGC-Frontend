//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum AdminRole {
      @JsonValue(r'SUPER')
      SUPER(r'SUPER'),
      @JsonValue(r'SUPPORT')
      SUPPORT(r'SUPPORT'),
      @JsonValue(r'FINANCE')
      FINANCE(r'FINANCE'),
      @JsonValue(r'MODERATION')
      MODERATION(r'MODERATION'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const AdminRole(this.value);

  final String value;

  @override
  String toString() => value;
}
