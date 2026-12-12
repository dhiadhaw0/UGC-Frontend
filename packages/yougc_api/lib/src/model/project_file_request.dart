//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'project_file_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ProjectFileRequest {
  /// Returns a new [ProjectFileRequest] instance.
  ProjectFileRequest({

    required  this.name,

    required  this.storageKey,

     this.note,
  });

  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: false,
  )


  final String name;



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
    bool operator ==(Object other) => identical(this, other) || other is ProjectFileRequest &&
      other.name == name &&
      other.storageKey == storageKey &&
      other.note == note;

    @override
    int get hashCode =>
        name.hashCode +
        storageKey.hashCode +
        note.hashCode;

  factory ProjectFileRequest.fromJson(Map<String, dynamic> json) => _$ProjectFileRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ProjectFileRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

