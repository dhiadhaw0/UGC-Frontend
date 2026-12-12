//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum ContentKind {
      @JsonValue(r'LEGAL')
      LEGAL(r'LEGAL'),
      @JsonValue(r'FAQ')
      FAQ(r'FAQ'),
      @JsonValue(r'ARTICLE')
      ARTICLE(r'ARTICLE'),
      @JsonValue(r'ROLE_PAGE')
      ROLE_PAGE(r'ROLE_PAGE'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const ContentKind(this.value);

  final String value;

  @override
  String toString() => value;
}
