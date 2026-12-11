//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum SocialPlatform {
      @JsonValue(r'INSTAGRAM')
      INSTAGRAM(r'INSTAGRAM'),
      @JsonValue(r'TIKTOK')
      TIKTOK(r'TIKTOK'),
      @JsonValue(r'YOUTUBE')
      YOUTUBE(r'YOUTUBE'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const SocialPlatform(this.value);

  final String value;

  @override
  String toString() => value;
}
