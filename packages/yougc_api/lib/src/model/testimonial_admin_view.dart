//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/testimonial_kind.dart';
import 'package:json_annotation/json_annotation.dart';

part 'testimonial_admin_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class TestimonialAdminView {
  /// Returns a new [TestimonialAdminView] instance.
  TestimonialAdminView({

     this.id,

     this.language,

     this.kind,

     this.authorName,

     this.authorLabel,

     this.quote,

     this.photoUrl,

     this.consentConfirmed,

     this.published,

     this.sortOrder,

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
    
    name: r'language',
    required: false,
    includeIfNull: false,
  )


  final String? language;



  @JsonKey(
    
    name: r'kind',
    required: false,
    includeIfNull: false,
  unknownEnumValue: TestimonialKind.unknownDefaultOpenApi,
  )


  final TestimonialKind? kind;



  @JsonKey(
    
    name: r'authorName',
    required: false,
    includeIfNull: false,
  )


  final String? authorName;



  @JsonKey(
    
    name: r'authorLabel',
    required: false,
    includeIfNull: false,
  )


  final String? authorLabel;



  @JsonKey(
    
    name: r'quote',
    required: false,
    includeIfNull: false,
  )


  final String? quote;



  @JsonKey(
    
    name: r'photoUrl',
    required: false,
    includeIfNull: false,
  )


  final String? photoUrl;



  @JsonKey(
    
    name: r'consentConfirmed',
    required: false,
    includeIfNull: false,
  )


  final bool? consentConfirmed;



  @JsonKey(
    
    name: r'published',
    required: false,
    includeIfNull: false,
  )


  final bool? published;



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



  @JsonKey(
    
    name: r'updatedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? updatedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is TestimonialAdminView &&
      other.id == id &&
      other.language == language &&
      other.kind == kind &&
      other.authorName == authorName &&
      other.authorLabel == authorLabel &&
      other.quote == quote &&
      other.photoUrl == photoUrl &&
      other.consentConfirmed == consentConfirmed &&
      other.published == published &&
      other.sortOrder == sortOrder &&
      other.publishedAt == publishedAt &&
      other.updatedAt == updatedAt;

    @override
    int get hashCode =>
        id.hashCode +
        language.hashCode +
        kind.hashCode +
        authorName.hashCode +
        authorLabel.hashCode +
        quote.hashCode +
        photoUrl.hashCode +
        consentConfirmed.hashCode +
        published.hashCode +
        sortOrder.hashCode +
        publishedAt.hashCode +
        updatedAt.hashCode;

  factory TestimonialAdminView.fromJson(Map<String, dynamic> json) => _$TestimonialAdminViewFromJson(json);

  Map<String, dynamic> toJson() => _$TestimonialAdminViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

