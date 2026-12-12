//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'case_study_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CaseStudyView {
  /// Returns a new [CaseStudyView] instance.
  CaseStudyView({

     this.id,

     this.title,

     this.clientName,

     this.challenge,

     this.solution,

     this.result,

     this.linkUrl,

     this.position,

     this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'title',
    required: false,
    includeIfNull: false,
  )


  final String? title;



  @JsonKey(
    
    name: r'clientName',
    required: false,
    includeIfNull: false,
  )


  final String? clientName;



  @JsonKey(
    
    name: r'challenge',
    required: false,
    includeIfNull: false,
  )


  final String? challenge;



  @JsonKey(
    
    name: r'solution',
    required: false,
    includeIfNull: false,
  )


  final String? solution;



  @JsonKey(
    
    name: r'result',
    required: false,
    includeIfNull: false,
  )


  final String? result;



  @JsonKey(
    
    name: r'linkUrl',
    required: false,
    includeIfNull: false,
  )


  final String? linkUrl;



  @JsonKey(
    
    name: r'position',
    required: false,
    includeIfNull: false,
  )


  final int? position;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CaseStudyView &&
      other.id == id &&
      other.title == title &&
      other.clientName == clientName &&
      other.challenge == challenge &&
      other.solution == solution &&
      other.result == result &&
      other.linkUrl == linkUrl &&
      other.position == position &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        title.hashCode +
        clientName.hashCode +
        challenge.hashCode +
        solution.hashCode +
        result.hashCode +
        linkUrl.hashCode +
        position.hashCode +
        createdAt.hashCode;

  factory CaseStudyView.fromJson(Map<String, dynamic> json) => _$CaseStudyViewFromJson(json);

  Map<String, dynamic> toJson() => _$CaseStudyViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

