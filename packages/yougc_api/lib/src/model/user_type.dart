//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum UserType {
      @JsonValue(r'BRAND')
      BRAND(r'BRAND'),
      @JsonValue(r'CREATOR')
      CREATOR(r'CREATOR'),
      @JsonValue(r'ADMIN')
      ADMIN(r'ADMIN'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const UserType(this.value);

  final String value;

  @override
  String toString() => value;
}
