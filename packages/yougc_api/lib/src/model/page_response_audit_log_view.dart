//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/audit_log_view.dart';
import 'package:json_annotation/json_annotation.dart';

part 'page_response_audit_log_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PageResponseAuditLogView {
  /// Returns a new [PageResponseAuditLogView] instance.
  PageResponseAuditLogView({

     this.content,

     this.page,

     this.size,

     this.totalElements,

     this.totalPages,
  });

  @JsonKey(
    
    name: r'content',
    required: false,
    includeIfNull: false,
  )


  final List<AuditLogView>? content;



  @JsonKey(
    
    name: r'page',
    required: false,
    includeIfNull: false,
  )


  final int? page;



  @JsonKey(
    
    name: r'size',
    required: false,
    includeIfNull: false,
  )


  final int? size;



  @JsonKey(
    
    name: r'totalElements',
    required: false,
    includeIfNull: false,
  )


  final int? totalElements;



  @JsonKey(
    
    name: r'totalPages',
    required: false,
    includeIfNull: false,
  )


  final int? totalPages;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PageResponseAuditLogView &&
      other.content == content &&
      other.page == page &&
      other.size == size &&
      other.totalElements == totalElements &&
      other.totalPages == totalPages;

    @override
    int get hashCode =>
        content.hashCode +
        page.hashCode +
        size.hashCode +
        totalElements.hashCode +
        totalPages.hashCode;

  factory PageResponseAuditLogView.fromJson(Map<String, dynamic> json) => _$PageResponseAuditLogViewFromJson(json);

  Map<String, dynamic> toJson() => _$PageResponseAuditLogViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

