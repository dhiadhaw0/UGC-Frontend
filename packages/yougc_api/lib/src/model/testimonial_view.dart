//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/testimonial_kind.dart';
import 'package:json_annotation/json_annotation.dart';

part 'testimonial_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class TestimonialView {
  /// Returns a new [TestimonialView] instance.
  TestimonialView({

     this.id,

     this.kind,

     this.authorName,

     this.authorLabel,

     this.quote,

     this.photoUrl,

     this.language,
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
    
    name: r'language',
    required: false,
    includeIfNull: false,
  )


  final String? language;





    @override
    bool operator ==(Object other) => identical(this, other) || other is TestimonialView &&
      other.id == id &&
      other.kind == kind &&
      other.authorName == authorName &&
      other.authorLabel == authorLabel &&
      other.quote == quote &&
      other.photoUrl == photoUrl &&
      other.language == language;

    @override
    int get hashCode =>
        id.hashCode +
        kind.hashCode +
        authorName.hashCode +
        authorLabel.hashCode +
        quote.hashCode +
        photoUrl.hashCode +
        language.hashCode;

  factory TestimonialView.fromJson(Map<String, dynamic> json) => _$TestimonialViewFromJson(json);

  Map<String, dynamic> toJson() => _$TestimonialViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

