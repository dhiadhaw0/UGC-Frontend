//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/media_type.dart';
import 'package:yougc_api/src/model/file_scan_status.dart';
import 'package:yougc_api/src/model/deliverable_status.dart';
import 'package:yougc_api/src/model/deliverable_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'ugc_deliverable_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class UgcDeliverableView {
  /// Returns a new [UgcDeliverableView] instance.
  UgcDeliverableView({

     this.id,

     this.campaignCreatorId,

     this.type,

     this.fileUrl,

     this.mediaType,

     this.sizeBytes,

     this.status,

     this.revisionCount,

     this.maxRevisions,

     this.reviewComment,

     this.uploadedAt,

     this.reviewedAt,

     this.scanStatus,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'campaignCreatorId',
    required: false,
    includeIfNull: false,
  )


  final String? campaignCreatorId;



  @JsonKey(
    
    name: r'type',
    required: false,
    includeIfNull: false,
  unknownEnumValue: DeliverableType.unknownDefaultOpenApi,
  )


  final DeliverableType? type;



  @JsonKey(
    
    name: r'fileUrl',
    required: false,
    includeIfNull: false,
  )


  final String? fileUrl;



  @JsonKey(
    
    name: r'mediaType',
    required: false,
    includeIfNull: false,
  unknownEnumValue: MediaType.unknownDefaultOpenApi,
  )


  final MediaType? mediaType;



  @JsonKey(
    
    name: r'sizeBytes',
    required: false,
    includeIfNull: false,
  )


  final int? sizeBytes;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: DeliverableStatus.unknownDefaultOpenApi,
  )


  final DeliverableStatus? status;



  @JsonKey(
    
    name: r'revisionCount',
    required: false,
    includeIfNull: false,
  )


  final int? revisionCount;



  @JsonKey(
    
    name: r'maxRevisions',
    required: false,
    includeIfNull: false,
  )


  final int? maxRevisions;



  @JsonKey(
    
    name: r'reviewComment',
    required: false,
    includeIfNull: false,
  )


  final String? reviewComment;



  @JsonKey(
    
    name: r'uploadedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? uploadedAt;



  @JsonKey(
    
    name: r'reviewedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? reviewedAt;



  @JsonKey(
    
    name: r'scanStatus',
    required: false,
    includeIfNull: false,
  unknownEnumValue: FileScanStatus.unknownDefaultOpenApi,
  )


  final FileScanStatus? scanStatus;





    @override
    bool operator ==(Object other) => identical(this, other) || other is UgcDeliverableView &&
      other.id == id &&
      other.campaignCreatorId == campaignCreatorId &&
      other.type == type &&
      other.fileUrl == fileUrl &&
      other.mediaType == mediaType &&
      other.sizeBytes == sizeBytes &&
      other.status == status &&
      other.revisionCount == revisionCount &&
      other.maxRevisions == maxRevisions &&
      other.reviewComment == reviewComment &&
      other.uploadedAt == uploadedAt &&
      other.reviewedAt == reviewedAt &&
      other.scanStatus == scanStatus;

    @override
    int get hashCode =>
        id.hashCode +
        campaignCreatorId.hashCode +
        type.hashCode +
        fileUrl.hashCode +
        mediaType.hashCode +
        sizeBytes.hashCode +
        status.hashCode +
        revisionCount.hashCode +
        maxRevisions.hashCode +
        reviewComment.hashCode +
        uploadedAt.hashCode +
        reviewedAt.hashCode +
        scanStatus.hashCode;

  factory UgcDeliverableView.fromJson(Map<String, dynamic> json) => _$UgcDeliverableViewFromJson(json);

  Map<String, dynamic> toJson() => _$UgcDeliverableViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

