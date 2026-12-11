//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/creative_role.dart';
import 'package:json_annotation/json_annotation.dart';

part 'default_role_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DefaultRoleView {
  /// Returns a new [DefaultRoleView] instance.
  DefaultRoleView({

     this.role,

     this.required_,

     this.quantity,
  });

  @JsonKey(
    
    name: r'role',
    required: false,
    includeIfNull: false,
  unknownEnumValue: CreativeRole.unknownDefaultOpenApi,
  )


  final CreativeRole? role;



  @JsonKey(
    
    name: r'required',
    required: false,
    includeIfNull: false,
  )


  final bool? required_;



  @JsonKey(
    
    name: r'quantity',
    required: false,
    includeIfNull: false,
  )


  final int? quantity;





    @override
    bool operator ==(Object other) => identical(this, other) || other is DefaultRoleView &&
      other.role == role &&
      other.required_ == required_ &&
      other.quantity == quantity;

    @override
    int get hashCode =>
        role.hashCode +
        required_.hashCode +
        quantity.hashCode;

  factory DefaultRoleView.fromJson(Map<String, dynamic> json) => _$DefaultRoleViewFromJson(json);

  Map<String, dynamic> toJson() => _$DefaultRoleViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

