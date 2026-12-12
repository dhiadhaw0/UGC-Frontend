//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/media_type.dart';
import 'package:yougc_api/src/model/file_scan_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'project_file_version_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ProjectFileVersionView {
  /// Returns a new [ProjectFileVersionView] instance.
  ProjectFileVersionView({

     this.id,

     this.versionNumber,

     this.mediaType,

     this.mimeType,

     this.sizeBytes,

     this.scanStatus,

     this.downloadUrl,

     this.note,

     this.uploadedByName,

     this.uploadedByRole,

     this.commentCount,

     this.openCommentCount,

     this.canDelete,

     this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'versionNumber',
    required: false,
    includeIfNull: false,
  )


  final int? versionNumber;



  @JsonKey(
    
    name: r'mediaType',
    required: false,
    includeIfNull: false,
  unknownEnumValue: MediaType.unknownDefaultOpenApi,
  )


  final MediaType? mediaType;



  @JsonKey(
    
    name: r'mimeType',
    required: false,
    includeIfNull: false,
  )


  final String? mimeType;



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
    
    name: r'note',
    required: false,
    includeIfNull: false,
  )


  final String? note;



  @JsonKey(
    
    name: r'uploadedByName',
    required: false,
    includeIfNull: false,
  )


  final String? uploadedByName;



  @JsonKey(
    
    name: r'uploadedByRole',
    required: false,
    includeIfNull: false,
  )


  final String? uploadedByRole;



  @JsonKey(
    
    name: r'commentCount',
    required: false,
    includeIfNull: false,
  )


  final int? commentCount;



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
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ProjectFileVersionView &&
      other.id == id &&
      other.versionNumber == versionNumber &&
      other.mediaType == mediaType &&
      other.mimeType == mimeType &&
      other.sizeBytes == sizeBytes &&
      other.scanStatus == scanStatus &&
      other.downloadUrl == downloadUrl &&
      other.note == note &&
      other.uploadedByName == uploadedByName &&
      other.uploadedByRole == uploadedByRole &&
      other.commentCount == commentCount &&
      other.openCommentCount == openCommentCount &&
      other.canDelete == canDelete &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        versionNumber.hashCode +
        mediaType.hashCode +
        mimeType.hashCode +
        sizeBytes.hashCode +
        scanStatus.hashCode +
        downloadUrl.hashCode +
        note.hashCode +
        uploadedByName.hashCode +
        uploadedByRole.hashCode +
        commentCount.hashCode +
        openCommentCount.hashCode +
        canDelete.hashCode +
        createdAt.hashCode;

  factory ProjectFileVersionView.fromJson(Map<String, dynamic> json) => _$ProjectFileVersionViewFromJson(json);

  Map<String, dynamic> toJson() => _$ProjectFileVersionViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

