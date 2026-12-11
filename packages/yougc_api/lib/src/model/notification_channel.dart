//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum NotificationChannel {
      @JsonValue(r'PUSH')
      PUSH(r'PUSH'),
      @JsonValue(r'EMAIL')
      EMAIL(r'EMAIL'),
      @JsonValue(r'IN_APP')
      IN_APP(r'IN_APP'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const NotificationChannel(this.value);

  final String value;

  @override
  String toString() => value;
}
