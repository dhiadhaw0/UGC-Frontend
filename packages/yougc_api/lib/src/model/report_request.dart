//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/report_reason.dart';
import 'package:yougc_api/src/model/report_target_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'report_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ReportRequest {
  /// Returns a new [ReportRequest] instance.
  ReportRequest({

    required  this.targetType,

    required  this.targetId,

    required  this.reason,

     this.details,
  });

  @JsonKey(
    
    name: r'targetType',
    required: true,
    includeIfNull: false,
  unknownEnumValue: ReportTargetType.unknownDefaultOpenApi,
  )


  final ReportTargetType targetType;



  @JsonKey(
    
    name: r'targetId',
    required: true,
    includeIfNull: false,
  )


  final String targetId;



  @JsonKey(
    
    name: r'reason',
    required: true,
    includeIfNull: false,
  unknownEnumValue: ReportReason.unknownDefaultOpenApi,
  )


  final ReportReason reason;



  @JsonKey(
    
    name: r'details',
    required: false,
    includeIfNull: false,
  )


  final String? details;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ReportRequest &&
      other.targetType == targetType &&
      other.targetId == targetId &&
      other.reason == reason &&
      other.details == details;

    @override
    int get hashCode =>
        targetType.hashCode +
        targetId.hashCode +
        reason.hashCode +
        details.hashCode;

  factory ReportRequest.fromJson(Map<String, dynamic> json) => _$ReportRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ReportRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

