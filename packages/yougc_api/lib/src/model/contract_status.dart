//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum ContractStatus {
      @JsonValue(r'DRAFT')
      DRAFT(r'DRAFT'),
      @JsonValue(r'PROPOSED')
      PROPOSED(r'PROPOSED'),
      @JsonValue(r'SIGNED')
      SIGNED(r'SIGNED'),
      @JsonValue(r'DECLINED')
      DECLINED(r'DECLINED'),
      @JsonValue(r'WITHDRAWN')
      WITHDRAWN(r'WITHDRAWN'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const ContractStatus(this.value);

  final String value;

  @override
  String toString() => value;
}
