//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/account_status.dart';
import 'package:yougc_api/src/model/admin_role.dart';
import 'package:yougc_api/src/model/user_status_entry.dart';
import 'package:yougc_api/src/model/verification_status.dart';
import 'package:yougc_api/src/model/user_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_user_detail.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminUserDetail {
  /// Returns a new [AdminUserDetail] instance.
  AdminUserDetail({

     this.id,

     this.email,

     this.userType,

     this.status,

     this.displayName,

     this.firstName,

     this.lastName,

     this.phone,

     this.adminRole,

     this.emailVerified,

     this.lastLoginAt,

     this.createdAt,

     this.creatorId,

     this.verificationStatus,

     this.brandId,

     this.history,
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
    
    name: r'firstName',
    required: false,
    includeIfNull: false,
  )


  final String? firstName;



  @JsonKey(
    
    name: r'lastName',
    required: false,
    includeIfNull: false,
  )


  final String? lastName;



  @JsonKey(
    
    name: r'phone',
    required: false,
    includeIfNull: false,
  )


  final String? phone;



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



  @JsonKey(
    
    name: r'creatorId',
    required: false,
    includeIfNull: false,
  )


  final String? creatorId;



  @JsonKey(
    
    name: r'verificationStatus',
    required: false,
    includeIfNull: false,
  unknownEnumValue: VerificationStatus.unknownDefaultOpenApi,
  )


  final VerificationStatus? verificationStatus;



  @JsonKey(
    
    name: r'brandId',
    required: false,
    includeIfNull: false,
  )


  final String? brandId;



  @JsonKey(
    
    name: r'history',
    required: false,
    includeIfNull: false,
  )


  final List<UserStatusEntry>? history;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminUserDetail &&
      other.id == id &&
      other.email == email &&
      other.userType == userType &&
      other.status == status &&
      other.displayName == displayName &&
      other.firstName == firstName &&
      other.lastName == lastName &&
      other.phone == phone &&
      other.adminRole == adminRole &&
      other.emailVerified == emailVerified &&
      other.lastLoginAt == lastLoginAt &&
      other.createdAt == createdAt &&
      other.creatorId == creatorId &&
      other.verificationStatus == verificationStatus &&
      other.brandId == brandId &&
      other.history == history;

    @override
    int get hashCode =>
        id.hashCode +
        email.hashCode +
        userType.hashCode +
        status.hashCode +
        displayName.hashCode +
        firstName.hashCode +
        lastName.hashCode +
        phone.hashCode +
        adminRole.hashCode +
        emailVerified.hashCode +
        lastLoginAt.hashCode +
        createdAt.hashCode +
        creatorId.hashCode +
        verificationStatus.hashCode +
        brandId.hashCode +
        history.hashCode;

  factory AdminUserDetail.fromJson(Map<String, dynamic> json) => _$AdminUserDetailFromJson(json);

  Map<String, dynamic> toJson() => _$AdminUserDetailToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

