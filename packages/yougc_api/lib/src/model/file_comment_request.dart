//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'file_comment_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class FileCommentRequest {
  /// Returns a new [FileCommentRequest] instance.
  FileCommentRequest({

    required  this.message,

     this.timecodeMs,

     this.pageNumber,

     this.pinX,

     this.pinY,
  });

  @JsonKey(
    
    name: r'message',
    required: true,
    includeIfNull: false,
  )


  final String message;



          // minimum: 0
  @JsonKey(
    
    name: r'timecodeMs',
    required: false,
    includeIfNull: false,
  )


  final int? timecodeMs;



          // minimum: 1
          // maximum: 10000
  @JsonKey(
    
    name: r'pageNumber',
    required: false,
    includeIfNull: false,
  )


  final int? pageNumber;



          // minimum: 0
          // maximum: 1000
  @JsonKey(
    
    name: r'pinX',
    required: false,
    includeIfNull: false,
  )


  final int? pinX;



          // minimum: 0
          // maximum: 1000
  @JsonKey(
    
    name: r'pinY',
    required: false,
    includeIfNull: false,
  )


  final int? pinY;





    @override
    bool operator ==(Object other) => identical(this, other) || other is FileCommentRequest &&
      other.message == message &&
      other.timecodeMs == timecodeMs &&
      other.pageNumber == pageNumber &&
      other.pinX == pinX &&
      other.pinY == pinY;

    @override
    int get hashCode =>
        message.hashCode +
        timecodeMs.hashCode +
        pageNumber.hashCode +
        pinX.hashCode +
        pinY.hashCode;

  factory FileCommentRequest.fromJson(Map<String, dynamic> json) => _$FileCommentRequestFromJson(json);

  Map<String, dynamic> toJson() => _$FileCommentRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

