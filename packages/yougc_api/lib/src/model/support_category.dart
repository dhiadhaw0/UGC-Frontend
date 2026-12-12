//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum SupportCategory {
      @JsonValue(r'GENERAL')
      GENERAL(r'GENERAL'),
      @JsonValue(r'PAYMENT')
      PAYMENT(r'PAYMENT'),
      @JsonValue(r'ACCOUNT')
      ACCOUNT(r'ACCOUNT'),
      @JsonValue(r'TECHNICAL')
      TECHNICAL(r'TECHNICAL'),
      @JsonValue(r'MEDIATION')
      MEDIATION(r'MEDIATION'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const SupportCategory(this.value);

  final String value;

  @override
  String toString() => value;
}
