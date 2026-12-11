//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/media_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'portfolio_item_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PortfolioItemView {
  /// Returns a new [PortfolioItemView] instance.
  PortfolioItemView({

     this.id,

     this.mediaUrl,

     this.mediaType,

     this.title,

     this.description,

     this.position,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'mediaUrl',
    required: false,
    includeIfNull: false,
  )


  final String? mediaUrl;



  @JsonKey(
    
    name: r'mediaType',
    required: false,
    includeIfNull: false,
  unknownEnumValue: MediaType.unknownDefaultOpenApi,
  )


  final MediaType? mediaType;



  @JsonKey(
    
    name: r'title',
    required: false,
    includeIfNull: false,
  )


  final String? title;



  @JsonKey(
    
    name: r'description',
    required: false,
    includeIfNull: false,
  )


  final String? description;



  @JsonKey(
    
    name: r'position',
    required: false,
    includeIfNull: false,
  )


  final int? position;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PortfolioItemView &&
      other.id == id &&
      other.mediaUrl == mediaUrl &&
      other.mediaType == mediaType &&
      other.title == title &&
      other.description == description &&
      other.position == position;

    @override
    int get hashCode =>
        id.hashCode +
        mediaUrl.hashCode +
        mediaType.hashCode +
        title.hashCode +
        description.hashCode +
        position.hashCode;

  factory PortfolioItemView.fromJson(Map<String, dynamic> json) => _$PortfolioItemViewFromJson(json);

  Map<String, dynamic> toJson() => _$PortfolioItemViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

