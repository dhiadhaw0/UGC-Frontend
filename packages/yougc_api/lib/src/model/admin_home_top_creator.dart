//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'admin_home_top_creator.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminHomeTopCreator {
  /// Returns a new [AdminHomeTopCreator] instance.
  AdminHomeTopCreator({

     this.creatorId,

     this.name,

     this.releasedShares,

     this.ratingAvg,

     this.ratingCount,
  });

  @JsonKey(
    
    name: r'creatorId',
    required: false,
    includeIfNull: false,
  )


  final String? creatorId;



  @JsonKey(
    
    name: r'name',
    required: false,
    includeIfNull: false,
  )


  final String? name;



  @JsonKey(
    
    name: r'releasedShares',
    required: false,
    includeIfNull: false,
  )


  final int? releasedShares;



  @JsonKey(
    
    name: r'ratingAvg',
    required: false,
    includeIfNull: false,
  )


  final num? ratingAvg;



  @JsonKey(
    
    name: r'ratingCount',
    required: false,
    includeIfNull: false,
  )


  final int? ratingCount;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminHomeTopCreator &&
      other.creatorId == creatorId &&
      other.name == name &&
      other.releasedShares == releasedShares &&
      other.ratingAvg == ratingAvg &&
      other.ratingCount == ratingCount;

    @override
    int get hashCode =>
        creatorId.hashCode +
        name.hashCode +
        releasedShares.hashCode +
        ratingAvg.hashCode +
        ratingCount.hashCode;

  factory AdminHomeTopCreator.fromJson(Map<String, dynamic> json) => _$AdminHomeTopCreatorFromJson(json);

  Map<String, dynamic> toJson() => _$AdminHomeTopCreatorToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

