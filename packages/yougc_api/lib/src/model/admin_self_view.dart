//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/admin_role.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_self_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminSelfView {
  /// Returns a new [AdminSelfView] instance.
  AdminSelfView({

     this.userId,

     this.email,

     this.role,

     this.sections,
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
    
    name: r'role',
    required: false,
    includeIfNull: false,
  unknownEnumValue: AdminRole.unknownDefaultOpenApi,
  )


  final AdminRole? role;



  @JsonKey(
    
    name: r'sections',
    required: false,
    includeIfNull: false,
  )


  final List<String>? sections;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminSelfView &&
      other.userId == userId &&
      other.email == email &&
      other.role == role &&
      other.sections == sections;

    @override
    int get hashCode =>
        userId.hashCode +
        email.hashCode +
        role.hashCode +
        sections.hashCode;

  factory AdminSelfView.fromJson(Map<String, dynamic> json) => _$AdminSelfViewFromJson(json);

  Map<String, dynamic> toJson() => _$AdminSelfViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

