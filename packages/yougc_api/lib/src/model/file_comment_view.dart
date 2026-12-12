//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'file_comment_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class FileCommentView {
  /// Returns a new [FileCommentView] instance.
  FileCommentView({

     this.id,

     this.versionId,

     this.message,

     this.timecodeMs,

     this.pageNumber,

     this.pinX,

     this.pinY,

     this.resolved,

     this.canDelete,

     this.authorName,

     this.authorRole,

     this.createdAt,

     this.resolvedAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'versionId',
    required: false,
    includeIfNull: false,
  )


  final String? versionId;



  @JsonKey(
    
    name: r'message',
    required: false,
    includeIfNull: false,
  )


  final String? message;



  @JsonKey(
    
    name: r'timecodeMs',
    required: false,
    includeIfNull: false,
  )


  final int? timecodeMs;



  @JsonKey(
    
    name: r'pageNumber',
    required: false,
    includeIfNull: false,
  )


  final int? pageNumber;



  @JsonKey(
    
    name: r'pinX',
    required: false,
    includeIfNull: false,
  )


  final int? pinX;



  @JsonKey(
    
    name: r'pinY',
    required: false,
    includeIfNull: false,
  )


  final int? pinY;



  @JsonKey(
    
    name: r'resolved',
    required: false,
    includeIfNull: false,
  )


  final bool? resolved;



  @JsonKey(
    
    name: r'canDelete',
    required: false,
    includeIfNull: false,
  )


  final bool? canDelete;



  @JsonKey(
    
    name: r'authorName',
    required: false,
    includeIfNull: false,
  )


  final String? authorName;



  @JsonKey(
    
    name: r'authorRole',
    required: false,
    includeIfNull: false,
  )


  final String? authorRole;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;



  @JsonKey(
    
    name: r'resolvedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? resolvedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is FileCommentView &&
      other.id == id &&
      other.versionId == versionId &&
      other.message == message &&
      other.timecodeMs == timecodeMs &&
      other.pageNumber == pageNumber &&
      other.pinX == pinX &&
      other.pinY == pinY &&
      other.resolved == resolved &&
      other.canDelete == canDelete &&
      other.authorName == authorName &&
      other.authorRole == authorRole &&
      other.createdAt == createdAt &&
      other.resolvedAt == resolvedAt;

    @override
    int get hashCode =>
        id.hashCode +
        versionId.hashCode +
        message.hashCode +
        timecodeMs.hashCode +
        pageNumber.hashCode +
        pinX.hashCode +
        pinY.hashCode +
        resolved.hashCode +
        canDelete.hashCode +
        authorName.hashCode +
        authorRole.hashCode +
        createdAt.hashCode +
        resolvedAt.hashCode;

  factory FileCommentView.fromJson(Map<String, dynamic> json) => _$FileCommentViewFromJson(json);

  Map<String, dynamic> toJson() => _$FileCommentViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

