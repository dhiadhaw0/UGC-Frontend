//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/admin_role.dart';
import 'package:json_annotation/json_annotation.dart';

part 'create_administrator_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CreateAdministratorRequest {
  /// Returns a new [CreateAdministratorRequest] instance.
  CreateAdministratorRequest({

    required  this.email,

    required  this.password,

     this.firstName,

     this.lastName,

    required  this.role,
  });

  @JsonKey(
    
    name: r'email',
    required: true,
    includeIfNull: false,
  )


  final String email;



  @JsonKey(
    
    name: r'password',
    required: true,
    includeIfNull: false,
  )


  final String password;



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
    
    name: r'role',
    required: true,
    includeIfNull: false,
  unknownEnumValue: AdminRole.unknownDefaultOpenApi,
  )


  final AdminRole role;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CreateAdministratorRequest &&
      other.email == email &&
      other.password == password &&
      other.firstName == firstName &&
      other.lastName == lastName &&
      other.role == role;

    @override
    int get hashCode =>
        email.hashCode +
        password.hashCode +
        firstName.hashCode +
        lastName.hashCode +
        role.hashCode;

  factory CreateAdministratorRequest.fromJson(Map<String, dynamic> json) => _$CreateAdministratorRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreateAdministratorRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

