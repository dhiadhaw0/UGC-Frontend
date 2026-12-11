//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/report_reason.dart';
import 'package:yougc_api/src/model/report_status.dart';
import 'package:yougc_api/src/model/report_target_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_report_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminReportView {
  /// Returns a new [AdminReportView] instance.
  AdminReportView({

     this.id,

     this.reporterId,

     this.targetType,

     this.targetId,

     this.reason,

     this.details,

     this.status,

     this.contentPreview,

     this.resolvedBy,

     this.resolutionNote,

     this.resolvedAt,

     this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'reporterId',
    required: false,
    includeIfNull: false,
  )


  final String? reporterId;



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
    
    name: r'details',
    required: false,
    includeIfNull: false,
  )


  final String? details;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: ReportStatus.unknownDefaultOpenApi,
  )


  final ReportStatus? status;



  @JsonKey(
    
    name: r'contentPreview',
    required: false,
    includeIfNull: false,
  )


  final String? contentPreview;



  @JsonKey(
    
    name: r'resolvedBy',
    required: false,
    includeIfNull: false,
  )


  final String? resolvedBy;



  @JsonKey(
    
    name: r'resolutionNote',
    required: false,
    includeIfNull: false,
  )


  final String? resolutionNote;



  @JsonKey(
    
    name: r'resolvedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? resolvedAt;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminReportView &&
      other.id == id &&
      other.reporterId == reporterId &&
      other.targetType == targetType &&
      other.targetId == targetId &&
      other.reason == reason &&
      other.details == details &&
      other.status == status &&
      other.contentPreview == contentPreview &&
      other.resolvedBy == resolvedBy &&
      other.resolutionNote == resolutionNote &&
      other.resolvedAt == resolvedAt &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        reporterId.hashCode +
        targetType.hashCode +
        targetId.hashCode +
        reason.hashCode +
        details.hashCode +
        status.hashCode +
        contentPreview.hashCode +
        resolvedBy.hashCode +
        resolutionNote.hashCode +
        resolvedAt.hashCode +
        createdAt.hashCode;

  factory AdminReportView.fromJson(Map<String, dynamic> json) => _$AdminReportViewFromJson(json);

  Map<String, dynamic> toJson() => _$AdminReportViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

