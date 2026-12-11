//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/creative_role.dart';
import 'package:json_annotation/json_annotation.dart';

part 'member_selection.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MemberSelection {
  /// Returns a new [MemberSelection] instance.
  MemberSelection({

    required  this.creatorId,

    required  this.role,
  });

  @JsonKey(
    
    name: r'creatorId',
    required: true,
    includeIfNull: false,
  )


  final String creatorId;



  @JsonKey(
    
    name: r'role',
    required: true,
    includeIfNull: false,
  unknownEnumValue: CreativeRole.unknownDefaultOpenApi,
  )


  final CreativeRole role;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MemberSelection &&
      other.creatorId == creatorId &&
      other.role == role;

    @override
    int get hashCode =>
        creatorId.hashCode +
        role.hashCode;

  factory MemberSelection.fromJson(Map<String, dynamic> json) => _$MemberSelectionFromJson(json);

  Map<String, dynamic> toJson() => _$MemberSelectionToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

