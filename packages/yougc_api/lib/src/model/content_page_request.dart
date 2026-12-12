//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/content_kind.dart';
import 'package:json_annotation/json_annotation.dart';

part 'content_page_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ContentPageRequest {
  /// Returns a new [ContentPageRequest] instance.
  ContentPageRequest({

    required  this.kind,

    required  this.slug,

    required  this.language,

    required  this.title,

     this.summary,

    required  this.body,

     this.category,

     this.sortOrder,

     this.published,
  });

  @JsonKey(
    
    name: r'kind',
    required: true,
    includeIfNull: false,
  unknownEnumValue: ContentKind.unknownDefaultOpenApi,
  )


  final ContentKind kind;



  @JsonKey(
    
    name: r'slug',
    required: true,
    includeIfNull: false,
  )


  final String slug;



  @JsonKey(
    
    name: r'language',
    required: true,
    includeIfNull: false,
  )


  final String language;



  @JsonKey(
    
    name: r'title',
    required: true,
    includeIfNull: false,
  )


  final String title;



  @JsonKey(
    
    name: r'summary',
    required: false,
    includeIfNull: false,
  )


  final String? summary;



  @JsonKey(
    
    name: r'body',
    required: true,
    includeIfNull: false,
  )


  final String body;



  @JsonKey(
    
    name: r'category',
    required: false,
    includeIfNull: false,
  )


  final String? category;



          // minimum: 0
          // maximum: 100000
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





    @override
    bool operator ==(Object other) => identical(this, other) || other is ContentPageRequest &&
      other.kind == kind &&
      other.slug == slug &&
      other.language == language &&
      other.title == title &&
      other.summary == summary &&
      other.body == body &&
      other.category == category &&
      other.sortOrder == sortOrder &&
      other.published == published;

    @override
    int get hashCode =>
        kind.hashCode +
        slug.hashCode +
        language.hashCode +
        title.hashCode +
        summary.hashCode +
        body.hashCode +
        category.hashCode +
        sortOrder.hashCode +
        published.hashCode;

  factory ContentPageRequest.fromJson(Map<String, dynamic> json) => _$ContentPageRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ContentPageRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

