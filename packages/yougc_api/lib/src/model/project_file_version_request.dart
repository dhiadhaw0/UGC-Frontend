//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'project_file_version_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ProjectFileVersionRequest {
  /// Returns a new [ProjectFileVersionRequest] instance.
  ProjectFileVersionRequest({

    required  this.storageKey,

     this.note,
  });

  @JsonKey(
    
    name: r'storageKey',
    required: true,
    includeIfNull: false,
  )


  final String storageKey;



  @JsonKey(
    
    name: r'note',
    required: false,
    includeIfNull: false,
  )


  final String? note;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ProjectFileVersionRequest &&
      other.storageKey == storageKey &&
      other.note == note;

    @override
    int get hashCode =>
        storageKey.hashCode +
        note.hashCode;

  factory ProjectFileVersionRequest.fromJson(Map<String, dynamic> json) => _$ProjectFileVersionRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ProjectFileVersionRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

