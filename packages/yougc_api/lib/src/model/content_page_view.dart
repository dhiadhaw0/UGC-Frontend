//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/content_kind.dart';
import 'package:json_annotation/json_annotation.dart';

part 'content_page_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ContentPageView {
  /// Returns a new [ContentPageView] instance.
  ContentPageView({

     this.id,

     this.kind,

     this.slug,

     this.language,

     this.title,

     this.summary,

     this.body,

     this.category,

     this.sortOrder,

     this.published,

     this.publishedAt,

     this.updatedAt,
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
    
    name: r'body',
    required: false,
    includeIfNull: false,
  )


  final String? body;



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
    
    name: r'published',
    required: false,
    includeIfNull: false,
  )


  final bool? published;



  @JsonKey(
    
    name: r'publishedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? publishedAt;



  @JsonKey(
    
    name: r'updatedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? updatedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ContentPageView &&
      other.id == id &&
      other.kind == kind &&
      other.slug == slug &&
      other.language == language &&
      other.title == title &&
      other.summary == summary &&
      other.body == body &&
      other.category == category &&
      other.sortOrder == sortOrder &&
      other.published == published &&
      other.publishedAt == publishedAt &&
      other.updatedAt == updatedAt;

    @override
    int get hashCode =>
        id.hashCode +
        kind.hashCode +
        slug.hashCode +
        language.hashCode +
        title.hashCode +
        summary.hashCode +
        body.hashCode +
        category.hashCode +
        sortOrder.hashCode +
        published.hashCode +
        publishedAt.hashCode +
        updatedAt.hashCode;

  factory ContentPageView.fromJson(Map<String, dynamic> json) => _$ContentPageViewFromJson(json);

  Map<String, dynamic> toJson() => _$ContentPageViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

