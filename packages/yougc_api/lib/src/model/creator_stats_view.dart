//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'creator_stats_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CreatorStatsView {
  /// Returns a new [CreatorStatsView] instance.
  CreatorStatsView({

     this.completedBookings,

     this.finishedBookings,

     this.successPercent,

     this.respondedInvitations,

     this.avgResponseHours,
  });

  @JsonKey(
    
    name: r'completedBookings',
    required: false,
    includeIfNull: false,
  )


  final int? completedBookings;



  @JsonKey(
    
    name: r'finishedBookings',
    required: false,
    includeIfNull: false,
  )


  final int? finishedBookings;



  @JsonKey(
    
    name: r'successPercent',
    required: false,
    includeIfNull: false,
  )


  final int? successPercent;



  @JsonKey(
    
    name: r'respondedInvitations',
    required: false,
    includeIfNull: false,
  )


  final int? respondedInvitations;



  @JsonKey(
    
    name: r'avgResponseHours',
    required: false,
    includeIfNull: false,
  )


  final int? avgResponseHours;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CreatorStatsView &&
      other.completedBookings == completedBookings &&
      other.finishedBookings == finishedBookings &&
      other.successPercent == successPercent &&
      other.respondedInvitations == respondedInvitations &&
      other.avgResponseHours == avgResponseHours;

    @override
    int get hashCode =>
        completedBookings.hashCode +
        finishedBookings.hashCode +
        successPercent.hashCode +
        respondedInvitations.hashCode +
        avgResponseHours.hashCode;

  factory CreatorStatsView.fromJson(Map<String, dynamic> json) => _$CreatorStatsViewFromJson(json);

  Map<String, dynamic> toJson() => _$CreatorStatsViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

