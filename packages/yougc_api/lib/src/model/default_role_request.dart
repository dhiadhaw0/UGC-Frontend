//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/creative_role.dart';
import 'package:json_annotation/json_annotation.dart';

part 'default_role_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DefaultRoleRequest {
  /// Returns a new [DefaultRoleRequest] instance.
  DefaultRoleRequest({

    required  this.role,

     this.required_,

     this.quantity,
  });

  @JsonKey(
    
    name: r'role',
    required: true,
    includeIfNull: false,
  unknownEnumValue: CreativeRole.unknownDefaultOpenApi,
  )


  final CreativeRole role;



  @JsonKey(
    
    name: r'required',
    required: false,
    includeIfNull: false,
  )


  final bool? required_;



          // minimum: 1
          // maximum: 50
  @JsonKey(
    
    name: r'quantity',
    required: false,
    includeIfNull: false,
  )


  final int? quantity;





    @override
    bool operator ==(Object other) => identical(this, other) || other is DefaultRoleRequest &&
      other.role == role &&
      other.required_ == required_ &&
      other.quantity == quantity;

    @override
    int get hashCode =>
        role.hashCode +
        required_.hashCode +
        quantity.hashCode;

  factory DefaultRoleRequest.fromJson(Map<String, dynamic> json) => _$DefaultRoleRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DefaultRoleRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

