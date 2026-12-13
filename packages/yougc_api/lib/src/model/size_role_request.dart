//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/creative_role.dart';
import 'package:json_annotation/json_annotation.dart';

part 'size_role_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SizeRoleRequest {
  /// Returns a new [SizeRoleRequest] instance.
  SizeRoleRequest({

    required  this.role,

     this.quantity,
  });

  @JsonKey(
    
    name: r'role',
    required: true,
    includeIfNull: false,
  unknownEnumValue: CreativeRole.unknownDefaultOpenApi,
  )


  final CreativeRole role;



          // minimum: 1
          // maximum: 50
  @JsonKey(
    
    name: r'quantity',
    required: false,
    includeIfNull: false,
  )


  final int? quantity;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SizeRoleRequest &&
      other.role == role &&
      other.quantity == quantity;

    @override
    int get hashCode =>
        role.hashCode +
        quantity.hashCode;

  factory SizeRoleRequest.fromJson(Map<String, dynamic> json) => _$SizeRoleRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SizeRoleRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

