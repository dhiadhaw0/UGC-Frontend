//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/content_kind.dart';
import 'package:json_annotation/json_annotation.dart';

part 'content_page_summary.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ContentPageSummary {
  /// Returns a new [ContentPageSummary] instance.
  ContentPageSummary({

     this.id,

     this.kind,

     this.slug,

     this.language,

     this.title,

     this.summary,

     this.category,

     this.sortOrder,

     this.publishedAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'kind',
    required: false,
    includeIfNull: false,
  unknownEnumValue: ContentKind.unknownDefaultOpenApi,
  )


  final ContentKind? kind;



  @JsonKey(
    
    name: r'slug',
    required: false,
    includeIfNull: false,
  )


  final String? slug;



  @JsonKey(
    
    name: r'language',
    required: false,
    includeIfNull: false,
  )


  final String? language;



  @JsonKey(
    
    name: r'title',
    required: false,
    includeIfNull: false,
  )


  final String? title;



  @JsonKey(
    
    name: r'summary',
    required: false,
    includeIfNull: false,
  )


  final String? summary;



  @JsonKey(
    
    name: r'category',
    required: false,
    includeIfNull: false,
  )


  final String? category;



  @JsonKey(
    
    name: r'sortOrder',
    required: false,
    includeIfNull: false,
  )


  final int? sortOrder;



  @JsonKey(
    
    name: r'publishedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? publishedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ContentPageSummary &&
      other.id == id &&
      other.kind == kind &&
      other.slug == slug &&
      other.language == language &&
      other.title == title &&
      other.summary == summary &&
      other.category == category &&
      other.sortOrder == sortOrder &&
      other.publishedAt == publishedAt;

    @override
    int get hashCode =>
        id.hashCode +
        kind.hashCode +
        slug.hashCode +
        language.hashCode +
        title.hashCode +
        summary.hashCode +
        category.hashCode +
        sortOrder.hashCode +
        publishedAt.hashCode;

  factory ContentPageSummary.fromJson(Map<String, dynamic> json) => _$ContentPageSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$ContentPageSummaryToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

