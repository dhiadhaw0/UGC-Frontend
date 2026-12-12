//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'milestone_required_note_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MilestoneRequiredNoteRequest {
  /// Returns a new [MilestoneRequiredNoteRequest] instance.
  MilestoneRequiredNoteRequest({

    required  this.message,
  });

  @JsonKey(
    
    name: r'message',
    required: true,
    includeIfNull: false,
  )


  final String message;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MilestoneRequiredNoteRequest &&
      other.message == message;

    @override
    int get hashCode =>
        message.hashCode;

  factory MilestoneRequiredNoteRequest.fromJson(Map<String, dynamic> json) => _$MilestoneRequiredNoteRequestFromJson(json);

  Map<String, dynamic> toJson() => _$MilestoneRequiredNoteRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

