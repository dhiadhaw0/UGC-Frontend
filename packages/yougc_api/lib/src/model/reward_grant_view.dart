//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/reward_source.dart';
import 'package:json_annotation/json_annotation.dart';

part 'reward_grant_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RewardGrantView {
  /// Returns a new [RewardGrantView] instance.
  RewardGrantView({

     this.id,

     this.source_,

     this.commissionPercent,

     this.startsAt,

     this.endsAt,

     this.active,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'source',
    required: false,
    includeIfNull: false,
  unknownEnumValue: RewardSource.unknownDefaultOpenApi,
  )


  final RewardSource? source_;



  @JsonKey(
    
    name: r'commissionPercent',
    required: false,
    includeIfNull: false,
  )


  final num? commissionPercent;



  @JsonKey(
    
    name: r'startsAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? startsAt;



  @JsonKey(
    
    name: r'endsAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? endsAt;



  @JsonKey(
    
    name: r'active',
    required: false,
    includeIfNull: false,
  )


  final bool? active;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RewardGrantView &&
      other.id == id &&
      other.source_ == source_ &&
      other.commissionPercent == commissionPercent &&
      other.startsAt == startsAt &&
      other.endsAt == endsAt &&
      other.active == active;

    @override
    int get hashCode =>
        id.hashCode +
        source_.hashCode +
        commissionPercent.hashCode +
        startsAt.hashCode +
        endsAt.hashCode +
        active.hashCode;

  factory RewardGrantView.fromJson(Map<String, dynamic> json) => _$RewardGrantViewFromJson(json);

  Map<String, dynamic> toJson() => _$RewardGrantViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

