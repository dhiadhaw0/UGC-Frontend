//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/account_status.dart';
import 'package:yougc_api/src/model/user_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class UserView {
  /// Returns a new [UserView] instance.
  UserView({

     this.id,

     this.email,

     this.userType,

     this.firstName,

     this.lastName,

     this.phone,

     this.avatarUrl,

     this.emailVerified,

     this.status,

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
    
    name: r'avatarUrl',
    required: false,
    includeIfNull: false,
  )


  final String? avatarUrl;



  @JsonKey(
    
    name: r'emailVerified',
    required: false,
    includeIfNull: false,
  )


  final bool? emailVerified;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: AccountStatus.unknownDefaultOpenApi,
  )


  final AccountStatus? status;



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
    bool operator ==(Object other) => identical(this, other) || other is UserView &&
      other.id == id &&
      other.email == email &&
      other.userType == userType &&
      other.firstName == firstName &&
      other.lastName == lastName &&
      other.phone == phone &&
      other.avatarUrl == avatarUrl &&
      other.emailVerified == emailVerified &&
      other.status == status &&
      other.lastLoginAt == lastLoginAt &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        email.hashCode +
        userType.hashCode +
        firstName.hashCode +
        lastName.hashCode +
        phone.hashCode +
        avatarUrl.hashCode +
        emailVerified.hashCode +
        status.hashCode +
        lastLoginAt.hashCode +
        createdAt.hashCode;

  factory UserView.fromJson(Map<String, dynamic> json) => _$UserViewFromJson(json);

  Map<String, dynamic> toJson() => _$UserViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

