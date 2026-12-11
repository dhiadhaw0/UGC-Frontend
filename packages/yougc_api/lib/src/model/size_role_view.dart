//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/creative_role.dart';
import 'package:json_annotation/json_annotation.dart';

part 'size_role_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SizeRoleView {
  /// Returns a new [SizeRoleView] instance.
  SizeRoleView({

     this.role,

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
    
    name: r'quantity',
    required: false,
    includeIfNull: false,
  )


  final int? quantity;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SizeRoleView &&
      other.role == role &&
      other.quantity == quantity;

    @override
    int get hashCode =>
        role.hashCode +
        quantity.hashCode;

  factory SizeRoleView.fromJson(Map<String, dynamic> json) => _$SizeRoleViewFromJson(json);

  Map<String, dynamic> toJson() => _$SizeRoleViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

