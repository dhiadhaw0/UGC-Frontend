//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum ProjectTaskStatus {
      @JsonValue(r'TODO')
      TODO(r'TODO'),
      @JsonValue(r'DOING')
      DOING(r'DOING'),
      @JsonValue(r'DONE')
      DONE(r'DONE'),
      @JsonValue(r'unknown_default_open_api')
      unknownDefaultOpenApi(r'unknown_default_open_api');

  const ProjectTaskStatus(this.value);

  final String value;

  @override
  String toString() => value;
}
