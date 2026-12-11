//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/moderation_action.dart';
import 'package:json_annotation/json_annotation.dart';

part 'resolve_report_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ResolveReportRequest {
  /// Returns a new [ResolveReportRequest] instance.
  ResolveReportRequest({

    required  this.action,

     this.note,
  });

  @JsonKey(
    
    name: r'action',
    required: true,
    includeIfNull: false,
  unknownEnumValue: ModerationAction.unknownDefaultOpenApi,
  )


  final ModerationAction action;



  @JsonKey(
    
    name: r'note',
    required: false,
    includeIfNull: false,
  )


  final String? note;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ResolveReportRequest &&
      other.action == action &&
      other.note == note;

    @override
    int get hashCode =>
        action.hashCode +
        note.hashCode;

  factory ResolveReportRequest.fromJson(Map<String, dynamic> json) => _$ResolveReportRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ResolveReportRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

