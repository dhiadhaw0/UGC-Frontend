//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'case_study_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CaseStudyRequest {
  /// Returns a new [CaseStudyRequest] instance.
  CaseStudyRequest({

    required  this.title,

     this.clientName,

     this.challenge,

     this.solution,

     this.result,

     this.linkUrl,
  });

  @JsonKey(
    
    name: r'title',
    required: true,
    includeIfNull: false,
  )


  final String title;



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





    @override
    bool operator ==(Object other) => identical(this, other) || other is CaseStudyRequest &&
      other.title == title &&
      other.clientName == clientName &&
      other.challenge == challenge &&
      other.solution == solution &&
      other.result == result &&
      other.linkUrl == linkUrl;

    @override
    int get hashCode =>
        title.hashCode +
        clientName.hashCode +
        challenge.hashCode +
        solution.hashCode +
        result.hashCode +
        linkUrl.hashCode;

  factory CaseStudyRequest.fromJson(Map<String, dynamic> json) => _$CaseStudyRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CaseStudyRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

