//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/testimonial_kind.dart';
import 'package:json_annotation/json_annotation.dart';

part 'testimonial_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class TestimonialRequest {
  /// Returns a new [TestimonialRequest] instance.
  TestimonialRequest({

    required  this.language,

    required  this.kind,

    required  this.authorName,

     this.authorLabel,

    required  this.quote,

     this.photoUrl,

     this.consentConfirmed,

     this.published,

     this.sortOrder,
  });

  @JsonKey(
    
    name: r'language',
    required: true,
    includeIfNull: false,
  )


  final String language;



  @JsonKey(
    
    name: r'kind',
    required: true,
    includeIfNull: false,
  unknownEnumValue: TestimonialKind.unknownDefaultOpenApi,
  )


  final TestimonialKind kind;



  @JsonKey(
    
    name: r'authorName',
    required: true,
    includeIfNull: false,
  )


  final String authorName;



  @JsonKey(
    
    name: r'authorLabel',
    required: false,
    includeIfNull: false,
  )


  final String? authorLabel;



  @JsonKey(
    
    name: r'quote',
    required: true,
    includeIfNull: false,
  )


  final String quote;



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



          // minimum: 0
          // maximum: 100000
  @JsonKey(
    
    name: r'sortOrder',
    required: false,
    includeIfNull: false,
  )


  final int? sortOrder;





    @override
    bool operator ==(Object other) => identical(this, other) || other is TestimonialRequest &&
      other.language == language &&
      other.kind == kind &&
      other.authorName == authorName &&
      other.authorLabel == authorLabel &&
      other.quote == quote &&
      other.photoUrl == photoUrl &&
      other.consentConfirmed == consentConfirmed &&
      other.published == published &&
      other.sortOrder == sortOrder;

    @override
    int get hashCode =>
        language.hashCode +
        kind.hashCode +
        authorName.hashCode +
        authorLabel.hashCode +
        quote.hashCode +
        photoUrl.hashCode +
        consentConfirmed.hashCode +
        published.hashCode +
        sortOrder.hashCode;

  factory TestimonialRequest.fromJson(Map<String, dynamic> json) => _$TestimonialRequestFromJson(json);

  Map<String, dynamic> toJson() => _$TestimonialRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

