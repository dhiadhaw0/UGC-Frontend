//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum ProposalSource {
      @JsonValue(r'RULES')
      RULES(r'RULES'),
      @JsonValue(r'AI')
      AI(r'AI'),
      @JsonValue(r'ADMIN')
      ADMIN(r'ADMIN'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const ProposalSource(this.value);

  final String value;

  @override
  String toString() => value;
}
