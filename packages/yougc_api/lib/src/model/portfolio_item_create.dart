//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'portfolio_item_create.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PortfolioItemCreate {
  /// Returns a new [PortfolioItemCreate] instance.
  PortfolioItemCreate({

    required  this.storageKey,

     this.title,

     this.description,

     this.position,
  });

  @JsonKey(
    
    name: r'storageKey',
    required: true,
    includeIfNull: false,
  )


  final String storageKey;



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



          // minimum: 0
  @JsonKey(
    
    name: r'position',
    required: false,
    includeIfNull: false,
  )


  final int? position;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PortfolioItemCreate &&
      other.storageKey == storageKey &&
      other.title == title &&
      other.description == description &&
      other.position == position;

    @override
    int get hashCode =>
        storageKey.hashCode +
        title.hashCode +
        description.hashCode +
        position.hashCode;

  factory PortfolioItemCreate.fromJson(Map<String, dynamic> json) => _$PortfolioItemCreateFromJson(json);

  Map<String, dynamic> toJson() => _$PortfolioItemCreateToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

