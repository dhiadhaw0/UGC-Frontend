//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/account_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_status_entry.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class UserStatusEntry {
  /// Returns a new [UserStatusEntry] instance.
  UserStatusEntry({

     this.id,

     this.fromStatus,

     this.toStatus,

     this.reason,

     this.actorId,

     this.actorEmail,

     this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'fromStatus',
    required: false,
    includeIfNull: false,
  unknownEnumValue: AccountStatus.unknownDefaultOpenApi,
  )


  final AccountStatus? fromStatus;



  @JsonKey(
    
    name: r'toStatus',
    required: false,
    includeIfNull: false,
  unknownEnumValue: AccountStatus.unknownDefaultOpenApi,
  )


  final AccountStatus? toStatus;



  @JsonKey(
    
    name: r'reason',
    required: false,
    includeIfNull: false,
  )


  final String? reason;



  @JsonKey(
    
    name: r'actorId',
    required: false,
    includeIfNull: false,
  )


  final String? actorId;



  @JsonKey(
    
    name: r'actorEmail',
    required: false,
    includeIfNull: false,
  )


  final String? actorEmail;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is UserStatusEntry &&
      other.id == id &&
      other.fromStatus == fromStatus &&
      other.toStatus == toStatus &&
      other.reason == reason &&
      other.actorId == actorId &&
      other.actorEmail == actorEmail &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        fromStatus.hashCode +
        toStatus.hashCode +
        reason.hashCode +
        actorId.hashCode +
        actorEmail.hashCode +
        createdAt.hashCode;

  factory UserStatusEntry.fromJson(Map<String, dynamic> json) => _$UserStatusEntryFromJson(json);

  Map<String, dynamic> toJson() => _$UserStatusEntryToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

