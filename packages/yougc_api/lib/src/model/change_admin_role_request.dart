//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/admin_role.dart';
import 'package:json_annotation/json_annotation.dart';

part 'change_admin_role_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ChangeAdminRoleRequest {
  /// Returns a new [ChangeAdminRoleRequest] instance.
  ChangeAdminRoleRequest({

    required  this.role,
  });

  @JsonKey(
    
    name: r'role',
    required: true,
    includeIfNull: false,
  unknownEnumValue: AdminRole.unknownDefaultOpenApi,
  )


  final AdminRole role;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ChangeAdminRoleRequest &&
      other.role == role;

    @override
    int get hashCode =>
        role.hashCode;

  factory ChangeAdminRoleRequest.fromJson(Map<String, dynamic> json) => _$ChangeAdminRoleRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ChangeAdminRoleRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

