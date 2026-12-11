//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/user_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'register_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RegisterResponse {
  /// Returns a new [RegisterResponse] instance.
  RegisterResponse({

     this.userId,

     this.email,

     this.userType,

     this.emailVerificationRequired,
  });

  @JsonKey(
    
    name: r'userId',
    required: false,
    includeIfNull: false,
  )


  final String? userId;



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
    
    name: r'emailVerificationRequired',
    required: false,
    includeIfNull: false,
  )


  final bool? emailVerificationRequired;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RegisterResponse &&
      other.userId == userId &&
      other.email == email &&
      other.userType == userType &&
      other.emailVerificationRequired == emailVerificationRequired;

    @override
    int get hashCode =>
        userId.hashCode +
        email.hashCode +
        userType.hashCode +
        emailVerificationRequired.hashCode;

  factory RegisterResponse.fromJson(Map<String, dynamic> json) => _$RegisterResponseFromJson(json);

  Map<String, dynamic> toJson() => _$RegisterResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

