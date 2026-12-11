//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/brief_deliverable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'brief_update.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BriefUpdate {
  /// Returns a new [BriefUpdate] instance.
  BriefUpdate({

    required  this.text,

     this.tone,

     this.guidelines,

     this.deliverables,
  });

  @JsonKey(
    
    name: r'text',
    required: true,
    includeIfNull: false,
  )


  final String text;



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


  final List<BriefDeliverable>? deliverables;





    @override
    bool operator ==(Object other) => identical(this, other) || other is BriefUpdate &&
      other.text == text &&
      other.tone == tone &&
      other.guidelines == guidelines &&
      other.deliverables == deliverables;

    @override
    int get hashCode =>
        text.hashCode +
        tone.hashCode +
        guidelines.hashCode +
        deliverables.hashCode;

  factory BriefUpdate.fromJson(Map<String, dynamic> json) => _$BriefUpdateFromJson(json);

  Map<String, dynamic> toJson() => _$BriefUpdateToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

