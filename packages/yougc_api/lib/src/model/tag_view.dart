//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/tag_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'tag_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class TagView {
  /// Returns a new [TagView] instance.
  TagView({

     this.id,

     this.type,

     this.value,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'type',
    required: false,
    includeIfNull: false,
  unknownEnumValue: TagType.unknownDefaultOpenApi,
  )


  final TagType? type;



  @JsonKey(
    
    name: r'value',
    required: false,
    includeIfNull: false,
  )


  final String? value;





    @override
    bool operator ==(Object other) => identical(this, other) || other is TagView &&
      other.id == id &&
      other.type == type &&
      other.value == value;

    @override
    int get hashCode =>
        id.hashCode +
        type.hashCode +
        value.hashCode;

  factory TagView.fromJson(Map<String, dynamic> json) => _$TagViewFromJson(json);

  Map<String, dynamic> toJson() => _$TagViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

