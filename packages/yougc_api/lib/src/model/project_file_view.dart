//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/media_type.dart';
import 'package:yougc_api/src/model/file_scan_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'project_file_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ProjectFileView {
  /// Returns a new [ProjectFileView] instance.
  ProjectFileView({

     this.id,

     this.name,

     this.currentVersion,

     this.versionCount,

     this.currentVersionId,

     this.mediaType,

     this.sizeBytes,

     this.scanStatus,

     this.downloadUrl,

     this.uploadedByName,

     this.openCommentCount,

     this.canDelete,

     this.updatedAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'name',
    required: false,
    includeIfNull: false,
  )


  final String? name;



  @JsonKey(
    
    name: r'currentVersion',
    required: false,
    includeIfNull: false,
  )


  final int? currentVersion;



  @JsonKey(
    
    name: r'versionCount',
    required: false,
    includeIfNull: false,
  )


  final int? versionCount;



  @JsonKey(
    
    name: r'currentVersionId',
    required: false,
    includeIfNull: false,
  )


  final String? currentVersionId;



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
    
    name: r'scanStatus',
    required: false,
    includeIfNull: false,
  unknownEnumValue: FileScanStatus.unknownDefaultOpenApi,
  )


  final FileScanStatus? scanStatus;



  @JsonKey(
    
    name: r'downloadUrl',
    required: false,
    includeIfNull: false,
  )


  final String? downloadUrl;



  @JsonKey(
    
    name: r'uploadedByName',
    required: false,
    includeIfNull: false,
  )


  final String? uploadedByName;



  @JsonKey(
    
    name: r'openCommentCount',
    required: false,
    includeIfNull: false,
  )


  final int? openCommentCount;



  @JsonKey(
    
    name: r'canDelete',
    required: false,
    includeIfNull: false,
  )


  final bool? canDelete;



  @JsonKey(
    
    name: r'updatedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? updatedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ProjectFileView &&
      other.id == id &&
      other.name == name &&
      other.currentVersion == currentVersion &&
      other.versionCount == versionCount &&
      other.currentVersionId == currentVersionId &&
      other.mediaType == mediaType &&
      other.sizeBytes == sizeBytes &&
      other.scanStatus == scanStatus &&
      other.downloadUrl == downloadUrl &&
      other.uploadedByName == uploadedByName &&
      other.openCommentCount == openCommentCount &&
      other.canDelete == canDelete &&
      other.updatedAt == updatedAt;

    @override
    int get hashCode =>
        id.hashCode +
        name.hashCode +
        currentVersion.hashCode +
        versionCount.hashCode +
        currentVersionId.hashCode +
        mediaType.hashCode +
        sizeBytes.hashCode +
        scanStatus.hashCode +
        downloadUrl.hashCode +
        uploadedByName.hashCode +
        openCommentCount.hashCode +
        canDelete.hashCode +
        updatedAt.hashCode;

  factory ProjectFileView.fromJson(Map<String, dynamic> json) => _$ProjectFileViewFromJson(json);

  Map<String, dynamic> toJson() => _$ProjectFileViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

