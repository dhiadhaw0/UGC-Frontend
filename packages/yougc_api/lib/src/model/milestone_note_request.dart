//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'milestone_note_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MilestoneNoteRequest {
  /// Returns a new [MilestoneNoteRequest] instance.
  MilestoneNoteRequest({

     this.message,
  });

  @JsonKey(
    
    name: r'message',
    required: false,
    includeIfNull: false,
  )


  final String? message;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MilestoneNoteRequest &&
      other.message == message;

    @override
    int get hashCode =>
        message.hashCode;

  factory MilestoneNoteRequest.fromJson(Map<String, dynamic> json) => _$MilestoneNoteRequestFromJson(json);

  Map<String, dynamic> toJson() => _$MilestoneNoteRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

