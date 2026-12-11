//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/member_invite_status.dart';
import 'package:yougc_api/src/model/creative_role.dart';
import 'package:json_annotation/json_annotation.dart';

part 'booking_member_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BookingMemberView {
  /// Returns a new [BookingMemberView] instance.
  BookingMemberView({

     this.id,

     this.creatorId,

     this.displayName,

     this.username,

     this.role,

     this.rate,

     this.inviteStatus,

     this.respondedAt,

     this.expiresAt,

     this.replacedByMemberId,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'creatorId',
    required: false,
    includeIfNull: false,
  )


  final String? creatorId;



  @JsonKey(
    
    name: r'displayName',
    required: false,
    includeIfNull: false,
  )


  final String? displayName;



  @JsonKey(
    
    name: r'username',
    required: false,
    includeIfNull: false,
  )


  final String? username;



  @JsonKey(
    
    name: r'role',
    required: false,
    includeIfNull: false,
  unknownEnumValue: CreativeRole.unknownDefaultOpenApi,
  )


  final CreativeRole? role;



  @JsonKey(
    
    name: r'rate',
    required: false,
    includeIfNull: false,
  )


  final num? rate;



  @JsonKey(
    
    name: r'inviteStatus',
    required: false,
    includeIfNull: false,
  unknownEnumValue: MemberInviteStatus.unknownDefaultOpenApi,
  )


  final MemberInviteStatus? inviteStatus;



  @JsonKey(
    
    name: r'respondedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? respondedAt;



  @JsonKey(
    
    name: r'expiresAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? expiresAt;



  @JsonKey(
    
    name: r'replacedByMemberId',
    required: false,
    includeIfNull: false,
  )


  final String? replacedByMemberId;





    @override
    bool operator ==(Object other) => identical(this, other) || other is BookingMemberView &&
      other.id == id &&
      other.creatorId == creatorId &&
      other.displayName == displayName &&
      other.username == username &&
      other.role == role &&
      other.rate == rate &&
      other.inviteStatus == inviteStatus &&
      other.respondedAt == respondedAt &&
      other.expiresAt == expiresAt &&
      other.replacedByMemberId == replacedByMemberId;

    @override
    int get hashCode =>
        id.hashCode +
        creatorId.hashCode +
        displayName.hashCode +
        username.hashCode +
        role.hashCode +
        rate.hashCode +
        inviteStatus.hashCode +
        respondedAt.hashCode +
        expiresAt.hashCode +
        replacedByMemberId.hashCode;

  factory BookingMemberView.fromJson(Map<String, dynamic> json) => _$BookingMemberViewFromJson(json);

  Map<String, dynamic> toJson() => _$BookingMemberViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

