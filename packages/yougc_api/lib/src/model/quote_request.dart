//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'quote_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class QuoteRequest {
  /// Returns a new [QuoteRequest] instance.
  QuoteRequest({

    required  this.creatorId,

    required  this.title,

    required  this.description,

     this.budgetHint,
  });

  @JsonKey(
    
    name: r'creatorId',
    required: true,
    includeIfNull: false,
  )


  final String creatorId;



  @JsonKey(
    
    name: r'title',
    required: true,
    includeIfNull: false,
  )


  final String title;



  @JsonKey(
    
    name: r'description',
    required: true,
    includeIfNull: false,
  )


  final String description;



          // minimum: 0.01
          // maximum: 9999999.99
  @JsonKey(
    
    name: r'budgetHint',
    required: false,
    includeIfNull: false,
  )


  final num? budgetHint;





    @override
    bool operator ==(Object other) => identical(this, other) || other is QuoteRequest &&
      other.creatorId == creatorId &&
      other.title == title &&
      other.description == description &&
      other.budgetHint == budgetHint;

    @override
    int get hashCode =>
        creatorId.hashCode +
        title.hashCode +
        description.hashCode +
        budgetHint.hashCode;

  factory QuoteRequest.fromJson(Map<String, dynamic> json) => _$QuoteRequestFromJson(json);

  Map<String, dynamic> toJson() => _$QuoteRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

