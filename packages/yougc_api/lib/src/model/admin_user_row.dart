//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/account_status.dart';
import 'package:yougc_api/src/model/admin_role.dart';
import 'package:yougc_api/src/model/user_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_user_row.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminUserRow {
  /// Returns a new [AdminUserRow] instance.
  AdminUserRow({

     this.id,

     this.email,

     this.userType,

     this.status,

     this.displayName,

     this.adminRole,

     this.emailVerified,

     this.lastLoginAt,

     this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'email',
    required: false,
    includeIfNull: false,
  )


  final String? email;



  @JsonKey(
    
    name: r'userType',
    required: false,
    includeIfNull: false,
  unknownEnumValue: UserType.unknownDefaultOpenApi,
  )


  final UserType? userType;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: AccountStatus.unknownDefaultOpenApi,
  )


  final AccountStatus? status;



  @JsonKey(
    
    name: r'displayName',
    required: false,
    includeIfNull: false,
  )


  final String? displayName;



  @JsonKey(
    
    name: r'adminRole',
    required: false,
    includeIfNull: false,
  unknownEnumValue: AdminRole.unknownDefaultOpenApi,
  )


  final AdminRole? adminRole;



  @JsonKey(
    
    name: r'emailVerified',
    required: false,
    includeIfNull: false,
  )


  final bool? emailVerified;



  @JsonKey(
    
    name: r'lastLoginAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? lastLoginAt;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminUserRow &&
      other.id == id &&
      other.email == email &&
      other.userType == userType &&
      other.status == status &&
      other.displayName == displayName &&
      other.adminRole == adminRole &&
      other.emailVerified == emailVerified &&
      other.lastLoginAt == lastLoginAt &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        email.hashCode +
        userType.hashCode +
        status.hashCode +
        displayName.hashCode +
        adminRole.hashCode +
        emailVerified.hashCode +
        lastLoginAt.hashCode +
        createdAt.hashCode;

  factory AdminUserRow.fromJson(Map<String, dynamic> json) => _$AdminUserRowFromJson(json);

  Map<String, dynamic> toJson() => _$AdminUserRowToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

