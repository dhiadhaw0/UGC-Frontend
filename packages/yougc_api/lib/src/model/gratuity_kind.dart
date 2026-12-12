//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum GratuityKind {
      @JsonValue(r'TIP')
      TIP(r'TIP'),
      @JsonValue(r'BONUS')
      BONUS(r'BONUS'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const GratuityKind(this.value);

  final String value;

  @override
  String toString() => value;
}
