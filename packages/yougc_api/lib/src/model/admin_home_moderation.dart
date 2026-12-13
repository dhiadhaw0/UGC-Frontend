//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'admin_home_moderation.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminHomeModeration {
  /// Returns a new [AdminHomeModeration] instance.
  AdminHomeModeration({

     this.creatorsPending,

     this.reportsOpen,

     this.usersSuspendedLast7Days,

     this.disputesOpen,
  });

  @JsonKey(
    
    name: r'creatorsPending',
    required: false,
    includeIfNull: false,
  )


  final int? creatorsPending;



  @JsonKey(
    
    name: r'reportsOpen',
    required: false,
    includeIfNull: false,
  )


  final int? reportsOpen;



  @JsonKey(
    
    name: r'usersSuspendedLast7Days',
    required: false,
    includeIfNull: false,
  )


  final int? usersSuspendedLast7Days;



  @JsonKey(
    
    name: r'disputesOpen',
    required: false,
    includeIfNull: false,
  )


  final int? disputesOpen;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminHomeModeration &&
      other.creatorsPending == creatorsPending &&
      other.reportsOpen == reportsOpen &&
      other.usersSuspendedLast7Days == usersSuspendedLast7Days &&
      other.disputesOpen == disputesOpen;

    @override
    int get hashCode =>
        creatorsPending.hashCode +
        reportsOpen.hashCode +
        usersSuspendedLast7Days.hashCode +
        disputesOpen.hashCode;

  factory AdminHomeModeration.fromJson(Map<String, dynamic> json) => _$AdminHomeModerationFromJson(json);

  Map<String, dynamic> toJson() => _$AdminHomeModerationToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

