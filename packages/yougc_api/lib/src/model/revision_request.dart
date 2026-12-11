//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'revision_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RevisionRequest {
  /// Returns a new [RevisionRequest] instance.
  RevisionRequest({

    required  this.comment,
  });

  @JsonKey(
    
    name: r'comment',
    required: true,
    includeIfNull: false,
  )


  final String comment;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RevisionRequest &&
      other.comment == comment;

    @override
    int get hashCode =>
        comment.hashCode;

  factory RevisionRequest.fromJson(Map<String, dynamic> json) => _$RevisionRequestFromJson(json);

  Map<String, dynamic> toJson() => _$RevisionRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

