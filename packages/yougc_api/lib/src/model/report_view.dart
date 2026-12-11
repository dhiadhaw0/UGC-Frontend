//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/report_reason.dart';
import 'package:yougc_api/src/model/report_status.dart';
import 'package:yougc_api/src/model/report_target_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'report_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ReportView {
  /// Returns a new [ReportView] instance.
  ReportView({

     this.id,

     this.targetType,

     this.targetId,

     this.reason,

     this.status,

     this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'targetType',
    required: false,
    includeIfNull: false,
  unknownEnumValue: ReportTargetType.unknownDefaultOpenApi,
  )


  final ReportTargetType? targetType;



  @JsonKey(
    
    name: r'targetId',
    required: false,
    includeIfNull: false,
  )


  final String? targetId;



  @JsonKey(
    
    name: r'reason',
    required: false,
    includeIfNull: false,
  unknownEnumValue: ReportReason.unknownDefaultOpenApi,
  )


  final ReportReason? reason;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: ReportStatus.unknownDefaultOpenApi,
  )


  final ReportStatus? status;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ReportView &&
      other.id == id &&
      other.targetType == targetType &&
      other.targetId == targetId &&
      other.reason == reason &&
      other.status == status &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        targetType.hashCode +
        targetId.hashCode +
        reason.hashCode +
        status.hashCode +
        createdAt.hashCode;

  factory ReportView.fromJson(Map<String, dynamic> json) => _$ReportViewFromJson(json);

  Map<String, dynamic> toJson() => _$ReportViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

