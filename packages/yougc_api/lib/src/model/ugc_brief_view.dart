//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/ugc_brief_source.dart';
import 'package:json_annotation/json_annotation.dart';

part 'ugc_brief_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class UgcBriefView {
  /// Returns a new [UgcBriefView] instance.
  UgcBriefView({

     this.id,

     this.campaignId,

     this.text,

     this.tone,

     this.guidelines,

     this.deliverables,

     this.generatedBy,

     this.modelVersion,

     this.updatedAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'campaignId',
    required: false,
    includeIfNull: false,
  )


  final String? campaignId;



  @JsonKey(
    
    name: r'text',
    required: false,
    includeIfNull: false,
  )


  final String? text;



  @JsonKey(
    
    name: r'tone',
    required: false,
    includeIfNull: false,
  )


  final String? tone;



  @JsonKey(
    
    name: r'guidelines',
    required: false,
    includeIfNull: false,
  )


  final String? guidelines;



  @JsonKey(
    
    name: r'deliverables',
    required: false,
    includeIfNull: false,
  )


  final List<Map<String, Object>>? deliverables;



  @JsonKey(
    
    name: r'generatedBy',
    required: false,
    includeIfNull: false,
  unknownEnumValue: UgcBriefSource.unknownDefaultOpenApi,
  )


  final UgcBriefSource? generatedBy;



  @JsonKey(
    
    name: r'modelVersion',
    required: false,
    includeIfNull: false,
  )


  final String? modelVersion;



  @JsonKey(
    
    name: r'updatedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? updatedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is UgcBriefView &&
      other.id == id &&
      other.campaignId == campaignId &&
      other.text == text &&
      other.tone == tone &&
      other.guidelines == guidelines &&
      other.deliverables == deliverables &&
      other.generatedBy == generatedBy &&
      other.modelVersion == modelVersion &&
      other.updatedAt == updatedAt;

    @override
    int get hashCode =>
        id.hashCode +
        campaignId.hashCode +
        text.hashCode +
        tone.hashCode +
        guidelines.hashCode +
        deliverables.hashCode +
        generatedBy.hashCode +
        modelVersion.hashCode +
        updatedAt.hashCode;

  factory UgcBriefView.fromJson(Map<String, dynamic> json) => _$UgcBriefViewFromJson(json);

  Map<String, dynamic> toJson() => _$UgcBriefViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

